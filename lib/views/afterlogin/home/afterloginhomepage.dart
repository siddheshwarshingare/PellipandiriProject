// ignore_for_file: library_prefixes, unrelated_type_equality_checks

import 'package:flutter/material.dart';
// import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/network/connectivityservice.dart';
import 'package:pellipandiri/providers/home_screen_provider.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/viewcomponents/matchprofilecardwidget.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/afterlogin/afpackages/afpackagesscreen.dart';
import 'package:pellipandiri/views/afterlogin/matches/dailyweeklymatchscreen.dart';
import 'package:pellipandiri/views/afterlogin/matches/mymatchesscreen.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/afterlogin/searchprofiles/searchprofilescreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
// import 'package:pellipandiri/views/popups/homescreenprofilecompletepopup.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import 'package:pellipandiri/services/apierrors.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart' as shareD;
import '../../../main.dart';
import '../../popups/homescreenprofilecompletepopup.dart';
//AppLocalizations.of(context).yes,

class AfterLoginHomePage extends StatefulWidget {
  final UserModel userData;
  // final ProfileComplete profileComplete;
  const AfterLoginHomePage({
    super.key,
    required this.userData,
    // required this.profileComplete,
  });

  @override
  State<AfterLoginHomePage> createState() => _AfterLoginHomePageState();
}

final ApiService apiService = ApiService();

var storageService = SecureStorageService();

Future<void> authenticateUser() async {
  String rid = await storageService.getValueForKey(registrationIdKey);
  String pid = await storageService.getValueForKey(profileIdKey);

  // Don't attempt to authenticate if credentials are missing
  if (rid.isEmpty || pid.isEmpty) {
    debugPrint('Skipping authentication - missing rid or pid');
    return;
  }

  var params = {"rid": rid, "pid": pid};
  final authKey = getHmacHashInBase64FromJSON(params);
  // debugPrint("object***************************************************");
  // String? stringOfItems = await storageService.getValueForKey(userInfo);
  // final user = jsonDecode(stringOfItems) as Map<String, dynamic>;

  // debugPrint("${user['is_idProof_verified']}");
  // debugPrint("***************************************************");
  // debugPrint(await storageService.getValueForKey(userData.is_idProof_verified));
  // EasyLoading.show();
  try {
    Response baseResponse = await apiService.post(
      ApiConstants.getloginReOpen,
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

    debugPrint(
        "lib/views/afterlogin/home/afterloginhomepage.dart \n=> $responseBody");
    if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
      debugPrint('Success Response');

      if (successResponse.data?.last != null) {
        ProfileComplete profileComplete =
            successResponse.data!.first.profileComplete!;
        debugPrint("Profile Complete ${profileComplete.totalprogress}");
        UserModel userData = successResponse.data!.last;
        debugPrint(userData.toString());
        // var storageService = SecureStorageService();
        // storageService.deleteValueForKey(userInfo);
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
        storageService.getValueForKey(userInfo);
        PPSingletonClass.instance.loggedInUser = userData;
        // do something to wait for 2 seconds
        await Future.delayed(const Duration(seconds: 2), () {});

        EasyLoading.dismiss();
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

class _AfterLoginHomePageState extends State<AfterLoginHomePage> {
  int _selectedIndex = 0;
  bool isInternetOff = false;

  late ConnectivityService _connectivityService;

  void _onItemTapped(int index) {
    debugPrint('_onItemTapped $index');

    setState(() {
      _selectedIndex = index;
    });
  }

  void languageSet() async {
    LocaleModel localeModel = LocaleModel();
    final String localID =
        await SecureStorageService().getValueForKey(locallangcode);
    debugPrint('***** localID $localID');
    final prefs = await shareD.SharedPreferences.getInstance();

    // await prefs.setString(
    //     locallangcode, PPSingletonClass.instance.userLanguageCode);
    final storedLangCode = prefs.getString("lang");
    debugPrint('***** Stored language code: $storedLangCode');

    // Update the locale based on the selected language

    if (storedLangCode == null || storedLangCode.contains("en")) {
      localeModel.set(const Locale('en'));
      PPSingletonClass.instance.userLanguageCode = 'en';
    } else {
      localeModel.set(const Locale('te'));
      PPSingletonClass.instance.userLanguageCode = 'te';
    }
    setState(() {});
  }

  @override
  void initState() {
    // languageSet();
    super.initState();
    debugPrint('AfterLoginHomePage');

// Initialize the ConnectivityService
    _connectivityService = ConnectivityService(context);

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

  @override
  void dispose() {
    // Dispose of the ConnectivityService to clean up resources
    _connectivityService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> widgetOptions = <Widget>[
      AfterLoginHomePageWidget(
        userData: widget.userData,
      ),
      MyMatchesScreen(),
      const AFPackagesScreen(),
      const EventsScreen(),
      const SearchProfileScreen(),
    ];
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        debugPrint('On PopScope - Result: $result');
        setState(() {
          _selectedIndex = 0;
        });
      },
      child: AfterLoginPelliPandiriScaffold(
        body: widgetOptions.elementAt(_selectedIndex),
        onTap: _onItemTapped,
        selectedIndex: _selectedIndex,
      ),
    );
  }
}

Widget matchesCountWidget(
  BuildContext context,
  String title,
  String count,
) {
  return Container(
    padding: const EdgeInsets.all(8.0),
    decoration: const BoxDecoration(
      color: Colors.yellow,
      borderRadius: BorderRadius.all(
        Radius.circular(8.0),
      ),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          overflow: TextOverflow.ellipsis,
          // maxLines: 1,
          style: MediaQuery.sizeOf(context).width <= 480
              ? Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: appThemeMerunColor,
                  )
              : Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 29,
                    color: appThemeMerunColor,
                  ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(count,
                style: MediaQuery.sizeOf(context).width <= 480
                    ? Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: appThemeMerunColor,
                        )
                    : Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: appThemeMerunColor,
                        )),
            const Icon(
              Icons.favorite,
              size: 12.0,
              color: Colors.pink,
            ),
          ],
        ),
      ],
    ),
  );
}

class AfterLoginHomePageWidget extends StatefulWidget {
  final UserModel userData;
  const AfterLoginHomePageWidget({
    super.key,
    required this.userData,
  });

  @override
  State<AfterLoginHomePageWidget> createState() =>
      _AfterLoginHomePageWidgetState();
}

