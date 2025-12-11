import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getmatchesresponsemodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/matchprofilecardwidget.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
//AppLocalizations.of(context).yes,

class MyMatchesScreen extends StatefulWidget {
  bool? isBool;
  int? index;
  MyMatchesScreen({super.key, this.isBool = false, this.index});

  @override
  State<MyMatchesScreen> createState() => _MyMatchesScreenState();
}

class _MyMatchesScreenState extends State<MyMatchesScreen> {
  int selectedPackageIndex = 0;
  final ScrollController _scrollController = ScrollController();
  bool isLoading = false;

// final double itemHeight = 10;
  final Map<String, bool> checkboxStates = {};
  List<MatchUserModel> matchedProfiles = [];
  String erroerString = '';
  // "partnerdata": 1,
  // "partnerstar": '',
  String partnerstar = '';
  // "partnerrasi": "",
  String partnerrasi = '';
  // "partnergothram": "",
  String partnergothram = '';
  // "verifiedbadgefilt": "",
  String verifiedbadgefilt = '';
  // "premiumfilt": "",
  String premiumfilt = '';
  // "minagefilt": "",
  String minagefilt = '';
  // "maxagefilt": "",
  String maxagefilt = '';
  // "minheightfilt": "",
  String minheightfilt = '';
  // "maxheightfilt": "",
  String maxheightfilt = '';
  // "matchingfilt": "",
  String matchingfilt = '';
  // "locationfilt": "",
  String locationfilt = '';
  // "jobfilt": "",
  String jobfilt = '';
  // "curnamefilt": "",
  String curnamefilt = '';
  // "curvaluefilt": "",
  String curvaluefilt = '';
  // "habbitsfilt": "",
  String habbitsfilt = '';
  Set<String> selectedProfileIds = {};
  List<String> filtersList = [
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Suitable  Matches'
        : 'తగిన మ్యాచ్‌లు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Members you may like'
        : 'సభ్యులు మీరు - ఇష్టపడవచ్చు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Recently Joined'
        : 'ఇటీవల - చేరిన ప్రొఫైల్‌లు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Profile Visitors'
        : 'ప్రొఫైల్ సందర్శకులు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Phone number Visitors'
        : 'మొబైల్ నంబర్ సందర్శకులు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Unlocked Phone numbers'
        : 'మొబైల్ నంబర్ అన్‌లాక్',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'My Favourite List'
        : 'నా ఇష్టమైన జాబితా',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'My Ignore List'
        : 'నా విస్మరణ జాబితా',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'My Block List'
        : 'నా బ్లాక్ లిస్ట్',
  ];

  void updateFilters({
    required String lverifiedbadgefilt,
    required String lpremiumfilt,
    required String lminagefilt,
    required String lmaxagefilt,
    required String lminheightfilt,
    required String lmaxheightfilt,
    required String lmatchingfilt,
    required String llocationfilt,
    required String ljobfilt,
    required String lcurrencyidfilt,
    required String lannualinconeidfilt,
    required String lhabbitsfilt,
  }) {
    verifiedbadgefilt = lverifiedbadgefilt;
    premiumfilt = lpremiumfilt;
    minagefilt = lminagefilt;
    maxagefilt = lmaxagefilt;
    minheightfilt = lminheightfilt;
    maxheightfilt = lmaxheightfilt;
    matchingfilt = lmatchingfilt;
    locationfilt = llocationfilt;
    jobfilt = ljobfilt;
    curnamefilt = lcurrencyidfilt;
    curvaluefilt = lannualinconeidfilt;
    habbitsfilt = lhabbitsfilt;
    debugPrint(
      'partnerstar $partnerstar partnerrasi $partnerrasi partnergothram $partnergothram verifiedbadgefilt $verifiedbadgefilt premiumfilt $premiumfilt minagefilt $minagefilt maxagefilt $maxagefilt ',
    );
    debugPrint(
      'minheightfilt $minheightfilt maxheightfilt $maxheightfilt matchingfilt $matchingfilt locationfilt $locationfilt jobfilt $jobfilt curnamefilt $curnamefilt curvaluefilt $curvaluefilt habbitsfilt $habbitsfilt',
    );
    getselectedTypeMatches(selectedPackageIndex);
  }

