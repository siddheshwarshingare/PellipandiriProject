import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? redirectRegId;
  String? redirectProfileId;

  final loginForm = GlobalKey<FormState>();
  //EP281679
  final usernameController = TextEditingController();

  final passwordController = TextEditingController();

  // final usernameController = TextEditingController();

  // final passwordController = TextEditingController();

  final ApiService apiService = ApiService();

  Future<void> authenticateUser(
    String profileId,
    String password,
  ) async {
    var params = {
      "profile_id": profileId,
      "password": password,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getlogin,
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
      print(error);
      showNoInternetDialog(context);
      // EasyLoading.showError(
      //   error.toString(),
      // );
    }
  }

  void showNoInternetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child:
                      const Icon(Icons.wifi_off, size: 48, color: Colors.red),
                ),
                const SizedBox(height: 16),

                // Title
                Text(
                  "No Internet Connection",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Message
                Text(
                  "Please check your internet connection\nand try again.",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      "OK, Try Again",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void gotoafterloginhome(
    UserModel userData,
    ProfileComplete profileComplete,
  ) {
    debugPrint('gotoafterloginhome');

    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final String? redirectRegId = args?["redirectRegId"];
    final String? redirectProfileId = args?["redirectProfileId"];

    if (redirectRegId != null && redirectProfileId != null) {
      // first go to AfterLoginHomePage, then push MembersInfoScreen
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => AfterLoginHomePage(
            userData: userData,
            // profileComplete: profileComplete,
          ),
        ),
        (route) => false,
      );

      // delay so AfterLoginHomePage builds, then push profile
      Future.delayed(Duration.zero, () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => MembersInfoScreen(
              regId: redirectRegId,
              profileId: redirectProfileId,
            ),
          ),
        );
      });
    } else {
      // default flow → home only
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => AfterLoginHomePage(
            userData: userData,
            // profileComplete: profileComplete,
          ),
        ),
        (route) => false,
      );
    }
  }

  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    debugPrint('Login Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SecureStorageService().deleteAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    redirectRegId = args?["redirectRegId"];
    redirectProfileId = args?["redirectProfileId"];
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
            child: Center(
              child: Form(
                key: loginForm,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                        // height: 500,
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            PPSingletonClass.instance.userLanguageCode == 'en'
                                ? Image.asset('assets/eplogormbg.png')
                                : Image.asset(
                                    'assets/eptelugulogoremovebg.png'),
                            PPFormTextfield(
                              type: PPFormTextFieldType.custom,
                              maxLength: 10,
                              controller: usernameController,
                              hintText: AppLocalizations.of(context)
                                  .pleaseenterprofileidmobile,
                              enableBorder: enabeldBorder,
                              focusedBorder: focusedBorder,
                              errorMessage: AppLocalizations.of(context)
                                  .pleaseprovidevaliddata,
                            ),
                            PPFormTextfield(
                              type: PPFormTextFieldType.custom,
                              controller: passwordController,
                              hintText: AppLocalizations.of(context)
                                  .pleaseenterpassword,
                              enableBorder: enabeldBorder,
                              focusedBorder: focusedBorder,
                              errorMessage: AppLocalizations.of(context)
                                  .pleaseenterpassword,
                              obscureText: hidePassword,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  debugPrint('Show Password');
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                                icon: Icon(
                                  Icons.remove_red_eye,
                                  color:
                                      hidePassword ? Colors.grey : Colors.red,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                debugPrint('Forgot password tapped');
                                Navigator.of(context).pushNamed(
                                  AppRoutes().forgotPassword,
                                );
                              },
                              style: const ButtonStyle(
                                alignment: Alignment.centerRight,
                              ),
                              child: Text(
                                AppLocalizations.of(context).forgotidpassword,
                                textAlign: TextAlign.end,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                            Container(
                              height: 56.0,
                              width: 200,
                              padding: const EdgeInsets.all(8),
                              child: ElevatedButton(
                                onPressed: () {
                                  debugPrint('goto login screen');
                                  if (loginForm.currentState!.validate()) {
                                    authenticateUser(
                                      usernameController.text,
                                      passwordController.text,
                                    );
                                  }
                                },
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    appThemeMerunColor,
                                  ),
                                  shape: WidgetStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                                child: Text(
                                  AppLocalizations.of(context).login,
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0),
                                  child: Container(
                                    height: 1.0,
                                    width:
                                        MediaQuery.of(context).size.width * 0.3,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  AppLocalizations.of(context).or,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0),
                                  child: Container(
                                    height: 1.0,
                                    width:
                                        MediaQuery.of(context).size.width * 0.3,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 48.0,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextButton(
                                      onPressed: () {
                                        debugPrint(
                                            'goto before login home screen');
                                        Navigator.of(context).pushNamed(
                                          AppRoutes().loginwithOTP,
                                        );
                                      },
                                      child: Text(
                                        AppLocalizations.of(context).requestotp,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        debugPrint('goto register screen');
                                        Navigator.of(context).pushNamed(
                                          AppRoutes().freeRegistration,
                                        );
                                      },
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .registerfree,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: Container(
            color: HexColor('fef8e6'),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 20.0,
            ),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppLocalizations.of(context).copyrightfull,
                    // '''Copyright © 2022 All rights reserved\n Powered by Margadarsi Computers. ''',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.grey,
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

class HPLoginScreenWidget extends StatefulWidget {
  const HPLoginScreenWidget({super.key});

  @override
  State<HPLoginScreenWidget> createState() => _HPLoginScreenWidgetState();
}

class _HPLoginScreenWidgetState extends State<HPLoginScreenWidget> {
  final loginForm = GlobalKey<FormState>();

  // final usernameController = TextEditingController(text: 'EP282048');

  // final passwordController = TextEditingController(text: 'Sw@1234');

  final usernameController = TextEditingController();

  final passwordController = TextEditingController();

  final ApiService apiService = ApiService();

  Future<void> authenticateUser(
    String profileId,
    String password,
  ) async {
    var params = {
      "profile_id": profileId,
      "password": password,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getlogin,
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
    debugPrint('gotoafterloginhome');
    Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => AfterLoginHomePage(
            userData: userData,
            // profileComplete: profileComplete,
          ),
        ),
        (route) => false);
  }

  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    debugPrint('Login Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SecureStorageService().deleteAll();
    });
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
        child: Center(
          child: SafeArea(
            maintainBottomViewPadding: true,
            child: Form(
              key: loginForm,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      height: 464,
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

                          // Please enter profileid mobile
                          PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            controller: usernameController,
                            hintText: AppLocalizations.of(context)
                                .pleaseenterprofileidmobile,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            errorMessage: AppLocalizations.of(context)
                                .pleaseprovidevaliddata,
                          ),

                          // Please enter password
                          PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            controller: passwordController,
                            hintText: AppLocalizations.of(context)
                                .pleaseenterpassword,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            errorMessage: AppLocalizations.of(context)
                                .pleaseenterpassword,
                            obscureText: hidePassword,
                            suffixIcon: IconButton(
                              onPressed: () {
                                debugPrint('Show Password');
                                setState(() {
                                  hidePassword = !hidePassword;
                                });
                              },
                              icon: Icon(
                                Icons.remove_red_eye,
                                color: hidePassword ? Colors.grey : Colors.red,
                              ),
                            ),
                          ),

                          //Forgot id/password button
                          TextButton(
                            onPressed: () {
                              debugPrint('Forgot password tapped');
                              Navigator.of(context).pushNamed(
                                AppRoutes().forgotPassword,
                              );
                            },
                            style: const ButtonStyle(
                              alignment: Alignment.centerRight,
                            ),
                            child: Text(
                              AppLocalizations.of(context).forgotidpassword,
                              textAlign: TextAlign.end,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),

                          //login button

                          Container(
                            height: 56.0,
                            width: 200,
                            padding: const EdgeInsets.all(8),
                            child: ElevatedButton(
                              onPressed: () {
                                debugPrint('goto login screen');
                                if (loginForm.currentState!.validate()) {
                                  authenticateUser(
                                    usernameController.text,
                                    passwordController.text,
                                  );
                                }
                              },
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                  appThemeMerunColor,
                                ),
                                shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                              child: Text(
                                AppLocalizations.of(context).login,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0),
                                child: Container(
                                  height: 1.0,
                                  width:
                                      MediaQuery.of(context).size.width * 0.3,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                AppLocalizations.of(context).or,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0),
                                child: Container(
                                  height: 1.0,
                                  width:
                                      MediaQuery.of(context).size.width * 0.3,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 48.0,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  //Request OTP button

                                  TextButton(
                                    onPressed: () {
                                      debugPrint(
                                          'goto before login home screen');
                                      Navigator.of(context).pushNamed(
                                        AppRoutes().loginwithOTP,
                                      );
                                    },
                                    child: Text(
                                      AppLocalizations.of(context).requestotp,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),

                                  //Register Free button

                                  TextButton(
                                    onPressed: () {
                                      debugPrint('goto register screen');
                                      Navigator.of(context).pushNamed(
                                        AppRoutes().freeRegistration,
                                      );
                                    },
                                    child: Text(
                                      AppLocalizations.of(context).registerfree,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      color: HexColor('fef8e6'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 20.0,
                      ),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: AppLocalizations.of(context).copyrightfull,
                              // '''Copyright © 2022 All rights reserved\n Powered by Margadarsi Computers. ''',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
