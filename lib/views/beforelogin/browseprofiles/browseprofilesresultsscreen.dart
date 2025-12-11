// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/browseprofilesbyresponsemodel.dart';
import 'package:pellipandiri/parichyavedikaevent/eventloginscreen.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';
import 'package:pellipandiri/views/freeregistration/freeregistrationscreen.dart';
import 'package:pellipandiri/views/popups/filterpopup.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

Widget browseProfileCard({
  required BuildContext context,
  required String imgUrl,
  required String profileId,
  required String regId,
  required String job,
  required String caste,
  required String age,
  required String gender,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8.0),
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF4E6), // Light cream background
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        // Left side image
        Container(
          width: 150,
          height: 160,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black, // change this to any color you want
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              imgUrl,
              fit: BoxFit.fill,
              errorBuilder: (_, __, ___) => Image.asset(
                gender == 'M' ? 'assets/male.png' : 'assets/female.png',
                fit: BoxFit.fill,
              ),
              headers: {"referer": ApiConstants.referVal},
            ),
          ),
        ),
        const SizedBox(width: 5),
        // Right side maroon info card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4E6), // Light cream background
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C1D40), // Maroon background
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                      profileId,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C1D40), // Maroon background
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        _infoRow(AppLocalizations.of(context).caste, caste, 26),
                        _infoRow(AppLocalizations.of(context).age, age, 38),
                        _infoRow(AppLocalizations.of(context).job, job, 39),
                        // _infoRow(AppLocalizations.of(context).location,
                        //     locationName, 8),
                        const SizedBox(height: 6),
                        _viewProfileButton(context, regId, profileId),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

void showDeleteAlertDialog({
  required BuildContext context,
}) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (_) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titlePadding: const EdgeInsets.only(top: 24),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      title: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.redAccent.shade100, Colors.red.shade100]),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(10),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 40,
            ),
          ),
          // const SizedBox(height: 12),
          // Text(
          //   AppLocalizations.of(context).deleteaccount,
          //   style: Theme.of(context).textTheme.titleLarge?.copyWith(
          //         fontWeight: FontWeight.bold,
          //       ),
          //   textAlign: TextAlign.center,
          // ),
        ],
      ),
      content: Text(
        AppLocalizations.of(context)
            .toviewmoredetailsaboutthisprofilekindlyloginorregister,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Row(
          children: [
            // Add space between buttons
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FreeRegistrationScreen(),
                    ),
                  );
                },
                child: Text(AppLocalizations.of(context).freeregistration),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes().login);
                  // Navigator.of(context).pop(); // Close the dialog
                  // Proceed with delete
                },
                child: Text(
                  AppLocalizations.of(context).login,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // SizedBox(
        //   width: double.infinity,
        //   child: OutlinedButton(
        //     style: OutlinedButton.styleFrom(
        //       shape: RoundedRectangleBorder(
        //         borderRadius: BorderRadius.circular(8),
        //       ),
        //       padding: const EdgeInsets.symmetric(vertical: 12),
        //     ),
        //     onPressed: () => Navigator.of(context).pop(),
        //     child: Text(AppLocalizations.of(context).cancel),
        //   ),
        // ),
      ],
    ),
  );
}

Widget _viewProfileButton(
    BuildContext context, String regId, String profileId) {
  return GestureDetector(
    onTap: () async {
      String registeredId =
          await SecureStorageService().getValueForKey(registrationIdKey);
      if (registeredId.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MembersInfoScreen(
              regId: regId,
              profileId: profileId,
            ),
          ),
        );
      } else {
        showDeleteAlertDialog(context: context);
        // Navigator.of(context).pushNamed(AppRoutes().login);
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black38),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 16, color: Colors.black),
          SizedBox(width: 4),
          Text(
            AppLocalizations.of(context).viewprofile,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _infoRow(String label, String value, int width) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          width: width.toDouble(),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              ": $value",
              style: const TextStyle(
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    ),
  );
}

class BrowseProfilesResultsScreen extends StatefulWidget {
  final String searchkey;
  final String searchvalue;
  final MyDropDownItemModel gender;
  final int minAge;
  final int maxAge;
  final String casteId;
  final String religionId;
  const BrowseProfilesResultsScreen({
    super.key,
    required this.gender,
    required this.minAge,
    required this.searchkey,
    required this.searchvalue,
    required this.maxAge,
    required this.casteId,
    required this.religionId,
  });

  @override
  State<BrowseProfilesResultsScreen> createState() =>
      _BrowseProfilesResultsScreenState();
}

