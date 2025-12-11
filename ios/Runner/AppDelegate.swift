import UIKit
import Flutter

//@main
//@objc class AppDelegate: FlutterAppDelegate {
//  override func application(
//    _ application: UIApplication,
//    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//  ) -> Bool {
//    GeneratedPluginRegistrant.register(with: self)
//    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//  }
//}

@main
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let controller = window?.rootViewController as! FlutterViewController
        let inAppChannel = FlutterMethodChannel(name: "net.eenadu.pellipandiri.inapppurchase",
                                                binaryMessenger: controller.binaryMessenger)
        
        let purchaseService = InAppPurchaseService()
        inAppChannel.setMethodCallHandler { call, result in
            if call.method == "fetchProducts" {
                guard let args = call.arguments as? [String: Any],
                      let productIds = args["productIds"] as? [String] else {
                    result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments", details: nil))
                    return
                }
                purchaseService.fetchProducts(productIds: productIds) { products, error in
                    if let error = error {
                        result(FlutterError(code: "FETCH_FAILED", message: error, details: nil))
                    } else {
                        result(products)
                    }
                }
            } else if call.method == "purchaseProduct" {
                guard let args = call.arguments as? [String: Any],
                      let productId = args["productId"] as? String else {
                    result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments", details: nil))
                    return
                }
                purchaseService.purchaseProduct(productId: productId) { success, error in
                    if let error = error {
                        result(FlutterError(code: "PURCHASE_FAILED", message: error, details: nil))
                    } else {
                        result(success)
                    }
                }
            } else {
                result(FlutterMethodNotImplemented)
            }
        }
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
