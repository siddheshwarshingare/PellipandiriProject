import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hexcolor/hexcolor.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:pellipandiri/main.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:provider/provider.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  List<String> languesSupportedList = ['English', 'Telugu'];
  String? selectedLanguage;

  @override
  void initState() {
    super.initState();
    initialization();
    SecureStorageService().deleteAll();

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

  // void languageSet() async {
  //   LocaleModel localeModel = LocaleModel();
  //   final String localID =
  //       await SecureStorageService().getValueForKey(locallangcode);
  //   debugPrint('***** localID $localID');
  //   final prefs = await shareD.SharedPreferences.getInstance();

  //   // await prefs.setString(
  //   //     locallangcode, PPSingletonClass.instance.userLanguageCode);
  //   final storedLangCode = prefs.getString("lang");
  //   debugPrint('***** Stored language code: $storedLangCode');

  //   // Update the locale based on the selected language

  //   if (storedLangCode == null || storedLangCode.contains("en")) {
  //     localeModel.set(const Locale('en'));
  //     PPSingletonClass.instance.userLanguageCode = 'en';
  //   } else {
  //     localeModel.set(const Locale('te'));
  //     PPSingletonClass.instance.userLanguageCode = 'te';
  //   }
  //   setState(() {});
  // }

  void updateSelectedlanguageCode(
      String newValue, LocaleModel localeModel) async {
    var storageService = SecureStorageService();
    storageService.saveValueForKey(
      locallangcode,
      newValue == 'English' ? 'en' : 'te',
    );

    await Future.delayed(const Duration(seconds: 2), () {});
    final String localID =
        await SecureStorageService().getValueForKey(locallangcode);
    debugPrint('***** localID $localID');
    if (newValue == 'English') {
      localeModel.set(const Locale('en'));
      PPSingletonClass.instance.userLanguageCode = 'en';
    } else if (newValue == 'Telugu') {
      localeModel.set(const Locale('te'));
      PPSingletonClass.instance.userLanguageCode = 'te';
    }
    EasyLoading.dismiss();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    var selectedLocale = Localizations.localeOf(context).toString();
    if (selectedLocale == 'en') {
      selectedLanguage = 'English';
    }
    if (selectedLocale == 'te') {
      selectedLanguage = 'Telugu';
    }
    return Scaffold(
      backgroundColor: HexColor('FFD23E'),
      body: SafeArea(
        child: Consumer<LocaleModel>(
          builder: (context, localeModel, child) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).width <= 480 ? 250 : 480,
                  width: MediaQuery.sizeOf(context).width <= 480 ? 250 : 480,
                  child: Hero(
                      tag: "hello",
                      child: Image.asset('assets/eptelugulogoremovebg.png')),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),
                      ),
                    ),
                    // height: 296,
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.asset(
                          (PPSingletonClass.instance.userLanguageCode == 'te')
                              //? 'assets/telugu_language.png'
                              ? 'assets/eptelugulogoremovebg.png'
                              : 'assets/eplogormbg.png',
                          fit: BoxFit.contain,
                        ),
                        StringsDropDownWidget(
                          selectedValue: selectedLanguage,
                          titleLabel:
                              AppLocalizations.of(context).selectlanguage,
                          valuesList: languesSupportedList,
                          errorMessage:
                              AppLocalizations.of(context).pleaseselect,
                          onChanged: (String? newValue) {
                            selectedLanguage = newValue;
                            EasyLoading.show();
                            updateSelectedlanguageCode(newValue!, localeModel);
                          },
                        ),
                        (selectedLanguage == null)
                            ? const SizedBox()
                            : Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 56.0,
                                  vertical: 6.0,
                                ),
                                child: PPTextButton(
                                    titleText:
                                        AppLocalizations.of(context).next,
                                    onClick: () {
                                      debugPrint(ApiConstants.languageId);
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppRoutes().loginRegisterSkip,
                                      );
                                    }),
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
    );
  }
}