class _BrowseProfilesResultsScreenState
    extends State<BrowseProfilesResultsScreen> {
  int limit = 500;
  int offSet = 0;
  int profileCount = 0;
  List<BrowseProfileModel> profileList = [];

  final ScrollController _scrollController = ScrollController();

  final ApiService apiService = ApiService();

  MyDropDownItemModel cgender = gendersList.first;
  int cmaxAge = 60;
  int cminAge = 18;
  String ccasteId = '';
  String creligionId = '';
  String cdenominationId = '';

  Future<void> getProfiles({
    required int limit,
    required int offSet,
    required String searchkey,
    required String searchvalue,
    // required MyDropDownItemModel gender,
    // required int maxAge,
    // required int minAge,
    // required String casteId,
    // required String religionId,
    // required String denominationId,
  }) async {
    try {
      var params = {
        "searchkey": searchkey.toString(),
        "searchvalue": searchvalue.toString(),
        "gender": cgender.value,
        "minage": cminAge.toString(),
        "maxage": cmaxAge.toString(),
        "religion": creligionId.isNotEmpty ? creligionId : '1',
        "caste": ccasteId.isNotEmpty ? ccasteId : '',
        "limit": limit,
        "offset": offSet,
        "mden": (creligionId == '2') ? cdenominationId : '',
        "cden": (creligionId == '3') ? cdenominationId : '',
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'eng' : 'te'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getreligionsearch,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      BrowseProfileResponseModel successResponse =
          BrowseProfileResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profileList.addAll(successResponse.data ?? []);
        profileCount = successResponse.count ?? 0;
        if (mounted) {
          setState(() {});
        }
      } else {
        if (mounted) {
          setState(() {});
        }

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

    debugPrint('Browse Search Profiles Screen');
    cgender = widget.gender;
    cmaxAge = widget.maxAge;
    cminAge = widget.minAge;
    ccasteId = widget.casteId;
    creligionId = widget.religionId;
    cdenominationId = '';
    profileList = [];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getProfiles(
        limit: limit,
        offSet: offSet,
        searchkey: widget.searchkey,
        searchvalue: widget.searchvalue,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    _scrollController.addListener(() {
      // var triggerFetchMoreSize =
      //     0.9 * _scrollController.position.maxScrollExtent;

      // if (_scrollController.position.pixels > triggerFetchMoreSize) {
      //   getProfiles(
      //     limit: limit,
      //     offSet: offSet + limit,
      //     searchkey: widget.searchkey,
      //     searchvalue: widget.searchvalue,
      //   );
      // }
    });
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
          child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: PPCTextButton(
                  onClick: () {
                    debugPrint('On Filter click');
                    showDialog(
                        context: context,
                        builder: (context) {
                          return GenderAgeReligionFilterPopup(
                            onSelection: (
                              selectedGender,
                              selectedMinAge,
                              selectedMaxAge,
                              selectedReligionId,
                              selectedCasteId,
                              selectedDenomination,
                            ) {
                              debugPrint(
                                '$selectedGender, $selectedMinAge, $selectedMaxAge, $selectedReligionId, $selectedCasteId, $selectedDenomination',
                              );
                              cgender = selectedGender;
                              cmaxAge = selectedMaxAge;
                              cminAge = selectedMinAge;
                              ccasteId = selectedCasteId;
                              creligionId = selectedReligionId;
                              cdenominationId = selectedDenomination;
                              profileList = [];
                              getProfiles(
                                limit: limit,
                                offSet: 0,
                                searchkey: widget.searchkey,
                                searchvalue: widget.searchvalue,
                              );
                            },
                          );
                        });
                  },
                  titleText: AppLocalizations.of(context).filter,
                  titleColor: appThemeYellowBgColor,
                  bgColor: appThemeMerunColor,
                  borderColor: appThemeMerunColor,
                ),
              ),
            ),
            (profileList.isNotEmpty)
                ? Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      itemBuilder: (context, index) {
                        return browseProfileCard(
                          context: context,
                          imgUrl: profileList[index].mediumpath ?? '',
                          age: profileList[index].age ?? '',
                          job: profileList[index].occupation ?? '',
                          caste: profileList[index].casteName ?? '',
                          profileId: profileList[index].profileId ?? '',
                          regId: profileList[index].registerId ?? '',
                          gender: profileList[index].gender ?? '',
                        );
                      },
                      itemCount: profileList.length,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      )),
    );
  }
}
