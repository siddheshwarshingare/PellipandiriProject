import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:in_app_purchase/in_app_purchase.dart';

class NativeInAppPurchaseService {
  static const _channel =
      MethodChannel('net.eenadu.pellipandiri.inapppurchase');

  Future<List<Map<String, dynamic>>> fetchProducts(
      List<String> productIds) async {
    try {
      final result = await _channel
          .invokeMethod('fetchProducts', {'productIds': productIds});
      debugPrint("Fetch Products result: $result");

      if (result != null && result['products'] is List) {
        return List<Map<String, dynamic>>.from((result['products'] as List)
            .map((product) => Map<String, dynamic>.from(product)));
      } else {
        throw Exception('Unexpected format: $result');
      }
    } catch (error) {
      throw Exception('Failed to fetch products: $error');
    }
  }

  Future<void> purchaseProduct(String productId) async {
    try {
      await _channel.invokeMethod('purchaseProduct', {'productId': productId});
    } catch (error) {
      throw Exception('Failed to purchase product: $error');
    }
  }
}

class InAppPurchaseService {
  static final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  List<String> productIds;
  List<ProductDetails> _products = [];
  List<ProductDetails> get products => _products;

  // // API Configuration
  static const String _baseUrl =
      'https://www.eenadupellipandiri.net/eppservices/api_app/verifyRecipt';
  // static const String _verifyReceiptEndpoint = '/verifyReceipt';

  // For local testing, uncomment this line:
  // static const String _baseUrl = 'http://192.168.0.100:8000';

  InAppPurchaseService(this.productIds) {
    debugPrint(
        'InAppPurchaseService initialized with product IDs: $productIds');
    _initialize();
  }

  Future<void> _initialize() async {
    if (productIds.isEmpty) {
      debugPrint('No product IDs provided.');
      return;
    }

    final bool available = await isStoreAvailable();
    if (!available) {
      debugPrint('The store is not available.');
      return;
    }

    _subscription = _inAppPurchase.purchaseStream.listen(
      (List<PurchaseDetails> purchaseDetailsList) {
        handlePurchaseUpdates(purchaseDetailsList);
      },
      onDone: () => _subscription.cancel(),
      onError: (Object error) {
        debugPrint('Error in purchase stream: $error');
      },
    );

    await fetchProducts();
  }

  Future<bool> isStoreAvailable() async {
    return await _inAppPurchase.isAvailable();
  }

  Future<void> fetchProducts() async {
    debugPrint('Fetching products: $productIds');
    final ProductDetailsResponse response =
        await _inAppPurchase.queryProductDetails(productIds.toSet());

    debugPrint('Product details response: $response');
    debugPrint('Product details response error: ${response.error}');

    if (response.error == null) {
      debugPrint('Products fetched successfully: ${response.productDetails}');
      _products = response.productDetails;
      debugPrint('Products: $_products');
      debugPrint('Product IDs: ${_products.map((e) => e.id)}');
    }
  }

  void purchaseProduct(ProductDetails productDetails) {
    final PurchaseParam purchaseParam =
        PurchaseParam(productDetails: productDetails);
    _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases() async {
    await _inAppPurchase.restorePurchases();
  }

  Future<void> handlePurchaseUpdates(
      List<PurchaseDetails> purchaseDetailsList) async {
    debugPrint('purchaseDetailsList: ${purchaseDetailsList.length}');

    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      debugPrint('PurchaseDetails: ${purchaseDetails.toString()}');

      if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        final bool valid = await _verifyPurchase(purchaseDetails);
        if (valid) {
          await _savePurchaseToServer(purchaseDetails);
        }
      }

      if (purchaseDetails.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchaseDetails);
      }
    }
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    return Future.value(true); // Replace with actual validation logic
  }

  Future<void> _savePurchaseToServer(PurchaseDetails purchaseDetails) async {
    try {
      debugPrint('=== Starting Purchase Save Process ===');
      debugPrint('Product ID: ${purchaseDetails.productID}');
      debugPrint('Purchase ID: ${purchaseDetails.purchaseID}');
      debugPrint('Transaction Date: ${purchaseDetails.transactionDate}');

      String receiptData;
      String platform;

      if (Platform.isIOS) {
        debugPrint('=== iOS Specific Data ===');
        debugPrint(
            'Local Verification Data: ${purchaseDetails.verificationData.localVerificationData}');
        debugPrint(
            'Server Verification Data: ${purchaseDetails.verificationData.serverVerificationData}');
        debugPrint('Source: ${purchaseDetails.verificationData.source}');

        // For iOS, use localVerificationData which contains the receipt
        receiptData = purchaseDetails.verificationData.localVerificationData;
        platform = 'ios';
      } else if (Platform.isAndroid) {
        debugPrint('=== Android Specific Data ===');
        receiptData = purchaseDetails.verificationData.serverVerificationData;
        platform = 'android';
      } else {
        throw Exception('Unsupported platform');
      }

      final requestBody = {
        'platform': platform,
        'product_id': purchaseDetails.productID,
        'transaction_id': purchaseDetails.purchaseID,
        'purchase_date': purchaseDetails.transactionDate,
        'receipt_data': receiptData, // Changed from 'receipt' to 'receipt_data'
      };

      debugPrint('Request Body: ${jsonEncode(requestBody)}');

      // Construct the full URL
      final String fullUrl = _baseUrl;
      debugPrint('Sending request to: $fullUrl');

      final response = await http
          .post(
        Uri.parse(fullUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(requestBody),
      )
          .timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw TimeoutException(
              'Request timeout', const Duration(seconds: 30));
        },
      );

      debugPrint('=== Server Response ===');
      debugPrint('Status Code: ${response.statusCode}');
      debugPrint('Response Headers: ${response.headers}');
      debugPrint('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        debugPrint('Purchase saved successfully ✅');
        try {
          final decodedResponse = jsonDecode(response.body);
          debugPrint('Decoded Response: $decodedResponse');

          if (decodedResponse['success'] == true) {
            debugPrint('✅ Purchase verification successful');
          } else {
            debugPrint(
                '❌ Purchase verification failed: ${decodedResponse['message']}');
          }
        } catch (e) {
          debugPrint('Failed to decode response: $e');
        }
      } else {
        debugPrint('❌ Failed to save purchase');
        debugPrint('Error Status Code: ${response.statusCode}');
        debugPrint('Error Response: ${response.body}');

        // Handle specific error codes
        if (response.statusCode == 404) {
          debugPrint('❌ API endpoint not found. Check your URL: $fullUrl');
        } else if (response.statusCode == 500) {
          debugPrint('❌ Server error. Check your backend logs.');
        }
      }
    } catch (e, stackTrace) {
      debugPrint('=== Error Saving Purchase ===');
      debugPrint('Error: $e');
      debugPrint('Stack Trace: $stackTrace');

      if (e is TimeoutException) {
        debugPrint('❌ Request timed out. Check your network connection.');
      } else if (e is SocketException) {
        debugPrint(
            '❌ Network error. Check your internet connection and server availability.');
      }

      rethrow;
    } finally {
      debugPrint('=== End Purchase Save Process ===');
    }
  }

  void dispose() {
    _subscription.cancel();
  }
}
