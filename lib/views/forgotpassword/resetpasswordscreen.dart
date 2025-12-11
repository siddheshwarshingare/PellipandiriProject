// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:pellipandiri/models/resetpasswordresponsemodel.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class ResetPasswordScreen extends StatefulWidget {
  final String profileId;
  final String registerId;
  final String oneTimePassword;
  const ResetPasswordScreen({
    super.key,
    required this.profileId,
    required this.registerId,
    required this.oneTimePassword,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final resetPasswordForm = GlobalKey<FormState>();

  final newPasswordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final ApiService apiService = ApiService();

  Future<void> resetPassword({
    required String newPassword,
  }) async {
    var params = {
      "profile_id": widget.profileId,
      "register_id": widget.registerId,
      'otp': widget.oneTimePassword,
      'password': newPassword,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.forgotPassword,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      ResetPasswordResponseModel successResponse =
          ResetPasswordResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        var regId = successResponse.data?.first.id ?? '';
        if (regId == widget.registerId) {
          EasyLoading.showSuccess(
              AppLocalizations.of(context).updatedsuccessfully);
          gotoLogin();
        } else {
          EasyLoading.showError(
            "Something went wrong",
          );
        }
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

  void gotoLogin() {
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes().login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    var focusedBorder = const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromARGB(
          255,
          144,
          12,
          61,
        ),
      ),
    );

    var enabeldBorder = const UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/loginbg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            maintainBottomViewPadding: true,
            child: Form(
              key: resetPasswordForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                    height: 400,
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                debugPrint('Go back to login page');
                                Navigator.of(context).pop();
                              },
                              icon: Icon(
                                Icons.arrow_back,
                                size: 32,
                                color: appThemeMerunColor,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Text(
                                AppLocalizations.of(context).resetpassword,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Text(
                            AppLocalizations.of(context)
                                .setthenewpasswordforyouraccountsoyoucanloginandaccessallthefeatures,
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          controller: newPasswordController,
                          hintText: AppLocalizations.of(context).password,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          errorMessage:
                              AppLocalizations.of(context).pleaseenterpassword,
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          controller: confirmPasswordController,
                          hintText:
                              AppLocalizations.of(context).confirmpassword,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          errorMessage:
                              AppLocalizations.of(context).pleaseenterpassword,
                          obscureText: true,
                        ),
                        Container(
                          height: 56.0,
                          width: 200,
                          padding: const EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: () {
                              if (resetPasswordForm.currentState!.validate() &&
                                  (newPasswordController.text ==
                                      confirmPasswordController.text)) {
                                FocusScope.of(context).unfocus();
                                resetPassword(
                                    newPassword: newPasswordController.text);
                              }
                            },
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                appThemeYellowBgColor,
                              ),
                              shape: WidgetStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                            child: Text(
                              AppLocalizations.of(context).resetpassword,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