  void getselectedTypeMatches(int index) {
    setState(() {
      matchedProfiles = [];
      selectedPackageIndex = index;
    });
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++$index");
    switch (index) {
      case 0:
        getDataMatchesFromAPI(ApiConstants.getsuitablematches);
        break;
      case 1:
        getDataMatchesFromAPI(ApiConstants.getlikemacthes);
        break;
      case 2:
        getDataMatchesFromAPI(ApiConstants.getrecentjoinedmacthes);
        break;
      case 3:
        getDataMatchesFromAPI(ApiConstants.getrecentvisitorslistmacthes);
        break;
      case 4:
        getDataMatchesFromAPI(ApiConstants.getphonenumbermatches);
        break;
      case 5:
        getDataMatchesFromAPI(ApiConstants.getunlockedphonenumbermatches);
        break;
      case 6:
        getDataMatchesFromAPI(ApiConstants.getmyfavignoreblockmatches);
        break;
      case 7:
        getDataMatchesFromAPI(ApiConstants.getmyfavignoreblockmatches);
        break;
      case 8:
        getDataMatchesFromAPI(ApiConstants.getmyfavignoreblockmatches);
        break;
      default:
      // getDataMatchesFromAPI(ApiConstants.getsuitablematches);
    }
  }

  final ApiService apiService = ApiService();
  Future<void> getDataMatchesFromAPI(
    String endPointurl,
  ) async {
    setState(() {
      erroerString = '';
      isLoading = true;
    });
    final params = {
      "partnerdata": (minagefilt.isNotEmpty) &&
              (maxagefilt.isNotEmpty) &&
              (PPSingletonClass.instance.afterLoginHomeData?.partnerDetails
                      ?.partnerCasteid !=
                  null
              // (PPSingletonClass.instance.afterLoginHomeData?.partnerDetails
              //     ?.partnerCasteid.isNotEmpty)
              )
          ? 1
          : 0,
      "partnerstar": partnerstar,
      "PROFILE_STATUS": (selectedPackageIndex == 6)
          ? 'favourite'
          : (selectedPackageIndex == 7)
              ? 'ignore'
              : (selectedPackageIndex == 8)
                  ? 'block'
                  : '',
      "partnerrasi": partnerrasi.isNotEmpty ? partnerrasi : null,
      "partnergothram": partnergothram.isNotEmpty ? partnergothram : null,
      "verifiedbadgefilt":
          verifiedbadgefilt.isNotEmpty ? verifiedbadgefilt : null,
      "premiumfilt": premiumfilt.isNotEmpty ? premiumfilt : null,
      "minagefilt": minagefilt.isNotEmpty ? minagefilt : null,
      "maxagefilt": maxagefilt.isNotEmpty ? maxagefilt : null,
      "minheightfilt": minheightfilt.isNotEmpty ? minagefilt : null,
      "maxheightfilt": maxheightfilt.isNotEmpty ? maxheightfilt : null,
      "matchingfilt": matchingfilt.isNotEmpty ? matchingfilt : null,
      "locationfilt": locationfilt.isNotEmpty ? locationfilt : null,
      "jobfilt": jobfilt.isNotEmpty ? jobfilt : null,
      "curnamefilt": curnamefilt.isNotEmpty ? curnamefilt : null,
      "curvaluefilt": curvaluefilt.isNotEmpty ? curvaluefilt : null,
      "habbitsfilt": habbitsfilt.isNotEmpty ? habbitsfilt : null,
      // "partnerrasi":null,
      // "partnergothram": null,
      // "verifiedbadgefilt": null,
      // "premiumfilt": null,
      // "minagefilt": minagefilt,
      // "maxagefilt": maxagefilt,
      // "minheightfilt": null,
      // "maxheightfilt": null,
      // "matchingfilt": null,
      // "locationfilt": null,
      // "jobfilt": null,
      // "curnamefilt": null,
      // "curvaluefilt": null,
      // "habbitsfilt": null,
      'partnerdeno': PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.denomination,
      "partnerminage":
          PPSingletonClass.instance.afterLoginHomeData?.partnerDetails?.minage,
      "partnermaxage":
          PPSingletonClass.instance.afterLoginHomeData?.partnerDetails?.maxage,
      "partnerminheight": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerMaxh,
      "partnermaxheight": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerMaxweight,
      "partnerrelid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerReliogionid,
      "partnercastid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerCasteid,
      "partneroccupationid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerOccupationid,
      "partnercomplexion": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.complextion,
      "partnereducationid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerEducation,
      "partnerhobbies": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerInterests,
      "diet": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerDiet,
      "partnerstateid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerStateId,
      "partnercityid": PPSingletonClass
          .instance.afterLoginHomeData?.partnerDetails?.partnerResidingCity,
      "profileid": PPSingletonClass.instance.loggedInUser?.profileId,
      "REGID": PPSingletonClass.instance.loggedInUser?.registerId,
      "MEMBER_ID": PPSingletonClass.instance.loggedInUser?.registerId,
      "memberid": PPSingletonClass.instance.loggedInUser?.registerId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 'M' : 'F',
      "DEFINECASTE": PPSingletonClass.instance.loggedInUser?.casteId,
      "DEFINEMAXAGE":
          PPSingletonClass.instance.afterLoginHomeData?.partnerDetails?.maxage,
      "DEFINEMINAGE":
          PPSingletonClass.instance.afterLoginHomeData?.partnerDetails?.minage,
      // "IGNOREARR": PPSingletonClass.instance.loggedInUser?.ignoreList,
      // "BLOCKARR": PPSingletonClass.instance.loggedInUser?.blockList,
      "REQMARITAL": PPSingletonClass()
          .afterLoginHomeData
          ?.partnerDetails
          ?.partnerMaritalstatus,
      "START": 0,
      "END": 500,
      "CNT": "*",
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel",
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        endPointurl,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetMatchesResponseModel successResponse =
          GetMatchesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        matchedProfiles = [];
        matchedProfiles = successResponse.data ?? [];
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      } else {
        setState(() {
          isLoading = false;
          erroerString = "No Data Found";
        });
      }
    } on AppException catch (error) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString()),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _handleCheckboxChanged(String profileId, bool isChecked) {
    setState(() {
      if (isChecked) {
        selectedProfileIds.add(profileId);
      } else {
        selectedProfileIds.remove(profileId);
      }
    });
  }

  void _compareSelectedProfiles() {
    // Retrieve the selected profiles based on IDs
    final selectedProfiles = matchedProfiles
        .where((profile) => selectedProfileIds.contains(profile.profileId))
        .toList();
    print("fdkljhfdlkjhfkhjh    ${selectedProfiles.length}");
    if (selectedProfiles.length < 2) {
      // Show a message if less than 2 profiles are selected
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: appThemeMerunColor,
          content: const Text(
            'Please select at least 2 profiles to compare.',
            // style: TextStyle(color: appThemeYellowBgColor),
          ),
        ),
      );
      return;
    }

    // Navigate to the comparison page or show a side-by-side view
    else if (selectedProfiles.length <= 2) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CompareProfilesPage(
            profiles: selectedProfiles,
          ),
        ),
      );
      // showDialog(
      //     context: context,
      //     builder: (context) {
      //       return CompareProfilesPage(
      //         profiles: selectedProfiles,
      //       );
      //     });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select only 2 profiles at a time .'),
        ),
      );
    }
  }

  void showFiltersBottomModel() {
    debugPrint('showFiltersBottomModel in My Matches');
    showModalBottomSheet(
        showDragHandle: true,
        context: context,
        enableDrag: true,
        isScrollControlled: true,
        builder: (BuildContext buildContext) {
          return SizedBox(
            height: 600,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: MatchesFilterWidget(
                selectedGender:
                    (PPSingletonClass.instance.loggedInUser?.gender == 'F')
                        ? 'F'
                        : 'M',
                onFilterApply: ({
                  required lcurrencyidfilt,
                  required lannualIncomeIdfilt,
                  required lhabbitsfilt,
                  required ljobfilt,
                  required llocationfilt,
                  required lmatchingfilt,
                  required lmaxagefilt,
                  required lmaxheightfilt,
                  required lminagefilt,
                  required lminheightfilt,
                  required lpremiumfilt,
                  required lverifiedbadgefilt,
                }) {
                  debugPrint('filter apply');
                  updateFilters(
                    lverifiedbadgefilt: lverifiedbadgefilt,
                    lpremiumfilt: lpremiumfilt,
                    lminagefilt: lminagefilt,
                    lmaxagefilt: lmaxagefilt,
                    lminheightfilt: lminheightfilt,
                    lmaxheightfilt: lmaxheightfilt,
                    lmatchingfilt: lmatchingfilt,
                    llocationfilt: llocationfilt,
                    ljobfilt: ljobfilt,
                    lcurrencyidfilt: lcurrencyidfilt,
                    lannualinconeidfilt: lannualIncomeIdfilt,
                    lhabbitsfilt: lhabbitsfilt,
                  );
                },
              ),
            ),
          );
        });
  }

  Future<void> unblockUserProfile(
    String profileStatus,
    String regId,
  ) async {
    debugPrint('unblockUserProfile');
    var params = {
      "USERID": regId,
      "MEMBER_ID": PPSingletonClass.instance.loggedInUser?.registerId,
      "PROFILE_STATUS": profileStatus,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.userunblock,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      SaveRecordResponse2 successResponse = SaveRecordResponse2.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getselectedTypeMatches(selectedPackageIndex);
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

  @override
  void initState() {
    super.initState();
    debugPrint('My Matches');
    print(
        "______________________________________________________________${widget.index}");
    getselectedTypeMatches(widget.index ?? 0);
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   getDataMatchesFromAPI(ApiConstants.getsuitablematches);
    // });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    print(
        'SelectPackageIndex-------------------->>>>>>>>.$selectedPackageIndex');
    return Column(
      children: [
        const SizedBox(
          height: kDefaultPadding,
        ),
        SizedBox(
          height: 56.0,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return PPCTextButton(
                titleText: filtersList[index],
                onClick: () => getselectedTypeMatches(index),
                titleColor: (selectedPackageIndex == index)
                    ? appThemeYellowBgColor
                    : appThemeMerunColor,
                borderColor: (selectedPackageIndex == index)
                    ? appThemeMerunColor
                    : appThemeYellowBgColor,
                bgColor: (selectedPackageIndex == index)
                    ? appThemeMerunColor
                    : appThemeYellowBgColor,
              );
            },
            itemCount: filtersList.length,
          ),
        ),
        const SizedBox(
          height: kDefaultPadding / 2,
        ),
        Expanded(
          child: erroerString != ''
              ? Center(
                  child: Text(
                    AppLocalizations.of(context).norecordsfound,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: appThemeMerunColor,
                          //color: Colors.black
                        ),
                  ),
                )
              : (isLoading && matchedProfiles.isEmpty)
                  ? Center(
                      child: ListWheelScrollView(
                        controller: _scrollController,
                        physics: const BouncingScrollPhysics(),
                        perspective: 0.0009,
                        itemExtent: screenHeight * 0.68,
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: MatchProfileCardWidget(
                              isLoading: true,
                              // <CHANGE> minimal placeholders (unused by shimmer)
                              imageUrl: '',
                              regId: '',
                              profileId: '',
                              job: '',
                              age: '',
                              location: '',
                              isLiked: 0,
                              isVerified: false,
                              actionButtonId: '0',
                              actionMethod: _noop, // see helper below
                              gender: null,
                              isPremium: false,
                              checkboxStates: null,
                              onCheckboxChanged: null,
                              afterLoginHomePageData: false,
                              status: '1',
                              icChaged: false,
                            ),
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: ListWheelScrollView(
                        controller: _scrollController,
                        physics: const BouncingScrollPhysics(),
                        perspective: 0.0009,
                        itemExtent: selectedPackageIndex == 7 ||
                                selectedPackageIndex == 8
                            ? screenHeight * 0.71
                            : screenHeight * 0.68,
                        children: List.generate(
                          matchedProfiles.length,
                          (index) {
                            final profile = matchedProfiles[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: MatchProfileCardWidget(
                                isLoading: isLoading,
                                imageUrl: selectedPackageIndex == 2 ||
                                        selectedPackageIndex == 5 ||
                                        selectedPackageIndex == 3 ||
                                        selectedPackageIndex == 6 ||
                                        selectedPackageIndex == 7 ||
                                        selectedPackageIndex == 8
                                    ? profile.path ?? ''
                                    : profile.mediumpath ?? '',
                                profileId: profile.profileId ?? '',
                                job: profile.occupation ?? '',
                                regId: profile.registerId ?? '',
                                age: '${profile.age}',
                                location: profile.cityName ?? '',
                                isLiked: profile.fev ?? 0,
                                isVerified: profile.idvVerified == 'Y',
                                gender: profile.gender ?? '',
                                status: profile.status ?? '',
                                checkboxStates: checkboxStates,
                                afterLoginHomePageData:
                                    selectedPackageIndex == 0 ||
                                        selectedPackageIndex == 1 ||
                                        selectedPackageIndex == 2 ||
                                        selectedPackageIndex == 5 ||
                                        selectedPackageIndex == 6,
                                actionButtonId: (selectedPackageIndex == 7)
                                    ? '2'
                                    : (selectedPackageIndex == 8)
                                        ? '1'
                                        : (selectedPackageIndex == 6)
                                            ? '4'
                                            : (selectedPackageIndex == 5)
                                                ? "5"
                                                : '0',
                                actionMethod: (profileStatus, registrationID) {
                                  debugPrint(
                                      'Action Method from member widget');
                                  unblockUserProfile(
                                      profileStatus, registrationID);
                                },
                                onCheckboxChanged: _handleCheckboxChanged,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
        ),
        const SizedBox(height: kDefaultPadding / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // PPleadingIconTextButton(
            //   titleText: AppLocalizations.of(context).filter,
            //   onClick: () {
            //     debugPrint('tapped on filter');
            //     showFiltersBottomModel();
            //   },
            //   buttonIcon: const Icon(
            //     Icons.filter_alt_outlined,
            //     color: Colors.white,
            //   ),
            //   titleColor: Colors.white,
            //   borderColor: appThemeMerunColor,
            //   bgColor: appThemeMerunColor,
            // ),
            (selectedPackageIndex == 3 ||
                    selectedPackageIndex == 4 ||
                    selectedPackageIndex == 7 ||
                    selectedPackageIndex == 8)
                ? const SizedBox()
                : PPCTextButton(
                    titleText: AppLocalizations.of(context).compare,
                    onClick:
                        _compareSelectedProfiles, // Compare selected profiles
                    titleColor: Colors.white,
                    borderColor: appThemeMerunColor,
                    bgColor: appThemeMerunColor,
                  ),
          ],
        )
      ],
    );
  }

  void _noop(String _, String __) {}
}

class MatchesFilterWidget extends StatefulWidget {
  final String selectedGender;
  final void Function({
    //lverifiedbadgefilt
    required String lverifiedbadgefilt,
    //lpremiumfilt
    required String lpremiumfilt,
    //lminagefilt
    required String lminagefilt,
    //lmaxagefilt
    required String lmaxagefilt,
    //lminheightfilt
    required String lminheightfilt,
    //lmaxheightfilt
    required String lmaxheightfilt,
    //lmatchingfilt
    required String lmatchingfilt,
    //llocationfilt
    required String llocationfilt,
    //ljobfilt
    required String ljobfilt,
    //lcurnamefilt
    required String lcurrencyidfilt,
    //lcurvaluefilt
    required String lannualIncomeIdfilt,
    //lhabbitsfilt
    required String lhabbitsfilt,
  }) onFilterApply;
  const MatchesFilterWidget({
    super.key,
    required this.onFilterApply,
    required this.selectedGender,
  });

  @override
  State<MatchesFilterWidget> createState() => _MatchesFilterWidgetState();
}

class _MatchesFilterWidgetState extends State<MatchesFilterWidget> {
  // Remove this line
  // int selectedFilterIndex = 0;

  // Add this line
  Set<int> selectedFilters = {};

  String verifiedbadgefilt = 'N';
  String premiumfilt = '0';
  String minheightfilt = '';
  String maxheightfilt = '';
  String matchingfilt = '';
  String locationfilt = '';
  String jobfilt = '';

  void clearfilterValues() {
    verifiedbadgefilt = 'N';
    premiumfilt = '0';
    minheightfilt = '';
    maxheightfilt = '';
    matchingfilt = '';
    locationfilt = '';
    jobfilt = '';
  }

  Widget filterOptionWidget(bool isSelected, String filterTitle) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.check_box : Icons.check_box_outline_blank,
            color: isSelected ? Colors.green : Colors.grey,
            size: 20.0,
          ),
          const SizedBox(
            width: kDefaultPadding / 2,
          ),
          Text(
            filterTitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
          ),
        ],
      ),
    );
  }

  final List<String> filterOptions = [
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Verified Badge'
        : 'ధృవీకరించబడిన బ్యాడ్జ్',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Premium Profiles'
        : 'ప్రీమియం ప్రొఫైల్‌లు',
    PPSingletonClass.instance.userLanguageCode == 'en' ? 'Age' : 'వయసు',
    PPSingletonClass.instance.userLanguageCode == 'en' ? 'Height' : 'ఎత్తు',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Matching Criteria'
        : 'సరిపోలే ప్రమాణాలు',
    PPSingletonClass.instance.userLanguageCode == 'en' ? 'Location' : 'స్థానం',
    PPSingletonClass.instance.userLanguageCode == 'en' ? 'Job' : 'వృత్తి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Annual Income'
        : 'వార్షికాదాయం',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Food Habits'
        : 'ఆహారపు అలవాట్లు',
  ];

  String selectedMatchingCriteria = '> 6';

  List<String> agesList = List.generate((61), (i) => (i + 18).toString());

  List<String> matchingCriteriaList = [
    '10/10',
    '> 9',
    '> 8',
    '> 7',
    '> 6',
    '> 5',
    '> 4',
    '> 3',
    '> 2',
    '> 1',
  ];

  HeightModel? selectedMinHeight;
  HeightModel? selectedMaxHeight;

  IncomeTypeModel? selectedAnnualIncome;

  StateModel? selectedState;

  MyDropDownItemModel selectedFoodHabit = foodHabitsList.first;

  OccupationModel? selectedOccupation;

  MyDropDownItemModel selectedCurrency = currencyList.first;

  int selectedMinAge = 21;

  int selectedMaxAge = 60;
  int incomewidgetKey = Random().nextInt(100);

  @override
  Widget build(BuildContext context) {
    int selectedMinAges =
        (widget.selectedGender == gendersList.first) ? 21 : 18;
    // selectedMinAge = (widget.selectedGender == 'M') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - selectedMinAges), (i) => (i + selectedMinAges).toString());
    debugPrint('Ages List $agesList');

    return Container(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              '${AppLocalizations.of(context).filter} ${AppLocalizations.of(context).by}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: appThemeMerunColor,
                  ),
            ),
            const SizedBox(
              width: kDefaultPadding / 2,
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: filterOptions.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    // clearfilterValues();
                    setState(() {
                      if (selectedFilters.contains(index)) {
                        selectedFilters.remove(index);
                      } else {
                        selectedFilters.add(index);
                      }

                      // Update filter values
                      if (index == 0) {
                        verifiedbadgefilt =
                            selectedFilters.contains(0) ? 'Y' : 'N';
                      }
                      if (index == 1) {
                        premiumfilt = selectedFilters.contains(1) ? '1' : '0';
                      }
                    });
                  },
                  child: filterOptionWidget(
                    selectedFilters.contains(index),
                    filterOptions[index],
                  ),
                );
              },
            ),
            (selectedFilters.contains(2))
                ? Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          // width: MediaQuery.of(context).size.width * 0.43,
                          child: StringsDropDownWidget(
                            selectedValue: selectedMinAge.toString(),
                            titleLabel:
                                '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
                            valuesList: agesList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                selectedMinAge = int.parse(newValue);
                                if (mounted) {
                                  setState(() {});
                                }
                              }
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
                          // width: MediaQuery.of(context).size.width * 0.43,
                          child: StringsDropDownWidget(
                            selectedValue: selectedMaxAge.toString(),
                            titleLabel:
                                '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
                            valuesList: agesList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  selectedMaxAge = int.parse(newValue);
                                });
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
            (selectedFilters.contains(3))
                ? Column(
                    children: [
                      HeightDropDown(
                        placeholdertext:
                            '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height}',
                        onChanged: (HeightModel newValue) {
                          minheightfilt = newValue.heightid ?? '';
                          setState(() {
                            selectedMinHeight = newValue;
                          });
                        },
                        selectedOption: selectedMinHeight,
                      ),
                      HeightDropDown(
                        placeholdertext:
                            '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height}',
                        onChanged: (HeightModel newValue) {
                          maxheightfilt = newValue.heightid ?? '';
                          setState(() {
                            selectedMaxHeight = newValue;
                          });
                        },
                        selectedOption: selectedMaxHeight,
                      ),
                    ],
                  )
                : const SizedBox(),
            (selectedFilters.contains(4))
                ? StringsDropDownWidget(
                    selectedValue: selectedMatchingCriteria,
                    titleLabel: AppLocalizations.of(context).matchingcriteria,
                    valuesList: matchingCriteriaList,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
                    onChanged: (String? newValue) {
                      matchingfilt = newValue ?? '';
                      setState(() {
                        selectedMatchingCriteria = newValue!;
                        print(
                            "selectedMatchingCriteria$selectedMatchingCriteria");
                      });
                    },
                  )
                : const SizedBox(),
            (selectedFilters.contains(5))
                ? StateDropDown(
                    canweshowany: true,
                    selectedState: selectedState,
                    onChanged: (StateModel newValue) {
                      locationfilt = newValue.stateId ?? '';
                      setState(() {
                        selectedState = newValue;
                      });
                    },
                    countryId: '1',
                    hintText: AppLocalizations.of(context).state,
                  )
                : const SizedBox(),
            (selectedFilters.contains(6))
                ? OccupationsDropDown(
                    canweshowany: true,
                    onChanged: (OccupationModel newValue) {
                      jobfilt = newValue.occupationId ?? '';
                      setState(() {
                        selectedOccupation = newValue;
                      });
                    },
                    selectedOption: selectedOccupation,
                    hintText: AppLocalizations.of(context).occupation,
                  )
                : const SizedBox(),
            (selectedFilters.contains(7))
                ? Column(
                    children: [
                      DropDownOption(
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (MyDropDownItemModel currencyId) {
                          setState(() {
                            selectedCurrency = currencyId;
                            // Reset income-related state when currency changes
                            incomewidgetKey += 1; // Ensures the widget rebuilds
                            selectedAnnualIncome = null;
                          });
                        },
                        valuesList: currencyList,
                        selectedValue: selectedCurrency,
                        titleLabel: AppLocalizations.of(context).currency,
                      ),
                      IncomeTypesDropDown(
                        canweshowany: true,
                        key: Key(incomewidgetKey.toString()),
                        onChanged: (IncomeTypeModel newValue) {
                          // incomefilt = newValue.incomeTypeId ?? '';
                          setState(() {
                            selectedAnnualIncome = newValue;
                          });
                        },
                        selectedOption: selectedAnnualIncome,
                        hintText: AppLocalizations.of(context).income,
                        incomeType: selectedCurrency.value,
                      ),
                    ],
                  )
                : const SizedBox(),
            (selectedFilters.contains(8))
                ? DropDownOption(
                    selectedValue: selectedFoodHabit,
                    titleLabel: AppLocalizations.of(context).foodhabits,
                    valuesList: foodHabitsList,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
                    onChanged: (MyDropDownItemModel newValue) {
                      setState(() {
                        selectedFoodHabit = newValue;
                        print("selectedFoodHabit$selectedFoodHabit");
                      });
                    },
                  )
                : const SizedBox(),
            PPCTextButton(
              titleText: AppLocalizations.of(context).apply,
              onClick: () {
                debugPrint('Apply tapped');
                widget.onFilterApply(
                  lverifiedbadgefilt: verifiedbadgefilt,
                  lpremiumfilt: premiumfilt,
                  lminagefilt: selectedMinAge.toString(),
                  lmaxagefilt: selectedMaxAge.toString(),
                  lminheightfilt: minheightfilt,
                  lmaxheightfilt: maxheightfilt,
                  lmatchingfilt: matchingfilt,
                  llocationfilt: locationfilt,
                  ljobfilt: jobfilt,
                  lcurrencyidfilt: selectedCurrency.value,
                  lannualIncomeIdfilt: selectedAnnualIncome?.incomeId ?? '',
                  lhabbitsfilt: selectedFoodHabit.value,
                );
                Navigator.of(context).pop();
              },
              titleColor: Colors.white,
              borderColor: appThemeMerunColor,
              bgColor: appThemeMerunColor,
            ),
            const SizedBox(height: kDefaultPadding * 2),
          ],
        ),
      ),
    );
  }
}

