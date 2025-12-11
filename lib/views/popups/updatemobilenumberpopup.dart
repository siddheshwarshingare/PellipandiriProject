// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/sendotpresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/afterlogin/profile/basicinfoform.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:timer_count_down/timer_controller.dart';
import 'package:timer_count_down/timer_count_down.dart';

class UpdateMobileNumberPopup extends StatefulWidget {
  final String existingMobileNo;
  final Function onUpdate;
  const UpdateMobileNumberPopup({
    super.key,
    required this.existingMobileNo,
    required this.onUpdate,
  });

  @override
  State<UpdateMobileNumberPopup> createState() =>
      _UpdateMobileNumberPopupState();
}

class _UpdateMobileNumberPopupState extends State<UpdateMobileNumberPopup> {
  final updateMobileNumberSectionForm = GlobalKey<FormState>();

  final currentMobileNumberController = TextEditingController();

  final passwordController = TextEditingController();

  final currentMobileOPTController = TextEditingController();

  final newMobileNumberController = TextEditingController();

  final newMobileOPTController = TextEditingController();

  bool isnewPhoneNoOTPSent = false;

  bool isCurrentPhoneNoOTPSent = false;

  bool isCurrentPhoneNoVerified = false;

  String phoneNoOneTimePassword = '';

  String userProfileId =
      PPSingletonClass.instance.loggedInUser?.profileId ?? '';
  String userRegistrationId =
      PPSingletonClass.instance.loggedInUser?.registerId ?? '';

  final CountdownController _ccontroller = CountdownController(autoStart: true);
  bool cenableResend = false;

  final CountdownController _ncontroller = CountdownController(autoStart: true);
  bool nenableResend = false;

