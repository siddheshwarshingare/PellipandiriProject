//
//  InAppPurchaseService.swift
//  Runner
//
//  Created by Prajwal Kumar Balugu on 18/04/25.
//

import Foundation
import StoreKit

@objc(InAppPurchaseService)
class InAppPurchaseService: NSObject, SKRequestDelegate {
    private var products: [Product] = []
    
    @objc func fetchProducts(productIds: [String], completion: @escaping ([String: Any]?, String?) -> Void) {
        print("Starting fetchProducts with IDs: \(productIds)")
        Task {
            do {
                let productSet = Set(productIds)
                print("Fetching products for productSet: \(productSet)")
                products = try await Product.products(for: productSet)
                print("Successfully fetched products: \(products.map { $0.displayName })")
                
                let productInfo = products.map { product -> [String: Any] in
                    return [
                        "id": product.id,
                        "title": product.displayName,
                        "description": product.description,
                        "price": product.displayPrice
                    ]
                }
                print("Returning product info to completion handler")
                completion(["products": productInfo.map { $0 as [String: Any] }], nil)
            } catch {
                print("Failed to fetch products with error: \(error.localizedDescription)")
                completion(nil, error.localizedDescription)
            }
        }
    }
    
    @objc func purchaseProduct(productId: String, completion: @escaping ([String: Any]?, String?) -> Void) {
        print("🔄 Starting purchaseProduct for productId: \(productId)")

        // Check if the requested product is available
        guard let product = products.first(where: { $0.id == productId }) else {
            print("❌ ERROR: Product with ID \(productId) not found")
            completion(nil, "Product not found")
            return
        }

        print("✅ Found product: \(product.displayName)")
        print("💰 Price: \(product.displayPrice)")
        print("📝 Description: \(product.description)")

        Task {
            do {
                print("🛒 Initiating purchase...")
                let result = try await product.purchase()
                print("🛒 Purchase result: \(result)")

                switch result {
                case .success(let verification):
                    print("🔍 Verification result: \(verification)")

                    switch verification {
                    case .verified(let transaction):
                        print("✅ VERIFIED transaction for product: \(transaction.productID)")
                        print("🆔 Transaction ID: \(transaction.id)")
                        print("📅 Purchase Date: \(transaction.purchaseDate)")
                        print("🔒 Status: Verified")

                        // Fetch app receipt
                        guard let receiptURL = Bundle.main.appStoreReceiptURL else {
                            print("❌ ERROR: Receipt URL not available")
                            completion(nil, "Receipt URL not available.")
                            return
                        }

                        print("🔍 Attempting to read receipt from \(receiptURL)")
                        
                        guard let receiptData = try? Data(contentsOf: receiptURL,options: .alwaysMapped) else {
                            print("❌ ERROR: Failed to retrieve receipt. Refreshing...");
                            return
                        }

//                        let receiptBase64 = receiptData.base64EncodedString()
                        let receiptBase64 = receiptData.base64EncodedString(options: [])
                        print("✅ Retrieved receipt: \(receiptBase64.prefix(100))... (truncated)")
                        if receiptBase64.isEmpty {
                            print("❌ ERROR: Empty receipt detected, refreshing receipt...")
                            refreshAppReceipt { refreshedReceipt, error in
                                if let refreshedReceipt = refreshedReceipt {
                                    print("✅ Refreshed Receipt Retrieved: \(refreshedReceipt.prefix(100))... (truncated)")
                                    completion(["receipt": refreshedReceipt], nil)
                                } else {
                                    print("❌ Still unable to retrieve receipt.")
                                    completion(nil, error ?? "❌ Failed to refresh receipt.")
                                }
                            }
                            return
                        }

                        // Package all details for API call
                        let purchaseDetails: [String: Any] = [
                            "product_id": transaction.productID,
                            "transaction_id": transaction.id,
                            "purchase_date": transaction.purchaseDate.description,
                            "status": "verified",
                            "receipt": receiptBase64
                        ]

                        print("🚀 Sending purchase details to server...")
                        sendReceiptToAppleSandbox(receiptBase64) { success, error in
                            if let error = error {
                                print("❌ ERROR while sending to server: \(error)")
                                completion(nil, error)
                            } else {
                                print("✅ Purchase verification successful!")
                                completion(purchaseDetails, nil)
                            }
                        }

                        await transaction.finish()

                    case .unverified:
                        print("❌ ERROR: Unverified transaction for product \(product.id)")
                        completion(nil, "Unverified transaction.")
                    }

                case .userCancelled:
                    print("⚠️ User cancelled purchase for product \(product.id)")
                    completion(nil, "User cancelled purchase.")

                case .pending:
                    print("⏳ Purchase pending for product \(product.id)")
                    completion(nil, "Purchase pending.")

                @unknown default:
                    print("❓ Unknown purchase status for product \(product.id)")
                    completion(nil, "Unknown purchase status.")
                }

            } catch {
                print("❌ ERROR: Purchase failed for product \(product.id) with exception: \(error.localizedDescription)")
                completion(nil, error.localizedDescription)
            } 
        }
    }

    
    @objc func getAppReceipt(completion: @escaping (String?, String?) -> Void) {
        print("Fetching app receipt...")
        
        guard let receiptURL = Bundle.main.appStoreReceiptURL else {
            completion(nil, "Receipt URL not available")
            return
        }
        
        do {
            let receiptData = try Data(contentsOf: receiptURL)
            let receiptBase64 = receiptData.base64EncodedString()
            print("Successfully retrieved app receipt")
            completion(receiptBase64, nil)
        } catch {
            print("Failed to read app receipt: \(error.localizedDescription)")
            completion(nil, error.localizedDescription)
        }
    }
    
