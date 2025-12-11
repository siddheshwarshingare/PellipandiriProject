import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/sendotpresponsemodel.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class LoginWithOTPScreen extends StatefulWidget {
  const LoginWithOTPScreen({super.key});

  @override
  State<LoginWithOTPScreen> createState() => _LoginWithOTPScreenState();
}

class _LoginWithOTPScreenState extends State<LoginWithOTPScreen> {
  final loginForm = GlobalKey<FormState>();

//EP281993
  // final usernameController = TextEditingController(text: 'EP281839');
  final usernameController = TextEditingController();

  final CountdownController _controller = CountdownController(autoStart: true);
  bool enableResend = false;

  bool isOTPSent = false;

  String oneTimePassword = '';

  String profileId = '';

  String userProfileId = '';
  String userRegistrationId = '';

  final ApiService apiService = ApiService();

  Future<void> sendOTPForLogin(
    String profileId,
  ) async {
    var params = {
      "profile_id": profileId,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'loginwihtotp',
    };
    final authKey = getHmacHashInBase64FromJSON(params);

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
        setState(() {
          userRegistrationId = successResponse.data?.first.registerId ?? '';
          userProfileId = successResponse.data?.first.profileId ?? '';
          oneTimePassword = successResponse.data?.first.otp ?? '';
          // usernameController.text = 'EP281993 - $oneTimePassword';
          isOTPSent = true;
          enableResend = false;
          _controller.restart();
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

  Future<void> loginWithOTPAPI(
    String verificationCode,
  ) async {
    var params = {
      "register_id": userRegistrationId,
      "profile_id": userProfileId,
      "otp": verificationCode,
      "lang":
          PPSingletonClass.instance.userLanguageCode == "tel" ? "tel" : "eng",
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.loginWithOTP,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      LoginResponseModel successResponse = LoginResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.data?.last != null) {
          ProfileComplete profileComplete =
              successResponse.data!.first.profileComplete!;
          UserModel userData = successResponse.data!.last;
          var storageService = SecureStorageService();
          storageService.saveValueForKey(
            registrationIdKey,
            userData.registerId ?? '',
          );
          storageService.saveValueForKey(
            profileIdKey,
            userData.profileId ?? '',
          );
          storageService.saveValueForKey(
            userInfo,
            jsonEncode(userData),
          );
          PPSingletonClass.instance.loggedInUser = userData;
          // do something to wait for 2 seconds
          await Future.delayed(const Duration(seconds: 2), () {});
          EasyLoading.dismiss();
          gotoafterloginhome(userData, profileComplete);
        } else {
          EasyLoading.dismiss();
          EasyLoading.showError(
            "No Data",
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

  void gotoafterloginhome(
    UserModel userData,
    ProfileComplete profileComplete,
  ) {
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => AfterLoginHomePage(
            userData: userData,
            // profileComplete: profileComplete,
          ),
        ),
        (route) => false);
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(
                      Radius.circular(20),
                    ),
                  ),
                  height: 456,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        (PPSingletonClass.instance.userLanguageCode == 'te')
                            ? 'assets/eptelugulogoremovebg.png'
                            : 'assets/eplogormbg.png',
                        fit: BoxFit.contain,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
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
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 4,
                          ),
                          underLineText(
                            context,
                            AppLocalizations.of(context).loginwithotp,
                          ),
                        ],
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        maxLength: 10,
                        // keyboardType: TextInputType.number,
                        controller: usernameController,
                        hintText: AppLocalizations.of(context)
                            .pleaseenterprofileidmobile,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        errorMessage: AppLocalizations.of(context).loginwithotp,
                      ),
                      isOTPSent
                          ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: OtpTextField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                numberOfFields: 6,
                                clearText: true,
                                borderColor: Colors.transparent,
                                showFieldAsBox: true,

                                // ⭐ Add these two lines

                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                fieldWidth: 45, // Increase box size
                                borderWidth: 1,

                                onCodeChanged: (String code) {},

                                onSubmit: (String verificationCode) {
                                  if (userRegistrationId.isNotEmpty &&
                                      userProfileId.isNotEmpty) {
                                    FocusScope.of(context).unfocus();
                                    loginWithOTPAPI(verificationCode);
                                  } else {
                                    EasyLoading.showError(
                                      AppLocalizations.of(context)
                                          .pleasefillalldetials,
                                    );
                                  }
                                },
                              ),
                            )
                          : const SizedBox(),
                      isOTPSent
                          ? Column(
                              children: [
                                Countdown(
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
                                ),
                                enableResend
                                    ? Column(
                                        children: [
                                          Text(
                                            AppLocalizations.of(context)
                                                .ididntreceivecode,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              debugPrint('Resend OTP');
                                              if (usernameController
                                                  .text.isNotEmpty) {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                sendOTPForLogin(
                                                    usernameController.text);
                                              }
                                            },
                                            child: Text(
                                              AppLocalizations.of(context)
                                                  .resend,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: appThemeMerunColor,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : const SizedBox.shrink(),
                              ],
                            )
                          : Container(
                              height: 56.0,
                              width: 200,
                              padding: const EdgeInsets.all(8),
                              child: ElevatedButton(
                                onPressed: () {
                                  debugPrint('Send OTP for login');
                                  if (usernameController.text.isNotEmpty) {
                                    FocusScope.of(context).unfocus();
                                    sendOTPForLogin(usernameController.text);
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
                                  AppLocalizations.of(context).sendotp,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: appThemeMerunColor,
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
    );
  }
}