  Future<void> sendOTPForMobileVerification(
    String profileId,
  ) async {
    var params = {
      "profile_id": profileId,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'updatephn',
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      final ApiService apiService = ApiService();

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
          // userRegistrationId = successResponse.data?.first.registerId ?? '';
          // userProfileId = successResponse.data?.first.profileId ?? '';
          phoneNoOneTimePassword = successResponse.data?.first.otp ?? '';
          isCurrentPhoneNoOTPSent = true;
          cenableResend = false;
          _ccontroller.restart();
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

  Future<void> verifyMobileWithPassword(
    String password,
  ) async {
    var params = {
      "register_id": userRegistrationId,
      "password": password,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.verifypassApp,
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
        FocusScope.of(context).unfocus();
        isCurrentPhoneNoVerified = true;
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

  Future<void> updatenewMobileNumber(
    String registerId,
    String mobilenumber,
  ) async {
    var params = {
      "register_id": userRegistrationId,
      "mobile": mobilenumber,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.updatemobileApp,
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
        EasyLoading.showSuccess(
          AppLocalizations.of(context).updatedsuccessfully,
        );
        widget.onUpdate(
          newMobileNumberController.text,
        );
        closePopup();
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

  void closePopup() {
    Navigator.of(context).pop();
  }

  Future<void> sendOTPForNewMobileVerification(
    String mobileNumber,
  ) async {
    var params = {
      "profile_id": userProfileId,
      "register_id": userRegistrationId,
      "mobile_no": mobileNumber,
      "type": ApiConstants.clientType,
      "lang": ApiConstants.languageId,
      "Screen_key": 'updatephn',
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.sendnewnumberotp,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UpdateMobileNumbers successResponse = UpdateMobileNumbers.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        // userRegistrationId = successResponse.data?.first.registerId ?? '';
        // userProfileId = successResponse.data?.first.profileId ?? '';
        phoneNoOneTimePassword =
            successResponse.data?.first.otp.toString() ?? '';
        isnewPhoneNoOTPSent = true;
        nenableResend = false;
        _ncontroller.restart();
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.showError(
            // successResponse.errorDetails?.first.toString() ?? '',
            successResponse.errorDetails?.first["1"] ?? '');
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
    currentMobileNumberController.text = widget.existingMobileNo;
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: titleWithDecorationBottom(
                  context, AppLocalizations.of(context).updatephonenumber),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            isCurrentPhoneNoVerified
                ? Column(
                    children: [
                      PPFormTextfield(
                        type: PPFormTextFieldType.mobilenumber,
                        hintText:
                            '${AppLocalizations.of(context).newphoneno} *',
                        controller: newMobileNumberController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        isReadOnly: isnewPhoneNoOTPSent,
                        maxLength: 10,
                        keyboardType: TextInputType.phone,
                      ),
                      isnewPhoneNoOTPSent
                          ? Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: OtpTextField(
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    numberOfFields: 6,
                                    borderColor: Colors.grey,
                                    disabledBorderColor: Colors.grey,
                                    enabledBorderColor: Colors.grey,
                                    focusedBorderColor: appThemeMerunColor,
                                    //set to true to show as box or false to show as dash
                                    showFieldAsBox: true,
                                    //runs when a code is typed in
                                    onCodeChanged: (String code) {
                                      //handle validation or checks here
                                    },
                                    //runs when every textfield is filled
                                    onSubmit: (String verificationCode) {
                                      if ((newMobileNumberController
                                              .text.isNotEmpty) &&
                                          phoneNoOneTimePassword.isNotEmpty) {
                                        debugPrint(
                                          'oneTimePassword $phoneNoOneTimePassword verificationCode $verificationCode',
                                        );
                                        if (phoneNoOneTimePassword ==
                                            verificationCode) {
                                          FocusScope.of(context).unfocus();
                                          EasyLoading.showSuccess(
                                            AppLocalizations.of(context)
                                                .updatedsuccessfully,
                                          );
                                          updatenewMobileNumber(
                                            userRegistrationId,
                                            newMobileNumberController.text,
                                          );
                                        } else {
                                          EasyLoading.showError(
                                            AppLocalizations.of(context)
                                                .pleaseprovidevaliddata,
                                          );
                                        }
                                      } else {
                                        EasyLoading.showError(
                                          AppLocalizations.of(context)
                                              .pleasefillalldetials,
                                        );
                                      }
                                    }, // end onSubmit
                                  ),
                                ),
                                Countdown(
                                  controller: _ncontroller,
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
                                      nenableResend = true;
                                    });
                                  },
                                ),
                                nenableResend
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
                                              if ((newMobileNumberController
                                                      .text.isNotEmpty) &&
                                                  (newMobileNumberController
                                                          .text.length ==
                                                      10)) {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                sendOTPForNewMobileVerification(
                                                  newMobileNumberController
                                                      .text,
                                                );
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
                          : PPCTextButton(
                              titleText:
                                  AppLocalizations.of(context).requestotp,
                              onClick: () {
                                debugPrint('Lets request otp mobile number');
                                if (newMobileNumberController.text.length ==
                                    10) {
                                  sendOTPForNewMobileVerification(
                                    newMobileNumberController.text,
                                  );
                                } else {
                                  EasyLoading.showError(
                                      AppLocalizations.of(context)
                                          .pleaseprovidevaliddata);
                                }
                              },
                              titleColor: Colors.white,
                              borderColor: appThemeMerunColor,
                              bgColor: appThemeMerunColor,
                            ),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                    ],
                  )
                : Column(
                    children: [
                      PPFormTextfield(
                        type: PPFormTextFieldType.mobilenumber,
                        hintText:
                            '${AppLocalizations.of(context).currentphoneno} *',
                        controller: currentMobileNumberController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        isReadOnly: true,
                        maxLength: 10,
                        keyboardType: TextInputType.phone,
                      ),
                      isCurrentPhoneNoOTPSent
                          ? Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: OtpTextField(
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    numberOfFields: 6,
                                    borderColor: Colors.grey,
                                    disabledBorderColor: Colors.grey,
                                    enabledBorderColor: Colors.grey,
                                    focusedBorderColor: appThemeMerunColor,
                                    //set to true to show as box or false to show as dash
                                    showFieldAsBox: true,
                                    //runs when a code is typed in
                                    onCodeChanged: (String code) {
                                      //handle validation or checks here
                                    },
                                    //runs when every textfield is filled
                                    onSubmit: (String verificationCode) {
                                      if ((currentMobileNumberController
                                              .text.isNotEmpty) &&
                                          phoneNoOneTimePassword.isNotEmpty) {
                                        debugPrint(
                                          'oneTimePassword $phoneNoOneTimePassword verificationCode $verificationCode',
                                        );
                                        if (phoneNoOneTimePassword ==
                                            verificationCode) {
                                          FocusScope.of(context).unfocus();
                                          isCurrentPhoneNoVerified = true;
                                          if (mounted) {
                                            setState(() {});
                                          }
                                        } else {
                                          EasyLoading.showError(
                                            AppLocalizations.of(context)
                                                .pleaseprovidevaliddata,
                                          );
                                        }
                                      } else {
                                        EasyLoading.showError(
                                          AppLocalizations.of(context)
                                              .pleasefillalldetials,
                                        );
                                      }
                                    }, // end onSubmit
                                  ),
                                ),
                                Countdown(
                                  controller: _ccontroller,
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
                                      cenableResend = true;
                                    });
                                  },
                                ),
                                cenableResend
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
                                              if ((currentMobileNumberController
                                                      .text.isNotEmpty) &&
                                                  (currentMobileNumberController
                                                          .text.length ==
                                                      10)) {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                sendOTPForMobileVerification(
                                                  currentMobileNumberController
                                                      .text,
                                                );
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
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                PPFormTextfield(
                                  type: PPFormTextFieldType.password,
                                  hintText: AppLocalizations.of(context)
                                      .confirmpassword,
                                  controller: passwordController,
                                  enableBorder: enabeldBorder,
                                  focusedBorder: focusedBorder,
                                ),
                                PPCTextButton(
                                    padding: 24.0,
                                    titleColor: Colors.white,
                                    bgColor: HexColor('43C14B'),
                                    borderColor: HexColor('43C14B'),
                                    titleText:
                                        AppLocalizations.of(context).submit,
                                    onClick: () {
                                      debugPrint('Verify with password');
                                      if (passwordController.text.isNotEmpty) {
                                        verifyMobileWithPassword(
                                            passwordController.text);
                                      } else {
                                        EasyLoading.showError(
                                          AppLocalizations.of(context)
                                              .pleaseenterpassword,
                                        );
                                      }
                                    }),
                                Text(
                                  AppLocalizations.of(context).or,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                                PPCTextButton(
                                  titleText:
                                      AppLocalizations.of(context).requestotp,
                                  onClick: () {
                                    debugPrint(
                                        'Lets request otp mobile number');
                                    if (currentMobileNumberController
                                            .text.length ==
                                        10) {
                                      sendOTPForMobileVerification(
                                          currentMobileNumberController.text);
                                    } else {
                                      EasyLoading.showError(
                                          AppLocalizations.of(context)
                                              .pleaseprovidevaliddata);
                                    }
                                  },
                                  titleColor: Colors.white,
                                  borderColor: appThemeMerunColor,
                                  bgColor: appThemeMerunColor,
                                ),
                              ],
                            ),
                    ],
                  ),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      AppLocalizations.of(context).close,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpdateMobileNumbers {
  int? status;
  List<dynamic>? errorDetails;
  List<Data>? data;

  UpdateMobileNumbers({this.status, this.errorDetails, this.data});

  UpdateMobileNumbers.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] != null) {
      errorDetails = <dynamic>[];
      json['errorDetails'].forEach((v) {
        errorDetails!.add(v);
      });
    }
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (errorDetails != null) {
      data['errorDetails'] = errorDetails!.map((v) => v).toList();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? s1;
  int? otp;

  Data({this.s1, this.otp});

  Data.fromJson(Map<String, dynamic> json) {
    s1 = json['1']?.toString(); // Handle dynamic type conversion
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['1'] = s1;
    data['otp'] = otp;
    return data;
  }
}