class _AfterLoginHomePageWidgetState extends State<AfterLoginHomePageWidget>
    with WidgetsBindingObserver {
  String pkgExpDateTimeString = '';
  // AfterLoginHomeData? afterLoginHomeData;
  // List<Memulike> suitableMatchesList = [];
  // List<Memulike> memulikeMatchesList = [];
  // List<Memulike> recentMatchesList = [];
  // List<Memulike> premiumMatchesList = [];
  // bool isLoading = true;
  // bool isAppInForeground = true;
  // bool isDataLoaded = true;

  // String dailyMatchesCount = '0';
  // String weeklyMatchesCount = '0';

  UserModel loggedInUser = UserModel();
  Widget _buildMatchCardShimmer() {
    return SizedBox(
      // height: MediaQuery.sizeOf(context).width <= 480
      //     ? MediaQuery.sizeOf(context).width / 1
      //     : 480,
      width: 300,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholder
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Profile info placeholders
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 150,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 200,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 120,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileShimmer() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile header shimmer
            Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Profile image and basic info
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Profile image placeholder
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Profile details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Name placeholder
                              Container(
                                width: 150,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Profile ID placeholder
                              Container(
                                width: 120,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Membership status placeholder
                              Container(
                                width: 180,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Profile completion bar
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Profile completion text placeholder
                        Container(
                          width: 200,
                          height: 16,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Progress bar placeholder
                        Container(
                          width: double.infinity,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Matches section shimmer
            Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section title placeholder
                  Container(
                    width: 150,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Match count boxes
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Match cards section
                  Container(
                    width: 200,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Match cards
                  SizedBox(
                    height: 400,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          width: 280,
                          margin: const EdgeInsets.only(right: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        );
                      },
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

  void loadLoggedInUserInfo() async {
    // First check if we have updated user data in the singleton
    if (PPSingletonClass.instance.loggedInUser != null) {
      // Always get the latest user data from the singleton
      loggedInUser = PPSingletonClass.instance.loggedInUser!;
    } else {
      // Fallback to widget data if singleton isn't populated yet
      loggedInUser = widget.userData;
      PPSingletonClass.instance.loggedInUser = loggedInUser;
    }

    debugPrint(
      '*** \n logged In User ===> ${loggedInUser.registerId} ${loggedInUser.name} \n',
    );
    debugPrint('Package Exp Date ${loggedInUser.pkgExp}');
    if ((loggedInUser.pkgExp != "0")) {
      DateTime pkgExpDateTime = DateTime.fromMillisecondsSinceEpoch(
        int.parse(loggedInUser.pkgExp ?? '0') * 1000,
      );
      debugPrint('Created pkgExpDateTime $pkgExpDateTime');
      pkgExpDateTimeString = DateFormat('dd-MMM-yy').format(pkgExpDateTime);
    }

    // Force UI update
    if (mounted) {
      setState(() {});
    }
  }

  final ApiService apiService = ApiService();

  // Future<void> getDataFromAPI() async {
  //   // EasyLoading.show();
  //   final params = {
  //     "rid": widget.userData.registerId,
  //     "pid": widget.userData.profileId,
  //     "lang":
  //         (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
  //     //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
  //   };
  //   final authKey = getHmacHashInBase64FromJSON(params);

  //   try {
  //     Response baseResponse = await apiService.post(
  //       ApiConstants.alHomeWeb,
  //       {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
  //     );
  //     String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
  //     AfterLoginHomeWebResponseModel successResponse =
  //         AfterLoginHomeWebResponseModel.fromJson(
  //       jsonDecode(
  //         responseBody,
  //       ),
  //     );
  //     EasyLoading.dismiss();
  //     if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
  //       debugPrint('Success Response');
  //       setState(() {
  //         afterLoginHomeData = successResponse.data;
  //         PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
  //       });
  //       // storeData(afterLoginHomeData!);
  //       debugPrint(
  //           "######################################${afterLoginHomeData!.toJson().toString()}");
  //       getMatches();
  //     } else {
  //       EasyLoading.showError(
  //         successResponse.errorDetails?.first.errorDescription ?? "API Error",
  //       );
  //     }
  //   } on AppException catch (error) {
  //     EasyLoading.dismiss();
  //     EasyLoading.showError(
  //       error.toString(),
  //     );
  //   }
  // }

  // Future<void> getMatches() async {
  //   // EasyLoading.show();
  //   final params = {
  //     "rid": widget.userData.registerId,
  //     "pid": widget.userData.profileId,
  //     "lang":
  //         (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
  //     //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
  //   };
  //   final authKey = getHmacHashInBase64FromJSON(params);

  //   try {
  //     Response baseResponse = await apiService.post(
  //       ApiConstants.alHomeMatches,
  //       {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
  //     );
  //     String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
  //     AfterLoginHomeMatchesResponseModel successResponse =
  //         AfterLoginHomeMatchesResponseModel.fromJson(
  //       jsonDecode(
  //         responseBody,
  //       ),
  //     );
  //     EasyLoading.dismiss();
  //     if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
  //       debugPrint('Success Response');
  //       setState(() {
  //         // final SharedPreferences prefs = await SharedPreferences.getInstance();
  //         suitableMatchesList = successResponse.data?.first.suitable ?? [];
  //         recentMatchesList = successResponse.data?.first.recent ?? [];
  //         memulikeMatchesList = successResponse.data?.first.memulike ?? [];
  //         premiumMatchesList = successResponse.data?.first.premium ?? [];
  //         isLoading = false;
  //         //await prefs.setStringList('items', <String>['Earth', 'Moon', 'Sun']);
  //       });
  //       EasyLoading.dismiss();
  //       getDailyMatchesCount();
  //       getWeeklyMatchesCount();
  //       showIncompleteDetailsPopups();
  //     } else {
  //       EasyLoading.showError(
  //         successResponse.errorDetails?.first.errorDescription ?? "API Error",
  //       );
  //     }
  //   } on AppException catch (error) {
  //     EasyLoading.dismiss();
  //     EasyLoading.showError(
  //       error.toString(),
  //     );
  //   }
  // }

  // void showIncompleteDetailsPopups() {
  //   debugPrint('showIncompleteDetailsPopups');
  //   List<Widget> popupsList = [
  //     // ProfileCompletenessInfoPopup(
  //     //   afterLoginHomeData: afterLoginHomeData!,
  //     //   userModel: loggedInUser,
  //     // ),
  //     // const VerifyEmailPopup(),
  //     // const UploadIDProofPopup(),
  //     // const UploadPhotosPopup(),
  //     // const UpgradeToPaidMembershipPopup(),
  //   ];
  //   if (afterLoginHomeData?.profileComplete?.totalprogress != 100) {
  //     popupsList.add(
  //       ProfileCompletenessInfoPopup(
  //         afterLoginHomeData: afterLoginHomeData!,
  //         userModel: loggedInUser,
  //       ),
  //     );
  //   }
  //   if (loggedInUser.isEmailVerified != '1') {
  //     popupsList.add(
  //       const VerifyEmailPopup(),
  //     );
  //   }
  //   if (loggedInUser.isIdProofVerified != 'Y') {
  //     popupsList.add(
  //       const UploadIDProofPopup(),
  //     );
  //   }

  //   if (loggedInUser.photoPop == 1) {
  //     popupsList.add(
  //       const UploadPhotosPopup(),
  //     );
  //   }

  //   if (loggedInUser.memPop == 1) {
  //     popupsList.add(
  //       const UpgradeToPaidMembershipPopup(),
  //     );
  //   }

  //   popupsList.isNotEmpty
  //       ? showDialog(
  //           context: context,
  //           builder: (context) {
  //             return HomepagePopupsWidget(popUpsList: popupsList);
  //           })
  //       : null;
  // }

  // Future<void> getDailyMatchesCount() async {
  //   final params = {
  //     "rid": widget.userData.registerId,
  //     "profileid": widget.userData.profileId,
  //     "RGENDER": (loggedInUser.gender == "M") ? "F" : "M",
  //     "START": "0",
  //     "END": "1000000",
  //     "CNT": "*",
  //     "lang":
  //         (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
  //     //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
  //   };

  //   final authKey = getHmacHashInBase64FromJSON(params);

  //   try {
  //     Response baseResponse = await apiService.post(
  //       ApiConstants.dailymatchescount,
  //       {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
  //     );
  //     String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
  //     MatchesCountResponseModel successResponse =
  //         MatchesCountResponseModel.fromJson(
  //       jsonDecode(
  //         responseBody,
  //       ),
  //     );
  //     EasyLoading.dismiss();
  //     if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
  //       debugPrint('Success Response');
  //       setState(() {
  //         dailyMatchesCount =
  //             (successResponse.data?.first.count ?? 0).toString();
  //       });
  //     } else {
  //       EasyLoading.showError(
  //         successResponse.errorDetails?.first.errorDescription ?? "API Error",
  //       );
  //     }
  //   } on AppException catch (error) {
  //     EasyLoading.dismiss();
  //     EasyLoading.showError(
  //       error.toString(),
  //     );
  //   }
  // }

  // Future<void> getWeeklyMatchesCount() async {
  //   final params = {
  //     "rid": widget.userData.registerId,
  //     "profileid": widget.userData.profileId,
  //     "RGENDER": (loggedInUser.gender == "M") ? "F" : "M",
  //     "START": "0",
  //     "END": "1000000",
  //     "CNT": "*",
  //     "lang":
  //         (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
  //     //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
  //   };

  //   final authKey = getHmacHashInBase64FromJSON(params);

  //   try {
  //     Response baseResponse = await apiService.post(
  //       ApiConstants.weeklymatchescount,
  //       {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
  //     );
  //     String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
  //     MatchesCountResponseModel successResponse =
  //         MatchesCountResponseModel.fromJson(
  //       jsonDecode(
  //         responseBody,
  //       ),
  //     );
  //     EasyLoading.dismiss();
  //     if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
  //       debugPrint('Success Response');
  //       setState(() {
  //         weeklyMatchesCount =
  //             (successResponse.data?.first.count ?? 0).toString();
  //       });
  //     } else {
  //       EasyLoading.showError(
  //         successResponse.errorDetails?.first.errorDescription ?? "API Error",
  //       );
  //     }
  //   } on AppException catch (error) {
  //     EasyLoading.dismiss();
  //     EasyLoading.showError(
  //       error.toString(),
  //     );
  //   }
  // }

  MembersInfoData? membersProfile;
  // Define a function that takes a json string as an argument and returns the count of true values
  int countTrue(Map<String, dynamic> matchingdata) {
    // Initialize the count variable
    int trueCount = 0;

    // Loop through the map keys and values
    matchingdata.forEach((key, value) {
      // Check if the value is a map object
      if (value is Map) {
        // Get the value of the ismatched key
        String ismatched = value['ismatched'];

        // Increment the count variable if the value of ismatched is true
        if (ismatched == 'true') {
          trueCount++;
        }
      }
    });

    // Return the count of true values
    return trueCount;
  }

  late HomeScreenProvider _homeScreenProvider;

  @override
  void initState() {
    super.initState();
    debugPrint('AfterLoginHomePage');
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Safe place to access provider
    _homeScreenProvider =
        Provider.of<HomeScreenProvider>(context, listen: false);

    // You can call API or attach listeners after the first build frame
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _homeScreenProvider.getDataFromAPI(widget.userData, context);
      loadLoggedInUserInfo();
      _homeScreenProvider.addListener(_onProviderChanged);
    });
  }

  @override
  void dispose() {
    _homeScreenProvider.removeListener(_onProviderChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _onProviderChanged() {
    if (mounted) {
      loadLoggedInUserInfo();
    }
  }

  // Future<void> storeData(AfterLoginHomeData data) async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   //await prefs.setBool('storeData', isDataLoaded);
  //   // await prefs.setString('storeData', isDataLoaded.toString());
  //   debugPrint(
  //       "********************************${prefs.getString('storeData').toString()}");
  //   // After storing data, you can call setState to update the UI
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    // debugPrint(
    //     "***********************************************Package Name==${afterLoginHomeData.toString()}");

    return Consumer<HomeScreenProvider>(builder: (context, provider, child) {
      AfterLoginHomeData? afterLoginHomeData = provider.afterLoginHomeData;
      List<Memulike>? suitableMatchesList = provider.suitableMatchesList;
      List<Memulike>? memulikeMatchesList = provider.memulikeMatchesList;
      List<Memulike>? recentMatchesList = provider.recentMatchesList;
      List<Memulike>? premiumMatchesList = provider.premiumMatchesList;

      // Always use the latest user data from the singleton
      loggedInUser = PPSingletonClass.instance.loggedInUser!;

      debugPrint(
          "*****************************************88888888888888Package Name==${loggedInUser.packageName}");
      debugPrint(
          "***********************************************Thumbnail 44444 Name==${loggedInUser.path}");
      debugPrint(
          "******************************************55*Thumbnail 555555  Name==${loggedInUser.mediumpath}");
      debugPrint(
          "*******************************************t**Thumbnail 666666 Name==${loggedInUser.thumbnailpath}");

      return RefreshIndicator(
        onRefresh: () async {
          await provider.getDataFromAPI(widget.userData, context);
          loadLoggedInUserInfo();
          return;
        },
        child: afterLoginHomeData == null
            ? _buildProfileShimmer()

            // loggedInUser.gender=="M"?
            // loggedInUser.path ==
            //             'https://pellipandiri-new-bucket.s3.ap-south-1.amazonaws.com/assets/images/male.jpg' ||
            //         loggedInUser.path == null
            //     ?
            //     PPleadingIconTextButton(
            //         titleText: AppLocalizations.of(context).addoreditphotos,
            //         onClick: () {
            //           debugPrint('Add or Edit Photos tapped');

            //           Navigator.of(context).push(
            //             MaterialPageRoute<void>(
            //               builder: (BuildContext context) =>
            //                   const EditProfileScreen(
            //                 firstIndex: 2,
            //               ),
            //             ),
            //           );
            //         },
            //         titleColor: Colors.white,
            //         borderColor: HexColor('33CEB9'),
            //         bgColor: HexColor('33CEB9'),
            //         isRounded: true,
            //         fontSize: MediaQuery.sizeOf(context).width <= 480 ? 11 : 22,
            //         buttonIcon: const Icon(
            //           Icons.image,
            //           color: Colors.white,
            //         ),
            //       )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: HexColor('FFD23E'),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(0),
                          bottom: Radius.circular(32.0),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                (loggedInUser.thumbnailpath != null)
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.pink,
                                              width: 2.0,
                                            ),
                                            borderRadius:
                                                //     //Radius of outer border
                                                BorderRadius.circular(12),
                                          ),
                                          child: Stack(
                                            children: [
                                              ClipRRect(
                                                //Radius of images it is little bit less of outer border.
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: Image.network(
                                                  // Add a unique key with timestamp to force image refresh
                                                  "${loggedInUser.path!}?v=${DateTime.now().millisecondsSinceEpoch}",
                                                  key: ValueKey(
                                                      "profile_${loggedInUser.profileId}_${DateTime.now().millisecondsSinceEpoch}"),
                                                  headers: {
                                                    "referer":
                                                        ApiConstants.referVal
                                                  },
                                                  // width: 110,
                                                  // height: 110,
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.13,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.13,
                                                  fit: BoxFit.fill,
                                                  // Disable image caching to ensure we get the latest image
                                                  cacheWidth: null,
                                                  cacheHeight: null,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    debugPrint(
                                                        'Error in loading image $error');
                                                    return const Center(
                                                      child: SizedBox(
                                                        width: 110,
                                                        height: 110,
                                                        child: Icon(
                                                          size: 100,
                                                          Icons.person,
                                                          color: Colors.grey,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              loggedInUser.packageName ==
                                                          'SubhaSankalpam' ||
                                                      loggedInUser
                                                              .packageName ==
                                                          'SubhaSankalpam VIP'
                                                  ? ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              0),
                                                      child: Align(
                                                        alignment: Alignment
                                                            .topLeft, // Aligns the image to the right
                                                        child: Container(
                                                          decoration:
                                                              const BoxDecoration(
                                                            image:
                                                                DecorationImage(
                                                              image: AssetImage(
                                                                  'assets/premiumlogot.png'),
                                                            ),
                                                          ),
                                                          width:
                                                              40.0, // You might need to set the width to display the image properly
                                                          height: 40.0,
                                                        ),
                                                      ),
                                                    )
                                                  : const SizedBox(),
                                            ],
                                          ),
                                        ),
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute<void>(
                                              builder: (BuildContext context) =>
                                                  const EditProfileScreen(
                                                firstIndex: 2,
                                              ), // Replace with your upload image screen
                                            ),
                                          );
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors
                                                  .pink, // Set the border color here
                                              width:
                                                  2.0, // Set the border width here
                                            ),
                                            borderRadius: BorderRadius.circular(
                                                13.0), // Apply border radius here too
                                          ),
                                          child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(11),
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    width: 120,
                                                    height: 120,
                                                    color: Colors.grey[
                                                        300], // Background color for the icon container
                                                    child: const Icon(
                                                      Icons.person,
                                                      size: 100,
                                                      color: Color.fromARGB(
                                                          255,
                                                          173,
                                                          225,
                                                          210), // Color of the error icon
                                                    ),
                                                  ),
                                                  // This is for free user when user not added photo
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 80, left: 18),
                                                    child: Text(
                                                        AppLocalizations.of(
                                                                context)
                                                            .addphoto,
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .titleLarge
                                                            ?.copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  appThemeMerunColor,
                                                            )),
                                                  )
                                                ],
                                              )),
                                        ),
                                      ),
                                MediaQuery.sizeOf(context).width <= 480
                                    ? const SizedBox(
                                        width: 10,
                                      )
                                    : const SizedBox(
                                        width: 40,
                                      ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      RichText(
                                        overflow: TextOverflow.ellipsis,
                                        // textAlign: TextAlign.center,
                                        text: TextSpan(
                                          children: <TextSpan>[
                                            //welcome
                                            TextSpan(
                                                text:
                                                    '${AppLocalizations.of(context).welcome} ',
                                                style: MediaQuery.sizeOf(
                                                                context)
                                                            .width <=
                                                        480
                                                    ? Theme.of(context)
                                                        .textTheme
                                                        .titleLarge
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color:
                                                              appThemeMerunColor,
                                                        )
                                                    : Theme.of(context)
                                                        .textTheme
                                                        .titleLarge
                                                        ?.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 22,
                                                          color:
                                                              appThemeMerunColor,
                                                        )),
                                            //name
                                            TextSpan(
                                              text: afterLoginHomeData
                                                      .basicInfo?.name ??
                                                  '',
                                              style: MediaQuery.sizeOf(context)
                                                          .width <=
                                                      480
                                                  ? Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            appThemeMerunColor,
                                                      )
                                                  : Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 22,
                                                        color:
                                                            appThemeMerunColor,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      //profile Id
                                      Text(
                                          '${AppLocalizations.of(context).profileid} : ${afterLoginHomeData.basicInfo?.profileid}',
                                          style: MediaQuery.sizeOf(context)
                                                      .width <=
                                                  480
                                              ? Theme.of(context)
                                                  .textTheme
                                                  .titleLarge
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: appThemeMerunColor,
                                                  )
                                              : Theme.of(context)
                                                  .textTheme
                                                  .titleLarge
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 22,
                                                    color: appThemeMerunColor,
                                                  )),

                                      const SizedBox(
                                        height: 4,
                                      ),
                                      //Membership
                                      Row(
                                        children: [
                                          //Text("\n$loggedInUser.memberStatus"),
                                          Text(
                                              int.parse(loggedInUser
                                                              .memberStatus ??
                                                          '0') >
                                                      0
                                                  ? '${AppLocalizations.of(context).membership} : ${AppLocalizations.of(context).paid}'
                                                  : '${AppLocalizations.of(context).membership} : ${AppLocalizations.of(context).free}',
                                              style: MediaQuery.sizeOf(context)
                                                          .width <=
                                                      480
                                                  ? Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            appThemeMerunColor,
                                                      )
                                                  : Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 22,
                                                        color:
                                                            appThemeMerunColor,
                                                      )),
                                          const SizedBox(
                                            height: 4,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          int.parse(loggedInUser.memberStatus ??
                                                      '0') >
                                                  0
                                              ? const SizedBox.shrink()
                                              : CustomBlinkingButton(
                                                  text: AppLocalizations.of(
                                                          context)
                                                      .upgrade,
                                                  buttonColor:
                                                      appThemeMerunColor,
                                                  textColor: Colors.yellow,
                                                  blinkDuration: const Duration(
                                                      milliseconds: 500),
                                                  onPressed: () async {
                                                    showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return

                                                              //UpgradeYourPackagePopupAlert();
                                                              const UpgradeToPaidMembershipPopup();
                                                        });
                                                  },
                                                ),
                                          // int.parse(loggedInUser.memberStatus ??
                                          //             '0') >
                                          //         0
                                          //     ? const SizedBox.shrink()
                                          //     : SizedBox(
                                          //         height: 35,
                                          //         width: 89,
                                          //         child: PPCTextButton(
                                          //           titleText:
                                          //               AppLocalizations.of(context)
                                          //                   .upgrade,
                                          //           onClick: () {
                                          //             debugPrint('Upgrade tapped');
                                          //             showDialog(
                                          //                 context: context,
                                          //                 builder: (context) {
                                          //                   return const UpgradeToPaidMembershipPopup();
                                          //                 });
                                          //           },
                                          //           titleColor: Colors.white,
                                          //           borderColor: HexColor('226EBB'),
                                          //           bgColor: HexColor('226EBB'),
                                          //           //padding: 8,
                                          //           font: 11,
                                          //         ),
                                          // ),
                                        ],
                                      ),
                                      // Text('${PPSingletonClass.instance.loggedInUser?.packageName}'),
                                      const SizedBox(
                                        height: 4,
                                        // height: MediaQuery.of(context).size.height*0.011,
                                      ),
                                      //Expire/validity
                                      int.parse(loggedInUser.memberStatus ??
                                                  '0') >
                                              0
                                          ? Text(
                                              '${AppLocalizations.of(context).expiryvalidity} : $pkgExpDateTimeString',
                                              style: MediaQuery.sizeOf(context)
                                                          .width <=
                                                      480
                                                  ? Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            appThemeMerunColor,
                                                      )
                                                  : Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 22,
                                                        color:
                                                            appThemeMerunColor,
                                                      ))
                                          : //When free user is there then print N/A
                                          Text(
                                              '${AppLocalizations.of(context).expiryvalidity} : ${AppLocalizations.of(context).na}',
                                              style: MediaQuery.sizeOf(context)
                                                          .width <=
                                                      480
                                                  ? Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            appThemeMerunColor,
                                                      )
                                                  : Theme.of(context)
                                                      .textTheme
                                                      .titleLarge
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 22,
                                                        color:
                                                            appThemeMerunColor,
                                                      )),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10, left: 10),
                            child: Container(
                                // height: MediaQuery.sizeOf(context).width <= 480
                                //     ? 60
                                //     : 100,
                                padding: const EdgeInsets.all(
                                  6.0,
                                ),
                                width: MediaQuery.of(context).size.width,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(
                                      25.0,
                                    ),
                                  ),
                                  color: Colors.white,
                                ),
                                child: Row(
                                  children: [
                                    // Wrap profile completeness text and progress bar in a column
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Profile completeness text
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(left: 10),
                                            child: Text(
                                              AppLocalizations.of(context)
                                                  .profilecompleteness,
                                              style: MediaQuery.sizeOf(context)
                                                          .width <=
                                                      480
                                                  ? Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black,
                                                      )
                                                  : Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontSize: 22,
                                                        color: Colors.black,
                                                      ),
                                            ),
                                          ),

                                          const SizedBox(
                                            height: 4,
                                            // height: MediaQuery.of(context).size.height*0.011,
                                          ),
                                          // Profile completeness progress bar
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            child: LinearPercentIndicator(
                                              lineHeight:
                                                  MediaQuery.sizeOf(context)
                                                              .width <=
                                                          480
                                                      ? 8
                                                      : 14,
                                              animation: true,
                                              trailing: Text(
                                                  '${afterLoginHomeData.profileComplete?.totalprogress}%',
                                                  style: MediaQuery.sizeOf(
                                                                  context)
                                                              .width <=
                                                          480
                                                      ? Theme.of(context)
                                                          .textTheme
                                                          .titleMedium
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color: Colors.black,
                                                          )
                                                      : Theme.of(context)
                                                          .textTheme
                                                          .titleLarge
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontSize: 22,
                                                            color: Colors.black,
                                                          )),
                                              percent: (afterLoginHomeData
                                                          .profileComplete
                                                          ?.totalprogress ??
                                                      0) /
                                                  100,
                                              backgroundColor:
                                                  Colors.yellow.shade200,
                                              progressColor: appThemeMerunColor,
                                              barRadius:
                                                  const Radius.circular(25.0),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Update profile button
                                    PPleadingIconTextButton(
                                      titleText: AppLocalizations.of(context)
                                          .updateprofile,
                                      onClick: () {
                                        debugPrint(
                                            "******************${loggedInUser.memberStatus}");
                                        debugPrint('Tapped update profile');
                                        Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (BuildContext context) =>
                                                const EditProfileScreen(
                                              firstIndex: 0,
                                            ),
                                          ),
                                        );
                                      },
                                      titleColor: appThemeYellowBgColor,
                                      borderColor: appThemeMerunColor,
                                      bgColor: appThemeMerunColor,
                                      isRounded: true,
                                      fontSize:
                                          MediaQuery.sizeOf(context).width <=
                                                  480
                                              ? 11
                                              : 22,
                                      buttonIcon: const Icon(
                                        Icons.account_circle,
                                        color: Colors.white,
                                        size: 18.0,
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: MediaQuery.sizeOf(context).width <= 480
                                  ? 25
                                  : 130,
                            ),
                            child: SizedBox(
                              // height: 64.0,
                              height: PPSingletonClass
                                          .instance.userLanguageCode ==
                                      "en"
                                  ? MediaQuery.of(context).size.height * 0.065
                                  : MediaQuery.of(context).size.height * 0.08,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: [
                                  PPleadingIconTextButton(
                                    titleText: AppLocalizations.of(context)
                                        .addoreditphotos,
                                    onClick: () {
                                      debugPrint('Add or Edit Photos tapped');
                                      Navigator.of(context)
                                          .push(
                                        MaterialPageRoute<void>(
                                          builder: (BuildContext context) =>
                                              const EditProfileScreen(
                                            firstIndex: 2,
                                          ),
                                        ),
                                      )
                                          .then((_) {
                                        // Refresh the state of the current widget/class
                                        setState(() {
                                          //  AfterLoginHomePage(userData: ,)
                                          debugPrint(
                                              'Refreshed after returning from EditProfileScreen');
                                        });
                                      });
                                    },
                                    titleColor: Colors.white,
                                    borderColor: HexColor('33CEB9'),
                                    bgColor: HexColor('33CEB9'),
                                    isRounded: true,
                                    fontSize:
                                        MediaQuery.sizeOf(context).width <= 480
                                            ? 11
                                            : 22,
                                    buttonIcon: const Icon(
                                      Icons.image,
                                      color: Colors.white,
                                    ),
                                  ),
                                  //Verify Your Profile
                                  PPleadingIconTextButton(
                                    titleText: AppLocalizations.of(context)
                                        .verifyyourprofile,
                                    onClick: () {
                                      debugPrint(
                                          'verify profile button tapped');
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (BuildContext context) =>
                                              const EditProfileScreen(
                                            firstIndex: 3,
                                          ),
                                        ),
                                      );
                                    },
                                    titleColor: Colors.white,
                                    borderColor: HexColor('33CEB9'),
                                    isRounded: true,
                                    fontSize:
                                        MediaQuery.sizeOf(context).width <= 480
                                            ? 11
                                            : 22,
                                    bgColor: Colors.red,
                                    buttonIcon: const Icon(
                                      Icons.verified,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    //quick actions
                    Row(
                      children: [
                        MediaQuery.sizeOf(context).width <= 480
                            ? const SizedBox(
                                width: 40,
                              )
                            : const SizedBox(
                                width: 130,
                              ),
                        Text(AppLocalizations.of(context).quickactions,
                            style: MediaQuery.sizeOf(context).width <= 480
                                ? Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: appThemeMerunColor,
                                    )
                                : Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      color: appThemeMerunColor,
                                    )),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // daily matches
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        DailyWeeklyMatchesScreen(
                                      isDailyMatches: true,
                                      registrationId:
                                          widget.userData.registerId!,
                                      profileId: widget.userData.profileId!,
                                    ),
                                  ),
                                );
                              },
                              child: matchesCountWidget(
                                context,
                                AppLocalizations.of(context).dailymatches,
                                provider.dailyMatchesCount ?? "0",
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 24.0,
                          ),
                          //Weekly Matches
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        DailyWeeklyMatchesScreen(
                                      isDailyMatches: false,
                                      registrationId:
                                          widget.userData.registerId!,
                                      profileId: widget.userData.profileId!,
                                    ),
                                  ),
                                );
                              },
                              child: matchesCountWidget(
                                context,
                                AppLocalizations.of(context).weeklymatches,
                                provider.weeklyMatchesCount ?? "0",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),

                    //Suitable matches
                    underLineText(
                      context,
                      AppLocalizations.of(context).suitablematches,
                    ),
                    suitableMatchesList == null
                        ? _buildMatchCardShimmer()
                        : Row(
                            //  mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: MediaQuery.sizeOf(context).width <= 480
                                    ? MediaQuery.sizeOf(context).width / 1
                                    : 480,
                                width: 300,
                                child: suitableMatchesList.isNotEmpty
                                    ? CardSwiper(
                                        allowedSwipeDirection:
                                            const AllowedSwipeDirection.only(
                                                left: true, right: true),
                                        cardsCount: suitableMatchesList.length,
                                        numberOfCardsDisplayed: suitableMatchesList
                                                    .length <
                                                3
                                            ? suitableMatchesList.length
                                            : 3, // Controls how many cards overlap
                                        isLoop:
                                            true, // Set to true for infinite swiping
                                        cardBuilder: (context,
                                            index,
                                            percentThresholdX,
                                            percentThresholdY) {
                                          Memulike pprofile =
                                              suitableMatchesList[index];

                                          return Container(
                                            margin: const EdgeInsets.all(
                                                8.0), // Adds space around each card
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(
                                                      0xFFD4AF37), // Gold color (hexadecimal)
                                                  Color.fromARGB(
                                                      255, 255, 11, 7),
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                              color:
                                                  appThemeYellowBgColor, // White background for the card
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      16.0), // Rounded corners

                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(
                                                      0.15), // Light shadow effect
                                                  blurRadius:
                                                      10, // Blurring effect
                                                  offset: const Offset(
                                                      0, 4), // Shadow position
                                                ),
                                              ],
                                            ),
                                            child: MatchProfileCardWidgett(
                                              imageUrl:
                                                  pprofile.mediumpath ?? '',
                                              regId: pprofile.registerId ?? '',
                                              profileId:
                                                  pprofile.profileId ?? '',
                                              job: pprofile.occupation ?? '',
                                              age: pprofile.age ?? '',
                                              location: pprofile.ccity ?? '',
                                              isLiked: pprofile.fev ?? 0,
                                              isVerified:
                                                  pprofile.idvVerified == 'Y',
                                              gender: pprofile.gender ?? '',
                                              actionMethod: (p0, p1) =>
                                                  debugPrint('no action for'),
                                              status: pprofile.status,
                                            ),
                                          );
                                        },
                                        onSwipe: (previousIndex, currentIndex,
                                            direction) {
                                          // Assuming direction is an integer that can be used to check left or right swipe
                                          if (direction == 1 ||
                                              direction == 2) {
                                            // Replace with actual values if needed
                                            return Future.value(
                                                false); // Prevent vertical swipes (up/down)
                                          }
                                          return Future.value(
                                              true); // Allow horizontal swipes (left/right)
                                        },
                                      )
                                    : Center(
                                        child: Text(
                                          AppLocalizations.of(context)
                                              .nomatchesfound, // Message when the list is empty
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    appThemeMerunColor, // Custom color
                                                // color: Colors.red // You can use a different color if needed
                                              ),
                                        ),
                                      ),
                              ),
                              // IconButton(
                              //     onPressed: () {
                              //       Navigator.of(context).push(
                              //         MaterialPageRoute<void>(
                              //           builder: (BuildContext context) => Scaffold(
                              //             appBar: const PellipandiriAppBar(),
                              //             body: MyMatchesScreen(
                              //               isBool: true,
                              //             ),
                              //             // bottomNavigationBar: AfterLoginPelliPandiriScaffold(
                              //             //   body: const MyMatchesScreen(),
                              //             //   selectedIndex: 0,
                              //             //   onTap: (index) {
                              //             //     // Handle navigation based on index
                              //             //     switch (index) {
                              //             //       case 0:
                              //             //         Navigator.pushReplacement(
                              //             //           context,
                              //             //           MaterialPageRoute(
                              //             //             builder: (context) => AfterLoginHomePage(
                              //             //               userData: widget.userData,
                              //             //             ),
                              //             //           ),
                              //             //         );
                              //             //         break;
                              //             //       case 1:
                              //             //         // Already on matches screen
                              //             //         break;
                              //             //       case 2:
                              //             //         Navigator.pushReplacement(
                              //             //           context,
                              //             //           MaterialPageRoute(
                              //             //             builder: (context) => const AFPackagesScreen(),
                              //             //           ),
                              //             //         );
                              //             //         break;
                              //             //       case 3:
                              //             //         Navigator.pushReplacement(
                              //             //           context,
                              //             //           MaterialPageRoute(
                              //             //             builder: (context) => const EventsScreen(),
                              //             //           ),
                              //             //         );
                              //             //         break;
                              //             //       case 4:
                              //             //         Navigator.pushReplacement(
                              //             //           context,
                              //             //           MaterialPageRoute(
                              //             //             builder: (context) => const SearchProfileScreen(),
                              //             //           ),
                              //             //         );
                              //             //         break;
                              //             //     }
                              //             //   },
                              //             // ),
                              //           ),
                              //         ),
                              //       );
                              //     },
                              //     icon: const Icon(
                              //       Icons.arrow_forward_ios,
                              //       color: Colors.black,
                              //     )),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (BuildContext context) =>
                                          Scaffold(
                                        appBar: const PellipandiriAppBar(),
                                        body: MyMatchesScreen(
                                          isBool: true,
                                          index: 0,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.black,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      AppLocalizations.of(context).viewmore,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                    const SizedBox(
                      height: 40,
                    ),
                    underLineText(
                      context,
                      AppLocalizations.of(context).premiummatches,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    premiumMatchesList == null
                        ? _buildMatchCardShimmer()
                        : (premiumMatchesList.isNotEmpty)
                            ? SizedBox(
                                height: MediaQuery.sizeOf(context).width <= 480
                                    ? MediaQuery.sizeOf(context).width / 1
                                    : 480,
                                width: 300, // Adjust the width as needed
                                child: premiumMatchesList.isNotEmpty
                                    ? CardSwiper(
                                        allowedSwipeDirection:
                                            const AllowedSwipeDirection.only(
                                                left: true, right: true),
                                        cardsCount: premiumMatchesList.length,
                                        numberOfCardsDisplayed: premiumMatchesList
                                                    .length <
                                                3
                                            ? premiumMatchesList.length
                                            : 3, // Controls how many cards overlap
                                        isLoop: true, // Infinite swiping
                                        cardBuilder: (context,
                                            index,
                                            percentThresholdX,
                                            percentThresholdY) {
                                          Memulike pprofile =
                                              premiumMatchesList[index];

                                          return Container(
                                            margin: const EdgeInsets.all(
                                                8.0), // Adds space around each card
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(
                                                      0xFFD4AF37), // Gold color (hexadecimal)
                                                  Color.fromARGB(255, 255, 11,
                                                      7), // A complementary color (amber or a warm yellow-orange)
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                              color:
                                                  appThemeYellowBgColor, // White background for the card
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      16.0), // Rounded corners
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(
                                                      0.15), // Light shadow effect
                                                  blurRadius:
                                                      10, // Blurring effect
                                                  offset: const Offset(
                                                      0, 4), // Shadow position
                                                ),
                                              ],
                                            ),
                                            child: MatchProfileCardWidgett(
                                              imageUrl:
                                                  pprofile.mediumpath ?? '',
                                              regId: pprofile.registerId ?? '',
                                              profileId:
                                                  pprofile.profileId ?? '',
                                              job: pprofile.occupation ?? '',
                                              age: pprofile.age ?? '',
                                              location: pprofile.ccity ?? '',
                                              isLiked: pprofile.fev ?? 0,
                                              isPremium: true,
                                              isVerified:
                                                  pprofile.idvVerified == 'Y',
                                              gender: pprofile.gender ?? '',
                                              actionMethod: (p0, p1) =>
                                                  debugPrint('no action for'),
                                              status: pprofile.status,
                                            ),
                                          );
                                        },
                                        onSwipe: (previousIndex, currentIndex,
                                            direction) {
                                          // Assuming direction is an integer that can be used to check left or right swipe
                                          if (direction == 1 ||
                                              direction == 2) {
                                            // Replace with actual values if needed
                                            return Future.value(
                                                false); // Prevent vertical swipes (up/down)
                                          }
                                          return Future.value(
                                              true); // Allow horizontal swipes (left/right)
                                        },
                                      )
                                    : Center(
                                        child: Text(
                                          AppLocalizations.of(context)
                                              .nomatchesfound,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color:
                                                    appThemeMerunColor, // Customize the color if needed
                                              ),
                                        ),
                                      ),
                              )
                            : Text(
                                AppLocalizations.of(context).nomatchesfound,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: appThemeMerunColor,
                                      //color: Colors.black
                                    ),
                              ),

                    const SizedBox(
                      height: 30,
                      // height: MediaQuery.of(context).size.height*0.011,
                    ),
                    underLineText(
                      context,
                      AppLocalizations.of(context).membersyoumaylike,
                    ),
                    const SizedBox(
                      height: 10,
                      //height: MediaQuery.of(context).size.height*0.01,
                    ),
                    memulikeMatchesList == null
                        ? _buildMatchCardShimmer()
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              (memulikeMatchesList.isNotEmpty)
                                  ? SizedBox(
                                      height: MediaQuery.sizeOf(context)
                                                  .width <=
                                              480
                                          ? MediaQuery.sizeOf(context).width / 1
                                          : 480,
                                      width: 300,
                                      child: memulikeMatchesList.isNotEmpty
                                          ? CardSwiper(
                                              allowedSwipeDirection:
                                                  const AllowedSwipeDirection
                                                      .only(
                                                      left: true, right: true),
                                              cardsCount:
                                                  memulikeMatchesList.length,
                                              numberOfCardsDisplayed:
                                                  memulikeMatchesList.length < 3
                                                      ? memulikeMatchesList
                                                          .length
                                                      : 3, // Controls how many cards overlap
                                              isLoop:
                                                  true, // Set to true for infinite swiping
                                              cardBuilder: (context,
                                                  index,
                                                  percentThresholdX,
                                                  percentThresholdY) {
                                                Memulike pprofile =
                                                    memulikeMatchesList[index];

                                                return Container(
                                                  margin: const EdgeInsets.all(
                                                      8.0), // Adds space around each card
                                                  decoration: BoxDecoration(
                                                    gradient:
                                                        const LinearGradient(
                                                      colors: [
                                                        Color(
                                                            0xFFD4AF37), // Gold color (hexadecimal)
                                                        Color.fromARGB(
                                                            255,
                                                            255,
                                                            11,
                                                            7), // A complementary color (amber or a warm yellow-orange)
                                                      ],
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                    ),
                                                    color:
                                                        appThemeYellowBgColor, // White background for the card
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0), // Rounded corners
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black
                                                            .withOpacity(
                                                                0.15), // Light shadow effect
                                                        blurRadius:
                                                            10, // Blurring effect
                                                        offset: const Offset(0,
                                                            4), // Shadow position
                                                      ),
                                                    ],
                                                  ),

                                                  child:
                                                      MatchProfileCardWidgett(
                                                    imageUrl:
                                                        pprofile.mediumpath ??
                                                            '',
                                                    regId:
                                                        pprofile.registerId ??
                                                            '',
                                                    profileId:
                                                        pprofile.profileId ??
                                                            '',
                                                    job: pprofile.occupation ??
                                                        '',
                                                    age: pprofile.age ?? '',
                                                    location:
                                                        pprofile.ccity ?? '',
                                                    isLiked: pprofile.fev ?? 0,
                                                    isPremium: false,
                                                    isVerified:
                                                        pprofile.idvVerified ==
                                                            'Y',
                                                    gender:
                                                        pprofile.gender ?? '',
                                                    actionMethod: (p0, p1) =>
                                                        debugPrint(
                                                            'no action for'),
                                                    status: pprofile.status,
                                                  ),
                                                );
                                              },
                                              onSwipe: (previousIndex,
                                                  currentIndex, direction) {
                                                // Assuming direction is an int where you block vertical swipes
                                                // Adjust these values based on your swipe library's direction mapping
                                                if (direction == 1 ||
                                                    direction == 2) {
                                                  // 1: up, 2: down (adjust if needed)
                                                  return Future.value(
                                                      false); // Prevent vertical swipes
                                                }
                                                return Future.value(
                                                    true); // Allow horizontal swipes
                                              },
                                            )
                                          : const Center(
                                              child: Text(
                                                "No Matches Found",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                    )
                                  : Text(
                                      AppLocalizations.of(context)
                                          .nomatchesfound,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: appThemeMerunColor,
                                            //color: Colors.black
                                          ),
                                    ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (BuildContext context) =>
                                          Scaffold(
                                        appBar: const PellipandiriAppBar(),
                                        body: MyMatchesScreen(
                                          isBool: true,
                                          index: 1,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.black,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "View More",
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(
                      height: 40,
                      // height: MediaQuery.of(context).size.height*0.011,
                    ),
                    underLineText(
                      context,
                      AppLocalizations.of(context).recentlyjoinedprofiles,
                    ),
                    suitableMatchesList == null
                        ? _buildMatchCardShimmer()
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              recentMatchesList == null
                                  ? _buildMatchCardShimmer()
                                  : (recentMatchesList.isNotEmpty)
                                      ? SizedBox(
                                          height: MediaQuery.sizeOf(context)
                                                      .width <=
                                                  480
                                              ? MediaQuery.sizeOf(context)
                                                      .width /
                                                  1
                                              : 480,
                                          width: 300,

                                          // height: MediaQuery.of(context).size.height * 0.50,
                                          child: CardSwiper(
                                            allowedSwipeDirection:
                                                const AllowedSwipeDirection
                                                    .only(
                                                    left: true, right: true),
                                            cardsCount:
                                                recentMatchesList.length,
                                            numberOfCardsDisplayed:
                                                recentMatchesList.length < 3
                                                    ? recentMatchesList.length
                                                    : 3, // Controls how many cards overlap
                                            isLoop: true, // Infinite swiping
                                            cardBuilder: (context,
                                                index,
                                                percentThresholdX,
                                                percentThresholdY) {
                                              Memulike pprofile =
                                                  recentMatchesList[index];
                                              return Container(
                                                margin: const EdgeInsets.all(
                                                    8.0), // Adds space around each card
                                                decoration: BoxDecoration(
                                                  gradient:
                                                      const LinearGradient(
                                                    colors: [
                                                      Color(
                                                          0xFFD4AF37), // Gold color (hexadecimal)
                                                      Color.fromARGB(
                                                          255,
                                                          255,
                                                          11,
                                                          7), // A complementary color (amber or a warm yellow-orange)
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  ),
                                                  color: appThemeYellowBgColor,
                                                  // White background for the card

                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.0), // Rounded corners
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(
                                                              0.15), // Light shadow effect
                                                      blurRadius:
                                                          10, // Blurring effect
                                                      offset: const Offset(0,
                                                          4), // Shadow position
                                                    ),
                                                  ],
                                                ),
                                                child: MatchProfileCardWidgett(
                                                  imageUrl:
                                                      pprofile.mediumpath ?? '',
                                                  regId:
                                                      pprofile.registerId ?? '',
                                                  profileId:
                                                      pprofile.profileId ?? '',
                                                  job:
                                                      pprofile.occupation ?? '',
                                                  age: pprofile.age ?? '',
                                                  location:
                                                      pprofile.ccity ?? '',
                                                  isLiked: pprofile.fev ?? 0,
                                                  isVerified:
                                                      pprofile.idvVerified ==
                                                          'Y',
                                                  gender: pprofile.gender ?? '',
                                                  actionMethod: (p0, p1) =>
                                                      debugPrint(
                                                          'no action for'),
                                                  status: pprofile.status,
                                                ),
                                              );
                                            },
                                            onSwipe: (previousIndex,
                                                currentIndex, direction) {
                                              // Assuming direction is an int where you block vertical swipes
                                              // Adjust these values based on your swipe library's direction mapping
                                              if (direction == 1 ||
                                                  direction == 2) {
                                                // 1: up, 2: down (adjust if needed)
                                                return Future.value(
                                                    false); // Prevent vertical swipes
                                              }
                                              return Future.value(
                                                  true); // Allow horizontal swipes
                                            },
                                          ),
                                        )
                                      : Text(
                                          AppLocalizations.of(context)
                                              .nomatchesfound,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: appThemeMerunColor,
                                                //color: Colors.black
                                              ),
                                        ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (BuildContext context) =>
                                          Scaffold(
                                        appBar: const PellipandiriAppBar(),
                                        body: MyMatchesScreen(
                                          isBool: true,
                                          index: 2,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Colors.black,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "View More",
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(
                      height: 40,
                    ),
                  ],
                ),
              ),
      );
    });
  }

