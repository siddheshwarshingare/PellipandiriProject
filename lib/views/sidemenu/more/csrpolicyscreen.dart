import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/models/termsandconditionsresponsemodel.dart';

class CSRPolicyScreen extends StatefulWidget {
  const CSRPolicyScreen({super.key});

  @override
  State<CSRPolicyScreen> createState() => _CSRPolicyScreenState();
}

class _CSRPolicyScreenState extends State<CSRPolicyScreen> {
  final ApiService apiService = ApiService();
  List<ContentData> resultResponse = [];

  Future<void> getDataFromAPI() async {
    var params = {
      "Questions": '',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        // ApiConstants.csrPolicy,
        (PPSingletonClass.instance.userLanguageCode == 'en')
            ? ApiConstants.csrPolicy
            : ApiConstants.csrPolicyTelugu,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      TermsPolicyResponse successResponse = TermsPolicyResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          resultResponse = successResponse.data ?? [];
        });
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('TermsandConditions');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataFromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: (resultResponse.isNotEmpty)
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: titleWithDecorationBottom(
                          context,
                          resultResponse.first.title,
                        ),
                      ),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      HtmlWidget(
                        resultResponse.first.content,
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox(),
      ),
    );
  }
}
