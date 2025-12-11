import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/models/sendemailotpresponsemodel.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';
//AppLocalizations.of(context).yes,

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({
    super.key,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final emailController = TextEditingController();
  final oneTimePasswordController = TextEditingController();

  bool isOTPSent = false;

  final CountdownController _controller = CountdownController(autoStart: true);

  bool enableResend = false;

  String oneTimePassword = '';
  String profileId = '';
  String userProfileId = '';
  String userRegistrationId = '';

  UserModel loggedInUser = UserModel();
  void loadLoggedInUserInfo() async {
    String loggedInUserInfoString =
        await SecureStorageService().getValueForKey(userInfo);
    debugPrint('*** \n loggedInUserInfo ===> $loggedInUserInfoString \n');
    if (loggedInUserInfoString.isNotEmpty) {
      loggedInUser = UserModel.fromJson(
        jsonDecode(
          loggedInUserInfoString,
        ),
      );
    }
    debugPrint(
      '*** \n logged In User ===> ${loggedInUser.registerId} ${loggedInUser.name} \n',
    );
    emailController.text = loggedInUser.email ?? '';

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadLoggedInUserInfo();
    });
    debugPrint('Verify Email Screen');
  }

  final ApiService apiService = ApiService();

  Future<void> sendOTPForVerification(String emailAddress) async {
    var params = {
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "old_email": PPSingletonClass.instance.loggedInUser?.email ?? '',
      "new_email":
          (PPSingletonClass.instance.loggedInUser?.email == emailAddress)
              ? ''
              : emailAddress,
      "lang":
          PPSingletonClass.instance.userLanguageCode == "en" ? "eng" : "tel",
      //ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    EasyLoading.show();

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateEmail,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SendEmailOtpResponseModel successResponse =
          SendEmailOtpResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        (PPSingletonClass.instance.userLanguageCode == "en")
            ? EasyLoading.showSuccess(successResponse.data?.first.success ?? '')
            : EasyLoading.showSuccess(successResponse.data?.first.msg ?? '');
        if (successResponse.data?.first.msg !=
            'Your Mail is already verified') {
          setState(() {
            oneTimePassword = (successResponse.data?.first.otp ?? 0).toString();
            isOTPSent = true;
          });
        } else {
          EasyLoading.showError(
            successResponse.data?.first.msg ?? '',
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

  Future<void> verifyOTPAPI(String otp) async {
    var params = {
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "otp": otp,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    EasyLoading.show();

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.verifyEmailOTP,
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
        EasyLoading.showSuccess(successResponse.data?.first.success ?? '');
        popView();
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ??
              "Something went wrong",
        );
      }
    } on AppException catch (error) {
      debugPrint(error.toString());
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void popView() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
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

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: titleWithDecorationBottom(
            context, AppLocalizations.of(context).emailverification),
        centerTitle: true,
        actions: const [
          SizedBox(width: 48), // balances the left back arrow spacing
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: kDefaultPadding * 2,
                ),
                Text(
                  AppLocalizations.of(context)
                      .enteremailotpdetailsandverifyyouremail,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
                Card(
                  elevation: 6.0,
                  child: Column(
                    children: [
                      Container(
                        height: 48.0,
                        color: HexColor('A4C639'),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context).emailverification,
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
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.email,
                        controller: emailController,
                        hintText: AppLocalizations.of(context).emailid,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        errorMessage:
                            AppLocalizations.of(context).pleaseprovidevaliddata,
                      ),
                      isOTPSent
                          ? Center(
                              child: Text(
                                AppLocalizations.of(context)
                                    .otpsenttoregisteredmail,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            )
                          : const SizedBox
                              .shrink(), //(OTP sent to registered mail) 42
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      Column(
                        children: [
                          PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            controller: oneTimePasswordController,
                            hintText: AppLocalizations.of(context).otp,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            errorMessage: AppLocalizations.of(context)
                                .pleaseprovidevaliddata,
                            isReadOnly: !isOTPSent,
                          ),
                          // Center(
                          //   child: Text(
                          //     AppLocalizations.of(context).otpwillexpirein3min,
                          //     style: Theme.of(context)
                          //         .textTheme
                          //         .titleMedium
                          //         ?.copyWith(
                          //           color: Colors.grey,
                          //           fontWeight: FontWeight.bold,
                          //         ),
                          //   ),
                          // ), //(OTP sent to registered mail) 42
                        ],
                      ),
                      isOTPSent
                          ? Countdown(
                              controller: _controller,
                              seconds: 60,
                              build: (BuildContext context, double time) =>
                                  Text(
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
                            )
                          : const SizedBox.shrink(),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      !enableResend
                          ? Center(
                              child: PPCTextButton(
                                titleText: isOTPSent
                                    ? AppLocalizations.of(context).update
                                    : AppLocalizations.of(context).sendotp,
                                onClick: () {
                                  debugPrint('Lets send otp');
                                  isOTPSent
                                      ? verifyOTPAPI(
                                          oneTimePasswordController.text)
                                      : sendOTPForVerification(
                                          emailController.text);
                                },
                                titleColor: Colors.white,
                                borderColor: appThemeMerunColor,
                                bgColor: appThemeMerunColor,
                              ),
                            )
                          : const SizedBox(),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      enableResend
                          ? PPCTextButton(
                              titleText: AppLocalizations.of(context).resendotp,
                              onClick: () {
                                debugPrint('Lets resent otp');
                                sendOTPForVerification(emailController.text);
                                setState(() {
                                  enableResend = false;
                                });
                                _controller.restart();
                              },
                              titleColor: appThemeMerunColor,
                              borderColor: Colors.white,
                              bgColor: Colors.white,
                            )
                          : const SizedBox(),
                    ],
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
