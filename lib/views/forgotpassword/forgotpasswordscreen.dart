import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/models/sendotpresponsemodel.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/forgotpassword/verificationcodescreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final forgotPasswordForm = GlobalKey<FormState>();

  final usernameController = TextEditingController();

  final ApiService apiService = ApiService();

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

        gotoVerificationScreen(
          successResponse.data?.first.registerId ?? '',
          successResponse.data?.first.profileId ?? '',
          successResponse.data?.first.otp ?? '',
        );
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

  void gotoVerificationScreen(String rid, String pId, String otp) {
    debugPrint('gotoVerificationScreen');

    if (pId.isNotEmpty && rid.isNotEmpty && otp.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => VerificationCodeScreen(
            profileId: pId,
            registerId: rid,
            oneTimePassword: otp,
          ),
        ),
      );
    } else {
      EasyLoading.showError('Something went wrong');
    }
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
                            const Spacer(
                              flex: 1,
                            ),
                            Text(
                              AppLocalizations.of(context).forgotresetpassword,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const Spacer(
                              flex: 2,
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 60.0, right: 20),
                          child: Text(
                            AppLocalizations.of(context)
                                .enteryourdetailsfortheverificationwewillsend6digitcode,
                            // textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ),

                        //profile Id /Mobile No
                        PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          controller: usernameController,
                          hintText:
                              AppLocalizations.of(context).profileidmobileno,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          errorMessage: AppLocalizations.of(context)
                              .pleaseprovidevaliddata,
                          maxLength: 10,
                        ),
                        Container(
                          height: 56.0,
                          width: 200,
                          padding: const EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: () {
                              debugPrint('goto one time password screen');
                              FocusScope.of(context).unfocus();
                              if (usernameController.text.isNotEmpty) {
                                sendOTPForForgotPassword(
                                    usernameController.text);
                              }
                            },
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                HexColor('D43F46'),
                              ),
                              shape: WidgetStateProperty.all(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                            child: Text(
                              AppLocalizations.of(context).continuekey,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.white,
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
