import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/connectionerror/connectionerrorscreen.dart';
import 'package:pellipandiri/connectionerror/errorscreen.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/notificationservice/notificationservice.dart';
import 'package:pellipandiri/parichyavedikaevent/eventloginscreen.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/splashscreen.dart';
import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:pellipandiri/views/afterlogin/matches/mymatchesscreen.dart';
import 'package:pellipandiri/views/afterlogin/privacysettings/privacysettingsscreen.dart';
import 'package:pellipandiri/views/beforelogin/beforeloginmainscreen.dart';
import 'package:pellipandiri/views/beforelogin/browseprofiles/browseprofilesbyscreen.dart';
import 'package:pellipandiri/views/events/eventregistrationscreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/forgotpassword/forgotpasswordscreen.dart';
import 'package:pellipandiri/views/freeregistration/freeregistrationscreen.dart';
import 'package:pellipandiri/views/beforelogin/quicksearch/quicksearchscreen.dart';
import 'package:pellipandiri/views/sidemenu/referandearn/referandearn.dart';
import 'package:pellipandiri/views/sidemenu/rewardscreen.dart';
import 'package:pellipandiri/views/successstories/successstorieslistscreen.dart';
import 'package:pellipandiri/views/successstories/uploadsuccessstoryscreen.dart';
import 'package:pellipandiri/views/languageselection/languageselectionscreen.dart';
import 'package:pellipandiri/views/sidemenu/aboutus/aboutusscreen.dart';
import 'package:pellipandiri/views/sidemenu/branches/branchesscreen.dart';
import 'package:pellipandiri/views/sidemenu/contactus/contactusscreen.dart';
import 'package:pellipandiri/views/sidemenu/help/faqsscreen.dart';
import 'package:pellipandiri/views/sidemenu/help/feedbackscreen.dart';
import 'package:pellipandiri/views/sidemenu/help/fraudalerttipsscreen.dart';
import 'package:pellipandiri/views/sidemenu/help/leaveamessagescreen.dart';
import 'package:pellipandiri/views/sidemenu/help/reportfraudscreen.dart';
import 'package:pellipandiri/views/sidemenu/more/csrpolicyscreen.dart';
import 'package:pellipandiri/views/sidemenu/more/disclaimerscreen.dart';
import 'package:pellipandiri/views/sidemenu/more/privacypolicyscreen.dart';
import 'package:pellipandiri/views/sidemenu/more/termsandconditionsscreen.dart';
import 'package:pellipandiri/views/sidemenu/package/comparepackagesscreen.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';
import 'package:pellipandiri/views/signin/loginscreen.dart';
import 'package:pellipandiri/views/signin/loginwithotpscreen.dart';
import 'package:pellipandiri/views/signin/signinregisterskipscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:get/get.dart';
import 'package:no_screenshot/no_screenshot.dart';

import 'providers/home_screen_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  disableScreenshot();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  try {
    // Initialize Firebase with the options from firebase_options.dart
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions
          .currentPlatform, // Ensure this points to your Firebase config
    );
    await NotificationService().init();

    // Enable Crashlytics
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);

    // Handle uncaught Flutter errors
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };

    // Handle uncaught asynchronous errors
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true; // Prevent default error handling
    };
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
    // Optionally handle error if initialization fails
  }
  // Use our modified SecureStorageService that handles reinstalls
  final secureStorage = SecureStorageService();
  String userDataStr = await secureStorage.getValueForKey(userInfo);
  String registeredId = await secureStorage.getValueForKey(registrationIdKey);
  String profileId = await secureStorage.getValueForKey(profileIdKey);

  // Only attempt authentication if we have valid credentials
  if (userDataStr.isNotEmpty &&
      registeredId.isNotEmpty &&
      profileId.isNotEmpty) {
    debugPrint("Attempting auto-login with existing credentials");
    await authenticateUser();
  }

  String languageId =
      await SecureStorageService().getValueForKey(locallangcode);
  debugPrint(
    '*** \n registeredId ===> $registeredId languageId $languageId \n',
  );
  UserModel loggedInUser = UserModel();
  String loggedInUserInfo =
      await SecureStorageService().getValueForKey(userInfo);
  debugPrint('*** \n loggedInUserInfo ===> $loggedInUserInfo \n');
  if (loggedInUserInfo.isNotEmpty) {
    try {
      loggedInUser = UserModel.fromJson(
        jsonDecode(
          loggedInUserInfo,
        ),
      );
    } catch (e) {
      debugPrint('Error parsing user info: $e');
      // If JSON parsing fails, treat it as if no user info exists
      await SecureStorageService().deleteValueForKey(userInfo);
    }
  }
  debugPrint(
    '*** \n logged In User ===> ${loggedInUser.registerId} ${loggedInUser.profileId} \n',
  );

  runApp(
    MyApp(
      userLoggedIn: registeredId.length > 3,
      userLanguageId: languageId,
      loggedInUser: loggedInUser,
    ),
  );
}