    func listenForTransactionUpdates() {
        Task {
            for await transaction in Transaction.updates {
                print("🔄 Processing transaction update for: \(transaction)")
                
                // Validate the transaction
                if case .verified(let verifiedTransaction) = transaction {
                    print("✅ Verified transaction: \(verifiedTransaction.productID)")
                    await verifiedTransaction.finish()
                } else {
                    print("❌ Unverified transaction")
                }
            }
        }
    }
    func sendReceiptToAppleSandbox(_ receiptData: String, completion: @escaping (Bool, String?) -> Void) {
        print("🔄 Sending receipt to Apple Sandbox server...")

        guard let url = URL(string: "https://sandbox.itunes.apple.com/verifyReceipt") else {
            print("❌ ERROR: Invalid Apple Sandbox URL!")
            completion(false, "❌ Invalid Apple Sandbox URL.")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let payload: [String: Any] = [
            "receipt-data": receiptData,
            "password": "f5888b53b7b447dc932d4d0cd5dbc8dc",
            "exclude-old-transactions": false
        ]

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: payload, options: [])
            print("✅ JSON Serialization Successful!")
        } catch {
            print("❌ ERROR: Failed to serialize purchase details. Exception: \(error.localizedDescription)")
            completion(false, "❌ Failed to serialize purchase details.")
            return
        }

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("❌ ERROR: Request failed! \(error.localizedDescription)")
                completion(false, "❌ Error sending data to Apple Sandbox: \(error.localizedDescription)")
                return
            }

            guard let data = data,
                  let responseJSON = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
                print("❌ ERROR: Failed to parse JSON response from Apple Sandbox.")
                completion(false, "❌ Invalid response from Apple Sandbox.")
                return
            }

            print("✅ Apple Sandbox response parsed successfully! JSON: \(responseJSON)")
            completion(true, nil)
        }

        task.resume()
    }

    
    @objc func refreshAppReceipt(completion: @escaping (String?, String?) -> Void) {
        print("🔄 Refreshing App Receipt...")

        let request = SKReceiptRefreshRequest()
        request.delegate = self
        request.start()

        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { // Wait for update
            guard let receiptURL = Bundle.main.appStoreReceiptURL,
                  let receiptData = try? Data(contentsOf: receiptURL) else {
                completion(nil, "❌ Failed to retrieve refreshed receipt.")
                return
            }

            let receiptBase64 = receiptData.base64EncodedString()
            print("✅ Refreshed Receipt Retrieved: \(receiptBase64.prefix(100))... (truncated)")
            completion(receiptBase64, nil)
        }
    }



}
