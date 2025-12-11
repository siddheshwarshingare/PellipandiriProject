import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/utils/extensions.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class BlogSubscriptionWidget extends StatefulWidget {
  const BlogSubscriptionWidget({super.key});

  @override
  State<BlogSubscriptionWidget> createState() => _BlogSubscriptionWidgetState();
}

class _BlogSubscriptionWidgetState extends State<BlogSubscriptionWidget> {
  final emailController = TextEditingController();
  final blogSubscriptionForm = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    debugPrint('Verify Email Screen');
  }

  final ApiService apiService = ApiService();

  Future<void> subscribeToBlog(String emailId) async {
    var params = {
      "mail": emailId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.blogsubscriptionApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          emailController.text = '';
          blogSubscriptionForm.currentState?.reset();
        });
        EasyLoading.showSuccess(successResponse.data?.first.success ?? '');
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
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190.0,
      child: Container(
        margin: const EdgeInsets.all(9),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: appThemeMerunColor,
          shape: BoxShape.rectangle,
          borderRadius: const BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        child: Form(
          key: blogSubscriptionForm,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  // 'Subscribe to Pellipandiri Blog, so that we will notify you whenever our new stories are published',
                  AppLocalizations.of(context).subscribetopellipandiriblognote,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(
                      Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5.0,
                    ),
                    child: TextFormField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).emailid,
                        labelStyle:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                      validator: ((value) {
                        if (value == null || value.isEmpty) {
                          return 'Please provide valid email id';
                        } else if (!value.isValidEmail) {
                          return 'Please provide valid email id';
                        }
                        return null;
                      }),
                      controller: emailController,
                    ),
                  ),
                ),
                PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).submit,
                  onClick: () {
                    debugPrint('subscription submit tapped');
                    if (emailController.text.isNotEmpty) {
                      subscribeToBlog(emailController.text);
                    }
                  },
                  titleColor: appThemeMerunColor,
                  borderColor: appThemeYellowBgColor,
                  bgColor: appThemeYellowBgColor,
                  buttonIcon: Icon(
                    Icons.subscriptions,
                    color: appThemeMerunColor,
                    size: 20.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