final _noScreenshot = NoScreenshot.instance;
void disableScreenshot() async {
  bool result = await _noScreenshot.screenshotOff();
  debugPrint('Screenshot Off: $result');
}

class MyApp extends StatelessWidget {
  final bool userLoggedIn;
  final String userLanguageId;
  final UserModel loggedInUser;
  const MyApp({
    required this.userLoggedIn,
    required this.userLanguageId,
    required this.loggedInUser,
    super.key,
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LocaleModel(),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
          ChangeNotifierProvider(create: (_) => LocaleModel()),
        ],
        child: Consumer<LocaleModel>(
          builder: (context, localeModel, child) => GetMaterialApp(
            title: userLanguageId == 'te' ? 'పెళ్లిపందిరి' : 'Pellipandiri',
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('te'), // Telugu
            ],
            locale: localeModel.locale,
            theme: ThemeData(
              // This is the theme of your application.
              //
              // Try running your application with "flutter run". You'll see the
              // application has a blue toolbar. Then, without quitting the app, try
              // changing the primarySwatch below to Colors.green and then invoke
              // "hot reload" (press "r" in the console where you ran "flutter run",
              // or simply save your changes to "hot reload" in a Flutter IDE).
              // Notice that the counter didn't reset back to zero; the application
              // is not restarted.
              primarySwatch: appThemeMerunColor,
              focusColor: appThemeMerunColor,
              fontFamily: 'Poppins',
              textTheme: ThemeData.light().textTheme.copyWith(
                    displayLarge: GoogleFonts.poppins(
                      fontSize: 30.0,
                      color: Colors.black,
                    ),
                    displayMedium: GoogleFonts.poppins(
                      fontSize: 26.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    displaySmall: GoogleFonts.poppins(
                      fontSize: 22.0,
                      color: Colors.black,
                    ),
                    headlineMedium: GoogleFonts.poppins(
                      fontSize: 20.0,
                      color: Colors.black,
                    ),
                    headlineSmall: GoogleFonts.poppins(
                      fontSize: 18.0,
                      color: Colors.black,
                    ),
                    titleLarge: GoogleFonts.poppins(
                      fontSize: 16.0,
                      color: Colors.black,
                    ),
                    titleMedium: GoogleFonts.poppins(
                      fontSize: 14.0,
                      color: Colors.black,
                    ),
                    titleSmall: GoogleFonts.poppins(
                      fontSize: 10.0,
                      color: Colors.black,
                    ),
                  ),
              appBarTheme: AppBarTheme(
                titleTextStyle: GoogleFonts.poppins(
                  fontSize: 32.0,
                  color: Colors.black,
                ),
                backgroundColor: appThemeYellowBgColor,
                foregroundColor: appThemeMerunColor,
              ),
            ),
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoutes().splash,
            // initialRoute: userLoggedIn
            //     ? AppRoutes().afterLoginHome
            //     : AppRoutes().languageSelection,
            // initialRoute: ((userLanguageId == 'en') || (userLanguageId == 'te'))
            //     ? AppRoutes().loginRegisterSkip
            //     : AppRoutes().languageSelection,
            // initialRoute: AppRoutes().languageSelection,
            routes: {
              AppRoutes().languageSelection: (context) =>
                  const LanguageSelectionScreen(),
              AppRoutes().loginRegisterSkip: (context) =>
                  const SignInRegisterSkipScreen(),
              AppRoutes().beforeLoginMain: (context) =>
                  const BLoginMainScreen(),
              AppRoutes().afterLoginHome: (context) => AfterLoginHomePage(
                    userData: loggedInUser,
                    // profileComplete: loggedInUser.profileComplete!,
                  ),
              AppRoutes().login: (context) => const LoginScreen(),
              AppRoutes().forgotPassword: (context) =>
                  const ForgotPasswordScreen(),
              AppRoutes().loginwithOTP: (context) => const LoginWithOTPScreen(),
              AppRoutes().packages: (context) => const PackagesScreen(),
              AppRoutes().comparePackages: (context) =>
                  const ComparePackagesScreen(),
              AppRoutes().events: (context) => const EventsScreen(),
              AppRoutes().eventRegistration: (context) =>
                  const EventRegistrationScreen(),
              AppRoutes().branches: (context) => const BranchesScreen(),
              AppRoutes().successStoriesList: (context) =>
                  const SuccessStoriesListScreen(),
              // AppRoutes().successStories: (context) => const SuccessStoryInfo(),
              AppRoutes().uploadSuccessStories: (context) =>
                  const UploadSuccessStoryScreen(),
              AppRoutes().contactUs: (context) => const ContactUsScreen(),
              AppRoutes().aboutUs: (context) => const AboutUsScreen(),
              AppRoutes().leaveMessage: (context) => const LeaveMessageScreen(),
              AppRoutes().faqs: (context) => const FAQSScreen(),
              AppRoutes().feedback: (context) => const FeedbackScreen(),
              AppRoutes().fraudAlertTips: (context) =>
                  const FraudAlertTipsScreen(),
              AppRoutes().reportFraudGrievance: (context) =>
                  const ReportFraudScreen(),
              AppRoutes().termsConditions: (context) =>
                  const TermsAnsConditionsScreen(),
              AppRoutes().privacyPolicy: (context) =>
                  const PrivacyPolicyScreen(),
              AppRoutes().disclaimer: (context) => const DisclaimerScreen(),
              AppRoutes().cSRPolicy: (context) => const CSRPolicyScreen(),
              AppRoutes().freeRegistration: (context) =>
                  const FreeRegistrationScreen(),
              AppRoutes().quickSearch: (context) => const QuickSearchScreen(),
              AppRoutes().browseProfileBy: (context) =>
                  const BrowseProfileByScreen(),
              AppRoutes().myMatches: (context) => MyMatchesScreen(),
              AppRoutes().privacysettings: (context) =>
                  const PrivacySettingsScreen(),
              //Connection Failed
              AppRoutes().connectionfailed: (context) =>
                  const ConnectionErrorScreen(),
              //Error Screen
              AppRoutes().error: (context) => const ErrorScreen(),
              //splash
              AppRoutes().splash: (context) => SplashScreen(
                    isLoggeIn: userLoggedIn,
                  ),
              //rewards
              AppRoutes().rewards: (context) => const RewardsScreen(),
              AppRoutes().eventloginscreen: (context) =>
                  const Eventloginscreen(),
              //refer and earn
              AppRoutes().referandearn: (context) => const ReferAndEarn(),
              AppRoutes().splash: (context) => SplashScreen(
                    isLoggeIn: userLoggedIn,
                  ),
            },
            builder: (context, child) {
              final mediaQuery = MediaQuery.of(context);
              return MediaQuery(
                data: mediaQuery.copyWith(
                    textScaler: const TextScaler.linear(1.0)),
                child: EasyLoading.init()(context, child),
              );
            },
          ),
        ),
      ),
    );
  }
}

class LocaleModel extends ChangeNotifier {
  Locale? _locale;

  Locale? get locale => _locale;

  void set(Locale locale) {
    _locale = locale;
    notifyListeners();
  }
}
