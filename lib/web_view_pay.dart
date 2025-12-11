import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatefulWidget {
  final String url;
  final VoidCallback? onPaymentSuccess;
  const WebViewScreen({super.key, required this.url, this.onPaymentSuccess});
  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late WebViewController controller;
  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse(widget.url),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        // centerTitle: true,
        // title: const Text('WebView'),
        // actions: [
        //   IconButton(
        //       onPressed: () async {
        //         if (await controller.canGoBack()) {
        //           controller.goBack();
        //         }
        //       },
        //       icon: const Icon(Icons.arrow_back))
        // ],
      ),
      body: WebViewWidget(
        controller: controller,
      ),
    );
  }
}