//This is for when user is not added any images in that case we will show thise pop up

  Padding imgePopUpAlert(
    BuildContext context,
  ) {
    debugPrint("1111111111111111111111111111111111$pkgExpDateTimeString");
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: AlertDialog(
        contentPadding: const EdgeInsets.all(0.0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(16.0),
          ),
        ),
        content: SizedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 48.0,
                color: HexColor('FEA506'),
                child: Center(
                  child: Text(
                    // 'Upgrade to Paid Membership',
                    // PPSingletonClass.instance.afterLoginHomeData.
                    AppLocalizations.of(context).renewalalert,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Container(
                  color: HexColor('D9D9D9'),
                  padding: const EdgeInsets.all(6.0),
                  margin: const EdgeInsets.all(8.0),
                  child: Text(
                    AppLocalizations.of(context)
                        .yourpackageisabouttoexpirerenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities,
                  )),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText: AppLocalizations.of(context).upgrade,
                  onClick: () {
                    debugPrint('Lets upgrade paid');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const PackagesScreen(),
                      ),
                    );
                  },
                  titleColor: Colors.white,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                ),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: TextButton(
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
              ),
            ],
          ),
        ),
      ),
    );
  }
// This methode is for only show the upgrade pop up alert

  Padding popUpAlert(
    BuildContext context,
  ) {
    debugPrint("1111111111111111111111111111111111$pkgExpDateTimeString");
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: AlertDialog(
        contentPadding: const EdgeInsets.all(0.0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(16.0),
          ),
        ),
        content: SizedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 48.0,
                color: HexColor('FEA506'),
                child: Center(
                  child: Text(
                    // 'Upgrade to Paid Membership',
                    // PPSingletonClass.instance.afterLoginHomeData.
                    AppLocalizations.of(context).renewalalert,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Container(
                  color: HexColor('D9D9D9'),
                  padding: const EdgeInsets.all(6.0),
                  margin: const EdgeInsets.all(8.0),
                  child: Text(
                    AppLocalizations.of(context)
                        .yourpackageisabouttoexpirerenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities,
                  )),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText: AppLocalizations.of(context).upgrade,
                  onClick: () {
                    debugPrint('Lets upgrade paid');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const PackagesScreen(),
                      ),
                    );
                  },
                  titleColor: Colors.white,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                ),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: TextButton(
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
              ),
            ],
          ),
        ),
      ),
    );
  }

//Method for showing circular progress
  Center circularprogressview() {
    return const Center(
        child: Column(
      children: [
        CircularProgressIndicator(
          color: Colors.lightBlue,
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          'Loading...',
          style: TextStyle(fontSize: 20, color: Colors.lightBlue),
        )
      ],
    ));
  }
}

class CustomBlinkingButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final Color buttonColor;
  final Color textColor;
  final Duration blinkDuration;

  const CustomBlinkingButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.buttonColor = Colors.blue,
    this.textColor = Colors.white,
    this.blinkDuration = const Duration(seconds: 1),
  });

  @override
  CustomBlinkingButtonState createState() => CustomBlinkingButtonState();
}

class CustomBlinkingButtonState extends State<CustomBlinkingButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.blinkDuration,
    )..repeat(reverse: true);

    _opacityAnimation =
        Tween<double>(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: SizedBox(
        height: 29,
        // width: 80,
        child: ElevatedButton(
          onPressed: widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.buttonColor,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          ),
          child: Text(
            widget.text,
            style: TextStyle(color: widget.textColor, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
