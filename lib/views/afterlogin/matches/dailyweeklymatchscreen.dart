import 'package:age_calculator/age_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/http/io/file_decoder_io.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getdailymatchesresponsemodel.dart';
import 'package:pellipandiri/models/matchescountresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/matchprofilecardwidget.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'package:pellipandiri/services/apierrors.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class DailyWeeklyMatchesScreen extends StatefulWidget {
  final bool isDailyMatches;
  final String registrationId;
  final String profileId;

  const DailyWeeklyMatchesScreen({
    super.key,
    required this.isDailyMatches,
    required this.registrationId,
    required this.profileId,
  });

  @override
  State<DailyWeeklyMatchesScreen> createState() =>
      _DailyWeeklyMatchesScreenState();
}

class _DailyWeeklyMatchesScreenState extends State<DailyWeeklyMatchesScreen> {
  List<DailyMatchModel> matchesList = [];

  String dailyMatchesCount = '0';
  String weeklyMatchesCount = '0';
  bool isLoading = false;

  final ApiService apiService = ApiService();

  Future<void> getDataFromAPI() async {
    // <CHANGE> set loading true before API call
    setState(() => isLoading = true);
    // EasyLoading.show();

    final params = {
      "rid": widget.registrationId,
      "profileid": widget.profileId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser!.gender! == "M") ? "F" : "M",
      "START": 0,
      "END": 1000,
      "CNT": "*",
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        widget.isDailyMatches
            ? ApiConstants.dailymatches
            : ApiConstants.weeklymatches,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      debugPrint('Daily Matches $responseBody');
      GetDailyMatchesResponseModel successResponse =
          GetDailyMatchesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          matchesList = successResponse.data ?? [];
        });
        widget.isDailyMatches
            ? getDailyMatchesCount()
            : getWeeklyMatchesCount();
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
    } finally {
      // <CHANGE> always clear loading after request completes
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> getDailyMatchesCount() async {
    setState(() {
      isLoading = true;
    });
    final params = {
      "rid": widget.registrationId,
      "profileid": widget.profileId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser!.gender! == "M") ? "F" : "M",
      "START": "0",
      "END": "1000",
      "CNT": "*",
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);
    // EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.dailymatchescount,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          dailyMatchesCount =
              (successResponse.data?.first.count ?? 0).toString();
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
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> getWeeklyMatchesCount() async {
    final params = {
      "rid": widget.registrationId,
      "profileid": widget.profileId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser!.gender! == "M") ? "F" : "M",
      "START": "0",
      "END": "1000",
      "CNT": "*",
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);
    // EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.weeklymatchescount,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          weeklyMatchesCount =
              (successResponse.data?.first.count ?? 0).toString();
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
        getDataFromAPI();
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
    debugPrint('Daily / Weekly Matches');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDataFromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
          child: Column(
        children: [
          const SizedBox(
            height: kDefaultPadding,
          ),
          titleWithDecorationBottom(
              context,
              widget.isDailyMatches
                  ? '${AppLocalizations.of(context).dailymatches} ($dailyMatchesCount)'
                  : '${AppLocalizations.of(context).weeklymatches} ($weeklyMatchesCount)'),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Expanded(
            child: (isLoading && matchesList.isEmpty)
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    itemCount: 3,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: MatchProfileCardWidget(
                        isLoading: true,
                        imageUrl: '',
                        profileId: '',
                        regId: '',
                        job: '',
                        age: '',
                        location: '',
                        isLiked: 0,
                        isVerified: false,
                        actionMethod: _noop,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    itemCount: matchesList.length,
                    itemBuilder: (BuildContext context, int index) {
                      DailyMatchModel profile = matchesList[index];

                      // Parse date of birth or set to current date
                      DateTime birthday;
                      if (profile.dob != null && profile.dob!.isNotEmpty) {
                        birthday = DateFormat('dd-MM-yyyy').parse(profile.dob!);
                      } else {
                        birthday = DateTime.now();
                      }

                      debugPrint('Your birthday is $birthday');

                      // Calculate age
                      final duration = AgeCalculator.age(birthday);
                      debugPrint('Your age is $duration');
                      debugPrint('Your pathhh is ${profile.path}');

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: MatchProfileCardWidget(
                          imageUrl: profile.path ?? '',
                          profileId: profile.profileId ?? '',
                          regId: profile.regid ?? '',
                          job: profile.occupation ?? '',
                          age: '${duration.years}',
                          location: profile.cityName ?? '',
                          isLiked: profile.fev ?? 0,
                          isVerified: profile.verified == 1,
                          gender: profile.gender ?? '',
                          actionMethod: (profileStatus, registrationID) {
                            debugPrint('Action Method from member widget');
                            unblockUserProfile(profileStatus, registrationID);
                          },
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // PPCTextButton(
              //   titleText: AppLocalizations.of(context).compare,
              //   onClick: () {
              //     debugPrint('tapped on compare');
              //   },
              //   titleColor: Colors.white,
              //   borderColor: appThemeMerunColor,
              //   bgColor: appThemeMerunColor,
              // ),
              PPleadingIconTextButton(
                titleText: AppLocalizations.of(context).filter,
                onClick: () {
                  debugPrint('tapped on filter');
                },
                buttonIcon: const Icon(
                  Icons.filter_alt_outlined,
                  color: Colors.white,
                ),
                titleColor: Colors.white,
                borderColor: appThemeMerunColor,
                bgColor: appThemeMerunColor,
              ),
            ],
          )
        ],
      )),
    );
  }

  void _noop(String _, String __) {}
}