class CompareProfilesPage extends StatelessWidget {
  final List<MatchUserModel> profiles;

  const CompareProfilesPage({super.key, required this.profiles});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width <= 480;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FB),
      appBar: PellipandiriAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: profiles.take(2).map((p) {
            return Expanded(child: buildProfileCard(context, p));
          }).toList(),
        ),
      ),
    );
  }

  Widget buildProfileCard(BuildContext context, MatchUserModel profile) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFEEBF9), Color(0xFFFFFFFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.pinkAccent.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Image
            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE91E63), Color(0xFFFFC1E3)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Image.network(
                    (profile.mediumpath != null &&
                            profile.mediumpath!.trim().isNotEmpty)
                        ? profile.mediumpath!
                        : (profile.path ?? ''),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback to path if mediumpath fails
                      if (profile.path != null &&
                          profile.path!.trim().isNotEmpty) {
                        return Image.network(
                          profile.path!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Final fallback → gender image
                            return Image.asset(
                              profile.gender == 'M'
                                  ? 'assets/male.png'
                                  : 'assets/female.png',
                              fit: BoxFit.cover,
                            );
                          },
                        );
                      }

                      // If both fail → default gender image
                      return Image.asset(
                        profile.gender == 'M'
                            ? 'assets/male.png'
                            : 'assets/female.png',
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.2),
                            blurRadius: 6,
                          )
                        ],
                      ),
                      child: Text(
                        profile.profileId ?? '',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFB31255),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildDetail(context, AppLocalizations.of(context).age,
                      '${profile.age} years'),
                  buildDetail(context, AppLocalizations.of(context).height,
                      profile.height ?? ''),
                  buildDetail(context, AppLocalizations.of(context).occupation,
                      profile.occupation ?? ''),
                  buildDetail(context, AppLocalizations.of(context).education,
                      profile.qualification ?? ''),
                  buildDetail(
                      context,
                      AppLocalizations.of(context).annualincome,
                      profile.income ?? ''),
                  buildDetail(context, AppLocalizations.of(context).city,
                      profile.cityName ?? ''),
                  buildDetail(context, AppLocalizations.of(context).aboutme,
                      profile.about ?? ''),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget buildDetail(BuildContext context, String label, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$label: ",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: appThemeMerunColor,
              ),
            ),
            TextSpan(
              text: value.isNotEmpty ? value : '-',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildDetail(BuildContext context, String label, String value) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 4),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.6),
      borderRadius: BorderRadius.circular(10),
    ),
    child: RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "$label: ",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: appThemeMerunColor,
            ),
          ),
          TextSpan(
            text: value.isNotEmpty ? value : '-',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    ),
  );
}
