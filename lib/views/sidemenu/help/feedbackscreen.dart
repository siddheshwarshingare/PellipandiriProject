import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcaptcharesponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).faqsfull,

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final feedbackForm = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final mobileNumberController = TextEditingController();

  final emailController = TextEditingController();

  final feedbackController = TextEditingController();

  final captchaController = TextEditingController();

  String captchaFromServer = '';

  var focusedBorder = const OutlineInputBorder(
    borderSide: BorderSide(
      color: Color.fromARGB(
        255,
        144,
        12,
        61,
      ),
    ),
  );

  var enabeldBorder = const OutlineInputBorder(
    borderSide: BorderSide(
      color: Colors.grey,
    ),
  );

  void resetForm() {
    nameController.text = '';
    emailController.text = '';
    mobileNumberController.text = '';
    feedbackController.text = '';
    feedbackForm.currentState?.reset();
  }

  final ApiService apiService = ApiService();

  Future<void> sendFeedbackMessage(
    String email,
    String feedbackMessage,
    String name,
  ) async {
    var params = {
      "name": name,
      "email": email,
      "feedback": feedbackMessage,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.feedback,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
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
        EasyLoading.showSuccess(
          'Thank you for your valuable feedback, we will work on it.',
        );
        closePage();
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

  void closePage() {
    Navigator.pop(context);
  }

  Future<void> getCaptcha() async {
    captchaController.text = '';
    var params = {
      "length": 8,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getCapcha,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCaptchaResponseModel successResponse =
          GetCaptchaResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response ${successResponse.data?.first.captcha}');
        setState(() {
          captchaFromServer = successResponse.data?.first.captcha ?? '';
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
    debugPrint('FeedbackScreen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCaptcha();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: titleWithDecorationBottom(
                    context,
                    // 'Customer Feedback',
                    AppLocalizations.of(context).customerfeedback,
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
                Form(
                  key: feedbackForm,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PPFormTextfield(
                        type: PPFormTextFieldType.name,
                        controller: nameController,
                        hintText: AppLocalizations.of(context).name,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.mobilenumber,
                        controller: mobileNumberController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        maxLength: 10,
                        keyboardType: TextInputType.phone,
                        isOptionalField: true,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.email,
                        controller: emailController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        controller: feedbackController,
                        hintText: AppLocalizations.of(context).feedback,
                        maxLines: 4,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 32.0,
                        ),
                        child: Text(
                          AppLocalizations.of(context).captcha,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.black,
                                  ),
                        ),
                      ),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 200,
                              height: 48.0,
                              padding: const EdgeInsets.all(4.0),
                              decoration: BoxDecoration(
                                color: HexColor('C5B7A4'),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(8.0),
                                ),
                                border: Border.all(
                                  color: appThemeMerunColor,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  captchaFromServer,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.normal,
                                        color: Colors.black,
                                      ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: getCaptcha,
                              icon: Icon(
                                Icons.refresh,
                                color: appThemeMerunColor,
                                size: 32.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        controller: captchaController,
                        hintText: AppLocalizations.of(context)
                            .verifyyourfeedbackbyenteringcaptcha,
                        maxLines: 1,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        errorMessage: '',
                      ),
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      Center(
                        child: PPCTextButton(
                            bgColor: appThemeMerunColor,
                            titleColor: appThemeYellowBgColor,
                            borderColor: appThemeMerunColor,
                            titleText: AppLocalizations.of(context).submit,
                            onClick: () {
                              debugPrint('Submit Leave a message tapped');
                              if (captchaController.text == captchaFromServer) {
                                if (feedbackForm.currentState?.validate() ??
                                    false) {
                                  sendFeedbackMessage(
                                    emailController.text,
                                    feedbackController.text,
                                    nameController.text,
                                  );
                                  resetForm();
                                } else {
                                  getCaptcha();
                                }
                              } else {
                                getCaptcha();
                                EasyLoading.showError(
                                    AppLocalizations.of(context)
                                        .pleaseprovidevaliddata);
                              }
                            }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
