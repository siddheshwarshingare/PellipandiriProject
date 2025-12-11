// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/updateappversion.dart';
import 'package:pellipandiri/views/languageselection/languageselectionscreen.dart';
import 'package:http/http.dart';
import 'services/apiconstants.dart';

import 'services/apiservice.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashScreen extends StatefulWidget {
  final bool isLoggeIn;
  const SplashScreen({super.key, required this.isLoggeIn});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    Timer(const Duration(seconds: 3), () {
      appUpdate(context);
      debugPrint('after 3 seconds.....');
      debugPrint(widget.isLoggeIn.toString());

      if (widget.isLoggeIn) {
        debugPrint(
            'User is logged in. Navigating to named route: afterLoginHome.');
        Navigator.pushReplacementNamed(
          context,
          AppRoutes().afterLoginHome,
        );
      } else {
        debugPrint(
            'User is not logged in. Navigating to LanguageSelectionScreen with fade transition.');
        _navigateWithFadeTransition(
          const LanguageSelectionScreen(),
        );
      }
    });
  }

  void _navigateWithFadeTransition(Widget page) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor('FFD23E'),
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: SizedBox(
            height: MediaQuery.sizeOf(context).width <= 480 ? 250 : 480,
            width: MediaQuery.sizeOf(context).width <= 480 ? 250 : 480,
            child: Hero(
              tag: 'hello',
              child: Image.asset('assets/eptelugulogoremovebg.png'),
            ),
          ),
        ),
      ),
    );
  }
}

// Navigator.of(context).push(_createRoute());
// Route _createRoute() {
//   return PageRouteBuilder(
//     pageBuilder: (context, animation, secondaryAnimation) => SecondPage(),
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(0.0, 1.0);
//       const end = Offset.zero;
//       const curve = Curves.easeInOut;

//       var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//       var offsetAnimation = animation.drive(tween);

//       return SlideTransition(
//         position: offsetAnimation,
//         child: child,
//       );
//     },
//   );
// }

//New app version checking
Future<bool> appUpdate(BuildContext context) async {
  try {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appVersion = packageInfo.version;
    var params = {
      'app_ver': appVersion,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    final ApiService apiService = ApiService();

    Response baseResponse = await apiService.post(
      ApiConstants.appupdate,
      {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
    );

    String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
    Map<String, dynamic> decoded;
    try {
      decoded = jsonDecode(responseBody);
    } catch (_) {
      debugPrint("Invalid JSON from appupdate API: $responseBody");
      return false;
    }

    AppUpdateResponseModel versionCheckResponse =
        AppUpdateResponseModel.fromJson(decoded);

    if (baseResponse.statusCode == 200 && versionCheckResponse.status == 1) {
      if (versionCheckResponse.updateRequired ?? false) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => UpdateScreen()),
        );
        return true;
      }
    } else if (versionCheckResponse.status == 0 &&
        versionCheckResponse.errorDetails != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => UpdateScreen()),
      );
      return true;
    }
  } catch (e, s) {
    debugPrint("Error in appUpdate: $e\n$s");
  }
  return false;
}

// Function to show update dialog if an update is required
void showUpdateDialog(
  BuildContext context,
) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => PopScope(
      canPop: false,
      child: AlertDialog(
        title: const Text("Update Available"),
        content:
            const Text("A new version  is available. Please update the app."),
        actions: <Widget>[
          TextButton(
            child: const Text("Update Now"),
            onPressed: () {
              Uri playStoreUrl = Uri.parse(
                'https://play.google.com/store/apps/details?id=net.eenadu.pellipandiri',
              );
              launchUrl(playStoreUrl);
              // Handle the action to update the app (e.g., redirect to app store)
              // SystemChannels.platform.invokeMethod('https://play.google.com/store/apps/details?id=net.eenadu.pellipandiri');
            },
          ),
        ],
      ),
    ),
  );
}

// Model class to map the response of the app update API
class AppUpdateResponseModel {
  int? status;
  List<ErrorDetail>? errorDetails;
  bool? updateRequired;
  String? latestVersion;

  AppUpdateResponseModel(
      {this.status,
      this.errorDetails,
      this.updateRequired,
      this.latestVersion});

  // Method to parse the JSON response into the model
  AppUpdateResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] != null) {
      errorDetails = [];
      json['errorDetails'].forEach((v) {
        errorDetails!.add(ErrorDetail.fromJson(v));
      });
    }
    updateRequired = json['updateRequired'];
    latestVersion = json['latestVersion'];
  }

  // Method to convert the model to JSON (if needed for a request)
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (errorDetails != null) {
      data['errorDetails'] = errorDetails!.map((v) => v.toJson()).toList();
    }
    data['updateRequired'] = updateRequired;
    data['latestVersion'] = latestVersion;
    return data;
  }
}

// Model for the error details in the response
class ErrorDetail {
  String? errorDescription;

  ErrorDetail({this.errorDescription});

  // Parse error details from JSON
  ErrorDetail.fromJson(Map<String, dynamic> json) {
    errorDescription = json['errorDescription'];
  }

  // Convert error details to JSON (if needed for request)
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorDescription'] = errorDescription;
    return data;
  }
}
