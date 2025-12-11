import 'dart:convert';

import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/popups/namastepopup.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/main.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/messages/mymessagespage.dart';
import 'package:pellipandiri/views/afterlogin/privacysettings/privacysettingsscreen.dart';
import 'package:pellipandiri/views/afterlogin/profile/myprofilescreen.dart';
import 'package:pellipandiri/views/blog/visitblogscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SideMenuWidget extends StatefulWidget {
  const SideMenuWidget({super.key});

  @override
  State<SideMenuWidget> createState() => _SideMenuWidgetState();
}

Widget sideMenuTitle(String screenName, Function() onClick) {
  return ListTile(
    title: Text(
      screenName,
      // textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins(
        color: appThemeMerunColor,
        fontSize: 20.0,
        fontWeight: FontWeight.w500,
      ),
    ),
    onTap: onClick,
  );
}

Widget sideMenuSubTitle(String screenName, Function() onClick) {
  return ListTile(
    title: Padding(
      padding: const EdgeInsets.fromLTRB(
        20.0,
        2.0,
        2.0,
        2.0,
      ),
      child: Text(
        screenName,
        // textAlign: TextAlign.center,pmjj
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.poppins(
          color: appThemeMerunColor,
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    onTap: onClick,
  );
}

String lang = PPSingletonClass.instance.userLanguageCode;

class _SideMenuWidgetState extends State<SideMenuWidget> {
  bool isUserLoggedIn = false;
  List<String> languesSupportedList = ['English', 'తెలుగు'];
  String? selectedLanguage;

  late LocaleModel localeModel;

  void updateSelectedlanguageCode(
      String newValue, LocaleModel localeModel) async {
    var storageService = SecureStorageService();

    // Save the selected language code to secure storage
    storageService.saveValueForKey(
      locallangcode,
      newValue == 'English' ? 'en' : 'te',
    );
    // Save the selected language code to shared preferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'lang',
      newValue == 'English' ? 'en' : 'te',
    );

    // Simulate a delay for the operation
    await Future.delayed(const Duration(seconds: 2), () {});

    // Retrieve the saved language code from secure storage
    final String localID =
        await SecureStorageService().getValueForKey(locallangcode);
    debugPrint('***** localID $localID');

    // Update the locale based on the selected language
    if (newValue == 'English') {
      localeModel.set(const Locale('en'));
      PPSingletonClass.instance.userLanguageCode = 'en';
      lang = 'en';
    } else if (newValue == 'తెలుగు') {
      localeModel.set(const Locale('te'));
      PPSingletonClass.instance.userLanguageCode = 'te';
      lang = 'te';
    }

    // Dismiss the loading indicator
    EasyLoading.dismiss();

    // Update the UI if the widget is still mounted
    if (mounted) {
      setState(() {});
    }
  }

  void gotoLeaveMessage() {
    Navigator.pushNamed(
      context,
      AppRoutes().leaveMessage,
    );
  }

  void gotoFeedback() {
    Navigator.pushNamed(
      context,
      AppRoutes().feedback,
    );
  }

  void gotoFaqs() {
    Navigator.pushNamed(
      context,
      AppRoutes().faqs,
    );
  }

  void gotoFraudAlertTips() {
    Navigator.pushNamed(
      context,
      AppRoutes().fraudAlertTips,
    );
  }

  void gotoReportFraud() {
    Navigator.pushNamed(
      context,
      AppRoutes().reportFraudGrievance,
    );
  }

  void gotoTC() {
    Navigator.pushNamed(
      context,
      AppRoutes().termsConditions,
    );
  }

  void gotoDisclaimer() {
    Navigator.pushNamed(
      context,
      AppRoutes().disclaimer,
    );
  }

  void gotoPrivacyPolicy() {
    Navigator.pushNamed(
      context,
      AppRoutes().privacyPolicy,
    );
  }

  void gotoCSRPolicy() {
    Navigator.pushNamed(
      context,
      AppRoutes().cSRPolicy,
    );
  }

  late List<Step> steps = [
    Step(
      title: Consumer(
          builder: (context, value, child) =>
              sideMenuTitle(AppLocalizations.of(context).help, () => null)),
      content: Consumer<LocaleModel>(
        builder: (context, value, child) => Column(
          children: [
            sideMenuSubTitle(
                AppLocalizations.of(context).leavemessage, gotoLeaveMessage),
            sideMenuSubTitle(
                AppLocalizations.of(context).feedback, gotoFeedback),
            sideMenuSubTitle(AppLocalizations.of(context).faqs, gotoFaqs),
            sideMenuSubTitle(AppLocalizations.of(context).fraudalerttips,
                gotoFraudAlertTips),
            sideMenuSubTitle(AppLocalizations.of(context).reportfraudgrievance,
                gotoReportFraud),
          ],
        ),
      ),
    ),
    Step(
      title: Consumer<LocaleModel>(
          builder: (context, value, child) =>
              sideMenuTitle(AppLocalizations.of(context).more, () => null)),
      content: Consumer<LocaleModel>(
        builder: (context, value, child) => Column(
          children: [
            sideMenuSubTitle(
                AppLocalizations.of(context).termsconditions, gotoTC),
            sideMenuSubTitle(
                AppLocalizations.of(context).disclaimer, gotoDisclaimer),
            sideMenuSubTitle(
                AppLocalizations.of(context).privacypolicy, gotoPrivacyPolicy),
            // sideMenuSubTitle(
            //     AppLocalizations.of(context).csrpolicy, gotoCSRPolicy),
          ],
        ),
      ),
    ),
    Step(
      title: Consumer<LocaleModel>(
          builder: (context, value, child) =>
              sideMenuTitle(AppLocalizations.of(context).language, () => null)),
      content: Consumer<LocaleModel>(
        builder: (context, localeModel, child) => Column(
          children: [
            StringsDropDownWidget(
              selectedValue: selectedLanguage,
              titleLabel: AppLocalizations.of(context).selectlanguage,
              valuesList: languesSupportedList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    selectedLanguage = newValue;
                  });
                }

                EasyLoading.show();
                updateSelectedlanguageCode(newValue!, localeModel);
                debugPrint('Selected language: $selectedLanguage');
              },
            ),
          ],
        ),
      ),
    ),
  ];

  Future<void> _launchUrl(
    Uri url,
  ) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Widget _renderSteps() {
    return ExpansionPanelList.radio(
      dividerColor: Colors.white,
      expandIconColor: appThemeMerunColor,
      elevation: 0.0,
      children: steps.map<ExpansionPanelRadio>((Step step) {
        return ExpansionPanelRadio(
          headerBuilder: (BuildContext context, bool isExpanded) {
            return step.title;
          },
          body: step.content,
          value: step.title,
        );
      }).toList(),
    );
  }

  UserModel loggedInUser = UserModel();
  void updateUserLoginStatus() async {
    String registeredId =
        await SecureStorageService().getValueForKey(registrationIdKey);
    debugPrint('*** \n registeredId ===> $registeredId \n');

    isUserLoggedIn = registeredId.length > 3;

    String loggedInUserInfo =
        await SecureStorageService().getValueForKey(userInfo);
    debugPrint('*** \n loggedInUserInfo ===> $loggedInUserInfo \n');
    if ((loggedInUserInfo.isNotEmpty) && isUserLoggedIn) {
      loggedInUser = UserModel.fromJson(
        jsonDecode(
          loggedInUserInfo,
        ),
      );
    }
    debugPrint(
      '*** \n logged In User ===> ${loggedInUser.registerId} ${loggedInUser.name} \n',
    );
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Free Registration');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      updateUserLoginStatus();
      _initPackageInfo();
      localeModel = LocaleModel();
    });
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  PackageInfo _packageInfo = PackageInfo(
    appName: 'Pellipandiri',
    packageName: '',
    version: '0.1.2',
    buildNumber: '',
    buildSignature: '',
    installerStore: '',
  );
  bool isUserEligibleForOffer(int timestamp) {
    // Convert UNIX timestamp (seconds) to DateTime
    DateTime registrationDate =
        DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    // Define the offer period
    DateTime offerStart = DateTime(2025, 7, 1); // inclusive
    DateTime offerEnd = DateTime(2025, 7, 24, 23, 59, 59); // inclusive

    // Check if registration is within the offer window
    return registrationDate
            .isAfter(offerStart.subtract(const Duration(seconds: 1))) &&
        registrationDate.isBefore(offerEnd.add(const Duration(seconds: 1)));
  }

  @override
  Widget build(BuildContext context) {
    // String? date = PPSingletonClass().loggedInUser?.datecreated;
    // int createdDate = int.tryParse(date ?? "0") ?? 0;
    // final bool isTmestamp = isUserEligibleForOffer(createdDate);

    // var selectedLocale = Localizations.localeOf(context).toString();
    // if (selectedLocale == 'en') {
    //   selectedLanguage = 'English';
    // }
    // if (selectedLocale == 'te') {
    //   selectedLanguage = 'Telugu';
    // }
    return ListView(
      // Important: Remove any padding from the ListView.
      padding: const EdgeInsets.symmetric(
        horizontal: 8.0,
        vertical: 4.0,
      ),
      children: [
        DrawerHeader(
          padding: const EdgeInsets.fromLTRB(
            16.0,
            4,
            4.0,
            4.0,
          ),
          margin: EdgeInsets.zero,
          child: Image.asset(
            (PPSingletonClass.instance.userLanguageCode == 'te')
                ? 'assets/eptelugulogoremovebg.png'
                : 'assets/eplogormbg.png',
            fit: BoxFit.contain,
            width: 250.0,
          ),
        ),

        isUserLoggedIn
            ? Column(
                children: [
                  //Home
                  sideMenuTitle(
                    AppLocalizations.of(context).home,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => AfterLoginHomePage(
                          userData: loggedInUser,
                        ),
                      ),
                    ),
                  ),

                  //My Profile
                  sideMenuTitle(
                    AppLocalizations.of(context).myprofile,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const EditProfileScreen(),
                      ),
                    ),
                  ),

                  //Privacy Settings
                  sideMenuTitle(
                    AppLocalizations.of(context).privacysettings,
                    () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const PrivacySettingsScreen(),
                      ),
                    ),
                  ),

                  //My Messages
                  sideMenuTitle(
                    AppLocalizations.of(context).mymessages,
                    () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => MyMessagesScreen(
                          messageSection: 0,
                          messageTitle:
                              AppLocalizations.of(context).expressinterestsent,
                          msgboxcategory: 'outbox',
                          subCatIndex: 0,
                        ),
                      ),
                    ),
                  ),

                  //My Matches
                  // sideMenuTitle(
                  //   'My Matches',
                  //   () => Navigator.of(context).pushNamed(
                  //     AppRoutes().myMatches,
                  //   ),
                  // ),
                ],
              )
            :
            //Home
            sideMenuTitle(
                AppLocalizations.of(context).home,
                () => Navigator.pushNamed(
                  context,
                  AppRoutes().beforeLoginMain,
                ),
              ),
        //Packages

        sideMenuTitle(
          AppLocalizations.of(context).packages,
          () => Navigator.of(context).pushNamed(
            AppRoutes().packages,
          ),
        ),

        //Branches
        sideMenuTitle(
          AppLocalizations.of(context).branches,
          () => Navigator.of(context).pushNamed(
            AppRoutes().branches,
          ),
        ),
        //Success Stories
        sideMenuTitle(
          AppLocalizations.of(context).successstories,
          () => Navigator.of(context).pushNamed(
            AppRoutes().successStoriesList,
          ),
        ),

        //About Us
        sideMenuTitle(
          AppLocalizations.of(context).aboutus,
          () => Navigator.of(context).pushNamed(
            AppRoutes().aboutUs,
          ),
        ),

        //Contact Us
        sideMenuTitle(
          AppLocalizations.of(context).contactus,
          () => Navigator.of(context).pushNamed(
            AppRoutes().contactUs,
          ),
        ),

        //rewards
        isUserLoggedIn
            ? sideMenuTitle(
                AppLocalizations.of(context).rewards,
                () => Navigator.of(context).pushNamed(
                  AppRoutes().rewards,
                ),
              )
            : SizedBox(),

        //Refer and earn
        isUserLoggedIn
            ? sideMenuTitle(
                AppLocalizations.of(context).referaandearn,
                () => Navigator.of(context).pushNamed(AppRoutes().referandearn),
              )
            : SizedBox(),

        //Namste icon
        sideMenuTitle(AppLocalizations.of(context).requestcallback,
            // () => Navigator.of(context).pushNamed(
            //   AppRoutes().contactUs,
            // ),
            () {
          showDialog(
              context: context,
              builder: (context) {
                return const NamastePopUp();
              });
        }),
        _renderSteps(),
        //Language selection after login
        isUserLoggedIn
            ? PPleadingIconTextButton(
                titleText: AppLocalizations.of(context).logout,
                onClick: () {
                  debugPrint('user logout');
                  // SecureStorageService().deleteAll();
                  // Navigator.of(context).pushNamedAndRemoveUntil(
                  //     AppRoutes().loginRegisterSkip, (route) => false);
                  showLogoutAlertDialog(context);
                },
                titleColor: appThemeYellowBgColor,
                borderColor: appThemeMerunColor,
                bgColor: appThemeMerunColor,
                buttonIcon: Icon(
                  Icons.account_circle,
                  color: appThemeYellowBgColor,
                  size: 24.0,
                ),
              )
            : PPTextButton(
                onClick: () {
                  debugPrint('Tapped login');
                  Navigator.of(context).pushNamed(AppRoutes().login);
                },
                titleText: AppLocalizations.of(context).login,
              ),
        PPCTextButton(
          titleText: AppLocalizations.of(context).visitpellipandiriblog,
          onClick: () {
            debugPrint('Visit Pellipandiri Blog tapped');
            //VisitBlogScreen
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const VisitBlogScreen(),
              ),
            );
          },
          titleColor: appThemeMerunColor,
          borderColor: appThemeYellowBgColor,
          bgColor: appThemeYellowBgColor,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).followus,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {
                    debugPrint(
                      'Whatsapp Tapped',
                    );
                    Uri whatsappurl = Uri.parse(
                      // 'https://api.whatsapp.com/message/TILAGMFACB46G1?autoload=1&app_absent=0',
                      // 'https://whatsapp.com/channel/0029VaAW6osLo4hfqBqDvZ2L',
                      'https://wa.me/message/TILAGMFACB46G1',
                    );
                    _launchUrl(whatsappurl);
                  },
                  icon: FaIcon(
                    FontAwesomeIcons.whatsapp,
                    color: appThemeMerunColor,
                    size: 32.0,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    debugPrint(
                      'Facebook Tapped',
                    );
                    Uri fburl = Uri.parse(
                        'https://www.facebook.com/eenadupellipandiriofficial');
                    _launchUrl(fburl);
                  },
                  icon: FaIcon(
                    FontAwesomeIcons.facebook,
                    color: appThemeMerunColor,
                    size: 32.0,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    debugPrint(
                      'Instagram Tapped',
                    );
                    Uri instaurl = Uri.parse(
                        'https://www.instagram.com/eenadu_pellipandiri/');
                    _launchUrl(instaurl);
                  },
                  icon: FaIcon(
                    FontAwesomeIcons.instagram,
                    color: appThemeMerunColor,
                    size: 32.0,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    debugPrint(
                      'Linkedin Tapped',
                    );
                    Uri linkedinurl = Uri.parse(
                        'https://www.linkedin.com/company/eenadu-pellipandiri-453813217');
                    _launchUrl(linkedinurl);
                  },
                  icon: FaIcon(
                    FontAwesomeIcons.linkedinIn,
                    color: appThemeMerunColor,
                    size: 32.0,
                  ),
                ),
                // IconButton(
                //   onPressed: () {
                //     debugPrint(
                //       'Twitter Tapped',
                //     );
                //     Uri twitterurl = Uri.parse(
                //         'https://www.facebook.com/eenadupellipandiriofficial');
                //     _launchUrl(twitterurl);
                //   },
                //   icon: FaIcon(
                //     FontAwesomeIcons.twitter,
                //     color: appThemeMerunColor,
                //     size: 32.0,
                //   ),
                // ),
                // IconButton(
                //   onPressed: () {
                //     debugPrint(
                //       'Youtube Tapped',
                //     );
                //   },
                //   icon: FaIcon(
                //     FontAwesomeIcons.youtube,
                //     color: appThemeMerunColor,
                //     size: 32.0,
                //   ),
                // ),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Center(
              child: Text(
                'V ${_packageInfo.version}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.normal,
                      color: appThemeMerunColor,
                    ),
              ),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
          ],
        )
      ],
    );
  }
}
