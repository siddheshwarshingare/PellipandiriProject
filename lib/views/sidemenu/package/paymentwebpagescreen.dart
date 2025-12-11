import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
// #docregion platform_imports
// Import for Android features.
// import 'package:webview_flutter_android/webview_flutter_android.dart';
// Import for iOS features.
// import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

// #enddocregion platform_imports
class PaymentWebPageScreen extends StatefulWidget {
  final String htmlString;
  const PaymentWebPageScreen({
    super.key,
    required this.htmlString,
  });

  @override
  State<PaymentWebPageScreen> createState() => _PaymentWebPageScreenState();
}

class _PaymentWebPageScreenState extends State<PaymentWebPageScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    debugPrint('\n Payment Html Data \n ${widget.htmlString}');
    _controller = WebViewController();
    _controller.loadHtmlString(widget.htmlString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: WebViewWidget(controller: _controller),
        ),
      ),
    );
  }
}
