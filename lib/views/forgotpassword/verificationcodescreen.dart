import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/sendotpresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/forgotpassword/resetpasswordscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';
//AppLocalizations.of(context).yes,

class VerificationCodeScreen extends StatefulWidget {
  final String profileId;
  final String registerId;
  final String oneTimePassword;
  const VerificationCodeScreen({
    super.key,
    required this.profileId,
    required this.registerId,
    required this.oneTimePassword,
  });

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  final forgotPasswordForm = GlobalKey<FormState>();

  final ApiService apiService = ApiService();

  final CountdownController _controller = CountdownController(autoStart: true);
  bool enableResend = false;

  String currentNewOTP = '';

  void gotoResetPassword(String otp) {
    if (widget.profileId.isNotEmpty &&
        widget.registerId.isNotEmpty &&
        otp.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => ResetPasswordScreen(
            profileId: widget.profileId,
            registerId: widget.registerId,
            oneTimePassword: otp,
          ),
        ),
      );
    } else {
      EasyLoading.showError('Something went wrong');
    }
  }

  Future<void> sendOTPForForgotPassword(
    String profileId,
  ) async {
    var params = {
      "profile_id": profileId,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'forgotpass',
    };
    final authKey = getHmacHashInBase64FromJSON(params);

//ApiConstants.forgotPassword
    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.sendOTP,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SendOtpResponseModel successResponse = SendOtpResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        enableResend = false;
        currentNewOTP = successResponse.data?.first.otp ?? '';
        _controller.restart();
        if (mounted) {
          setState(() {});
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

  @override
  void initState() {
    super.initState();
    debugPrint('Forgot Password Verification Code Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      currentNewOTP = widget.oneTimePassword;
    });
  }

  @override
  Widget build(BuildContext context) {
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
              key: forgotPasswordForm,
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
                                AppLocalizations.of(context)
                                    .enterverificationcode,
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
                                .enter6digitscodethatyouhavereceivedtoyourmailmobileno,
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
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: OtpTextField(
                            margin: const EdgeInsets.only(right: 16.0),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            numberOfFields: 6,
                            clearText: true,
                            borderColor: Colors.transparent,
                            //set to true to show as box or false to show as dash
                            showFieldAsBox: true,
                            //runs when a code is typed in
                            onCodeChanged: (String code) {
                              //handle validation or checks here
                            },
                            //runs when every textfield is filled
                            onSubmit: (String verificationCode) {
                              debugPrint('currentNewOTP $currentNewOTP');
                              if (currentNewOTP == verificationCode) {
                                FocusScope.of(context).unfocus();
                                gotoResetPassword(currentNewOTP);
                              } else {
                                EasyLoading.showError(
                                  'Please provide valid one time password',
                                );
                              }
                            }, // end onSubmit
                          ),
                        ),
                        Countdown(
                          controller: _controller,
                          seconds: 60,
                          build: (BuildContext context, double time) => Text(
                            '${time.toStringAsFixed(0)} ${AppLocalizations.of(context).seconds}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: appThemeMerunColor,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                          // interval: const Duration(milliseconds: 600),
                          onFinished: () {
                            debugPrint('Timer is done!');
                            setState(() {
                              enableResend = true;
                            });
                          },
                        ),
                        enableResend
                            ? PPCTextButton(
                                titleText:
                                    AppLocalizations.of(context).resendotp,
                                onClick: () {
                                  debugPrint('resend OTP');
                                  sendOTPForForgotPassword(widget.profileId);
                                },
                                titleColor: appThemeMerunColor,
                                borderColor: appThemeMerunColor,
                                bgColor: Colors.white,
                              )
                            : const SizedBox.shrink(),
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
