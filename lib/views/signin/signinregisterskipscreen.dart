import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class SignInRegisterSkipScreen extends StatefulWidget {
  const SignInRegisterSkipScreen({super.key});

  @override
  State<SignInRegisterSkipScreen> createState() =>
      _SignInRegisterSkipScreenState();
}

class _SignInRegisterSkipScreenState extends State<SignInRegisterSkipScreen> {
  @override
  void initState() {
    super.initState();
    debugPrint('SignInRegisterSkipScreen');
    SecureStorageService().deleteAll();

    initialization();

    EasyLoading.instance
      ..indicatorType = EasyLoadingIndicatorType.threeBounce
      ..indicatorSize = 45.0
      ..radius = 10.0
      ..maskType = EasyLoadingMaskType.black
      ..textColor = Colors.black
      ..loadingStyle = EasyLoadingStyle.custom
      ..progressColor = appThemeYellowBgColor
      ..backgroundColor = Colors.grey.shade200
      ..indicatorColor = appThemeMerunColor
      ..maskColor = Colors.blue.withValues(alpha: .5)
      ..userInteractions = false
      ..dismissOnTap = false;
  }

  void initialization() async {
    // This is where you can initialize the resources needed by your app while
    // the splash screen is displayed.
    // FlutterNativeSplash.remove();
  }

  void gotoNextPage() {
    debugPrint("goto Step 4");
    Navigator.of(context).pushNamed(
      AppRoutes().freeRegistration,
    );

    // Navigator.of(context).push(
    //   MaterialPageRoute<void>(
    //     builder: (BuildContext context) => Step5RegistrationForm(
    //       registrationId: '583155',
    //       profileId: 'EP282109',
    //       userCasteId: '151',
    //       userGender: gendersList.last,
    //       userReligionId: '1',
    //       userSubCasteId: '',
    //       userName: 'Swapna',
    //       userEmail: 'swapna@yopmail.com',
    //       userMobile: '9700170021',
    //       userDOB: '',
    //     ),
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints.expand(),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/backgroundimg1.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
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
                    // height: 272,
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          (PPSingletonClass.instance.userLanguageCode == 'te')
                              ? 'assets/eptelugulogoremovebg.png'
                              : 'assets/eplogormbg.png',
                          fit: BoxFit.contain,
                        ),
                        Container(
                          height: 56.0,
                          width: 200,
                          padding: const EdgeInsets.all(8),
                          child: ElevatedButton(
                            onPressed: () {
                              debugPrint('goto login screen');
                              Navigator.of(context).pushNamed(
                                AppRoutes().login,
                              );
                            },
                            style: ButtonStyle(
                              backgroundColor:
                                  WidgetStatePropertyAll(appThemeMerunColor),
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Container(
                                height: 1.0,
                                width: MediaQuery.of(context).size.width * 0.3,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context).or,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Container(
                                height: 1.0,
                                width: MediaQuery.of(context).size.width * 0.3,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            TextButton(
                              onPressed: () {
                                debugPrint('goto before login home screen');
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                    AppRoutes().beforeLoginMain,
                                    (route) => false);
                              },
                              child: Text(
                                AppLocalizations.of(context).skiplogin,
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
                                gotoNextPage();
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
    );
  }
}
