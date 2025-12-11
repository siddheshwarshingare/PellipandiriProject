import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/models/greetingsresponsemodel.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

class GreetingHandler {
  final ApiService _apiService = ApiService();

  /// Fetch greeting from API and show popup if available
  Future<void> fetchAndShowGreeting(BuildContext context) async {
    final params = {};

    try {
      Response baseResponse = await _apiService.post(
        ApiConstants.greetings,
        {
          "type": '',
          "Authkey": '',
          "params": params,
        },
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GreetingsResponse successResponse =
          GreetingsResponse.fromJson(jsonDecode(responseBody));

      EasyLoading.dismiss();

      // Success case
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        final firstGreeting = successResponse.data?.first;
        if (firstGreeting != null) {
          _showGreetingPopup(
              context, firstGreeting.message ?? '', firstGreeting.image);
        } else {
          debugPrint('No greetings to show');
        }
      }
      // Error / No data case
      else {
        final errorMessage = (successResponse.errorDetails != null &&
                successResponse.errorDetails!.isNotEmpty)
            ? successResponse.errorDetails!.first.errorDescription
            : 'No greeting available';
        // EasyLoading.showError(errorMessage);
        debugPrint('Greeting API error: $errorMessage');
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  /// Show greeting popup dialog
  void _showGreetingPopup(
      BuildContext context, String title, String? imageUrl) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(24),
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              color: Colors.transparent,
              child: Stack(
                children: [
                  // If image exists
                  if (imageUrl != null && imageUrl.isNotEmpty)
                    SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.network(
                            imageUrl,
                            fit: BoxFit.contain, // free size, no cropping
                            headers: {"referer": ApiConstants.referVal},
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.error)),
                          ),
                          // if (title.isNotEmpty)
                          //   Container(
                          //     width: double.infinity,
                          //     color: Colors.black.withOpacity(0.5),
                          //     padding: const EdgeInsets.all(12),
                          //     child: Text(
                          //       title,
                          //       textAlign: TextAlign.center,
                          //       style: const TextStyle(
                          //         color: Colors.white,
                          //         fontWeight: FontWeight.w600,
                          //         fontSize: 16,
                          //       ),
                          //     ),
                          //   ),
                        ],
                      ),
                    ),
                  // If no image
                  // else
                  //   Container(
                  //     color: Colors.white,
                  //     padding: const EdgeInsets.all(16),
                  //     child: Text(
                  //       title.isNotEmpty ? title : 'No greeting available',
                  //       textAlign: TextAlign.center,
                  //       style: const TextStyle(
                  //         fontSize: 18,
                  //         fontWeight: FontWeight.bold,
                  //         color: Colors.black87,
                  //       ),
                  //     ),
                  //   ),

                  // Close button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
