// ignore_for_file: use_build_context_synchronously

import 'dart:ui';
import 'package:pellipandiri/views/afterlogin/memberinformation/membershipshimmer.dart';
import 'package:shimmer/shimmer.dart';

import 'package:collection/collection.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:lottie/lottie.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/membershipdetailsresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/horizontalimagelistview.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/memberchatwidget.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/sevenstepregistration/step4registrationform.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/popups/addtofavoritepopup.dart';
import 'package:pellipandiri/views/popups/expressinterestpopup.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

//AppLocalizations.of(context).yes,
UserModel loggedInUser = UserModel();

/// Shows a modern confirmation dialog with blur background.
///
/// [onOkPressed] will be triggered when the user confirms.
/// If [noButtonText] is empty, only one button (OK) is shown.
void showConfirmationAlertDialog(
  BuildContext context,
  VoidCallback onOkPressed,
  String messageText,
  String yesButtonText,
  String noButtonText,
) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "",
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, anim1, anim2) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.92),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.8),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon section
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.pinkAccent, appThemeMerunColor],
                    ),
                  ),
                  child: const Icon(
                    Icons.help_outline,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),

                // Title
                Text(
                  "Confirmation",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                ),

                const SizedBox(height: 8),

                // Message
                Text(
                  messageText,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.black54,
                        height: 1.4,
                      ),
                ),

                const SizedBox(height: 20),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Cancel Button (if label is not empty)
                    if (noButtonText.isNotEmpty)
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey.shade300),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 0,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            noButtonText,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),

                    if (noButtonText.isNotEmpty) const SizedBox(width: 12),

                    // Confirm Button
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appThemeMerunColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 3,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          onOkPressed();
                        },
                        child: Text(
                          yesButtonText,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return Transform.scale(
        scale: Curves.easeOutBack.transform(anim1.value),
        child: Opacity(
          opacity: anim1.value,
          child: child,
        ),
      );
    },
  );
}

class MembersInfoScreen extends StatefulWidget {
  final String regId;
  final String profileId;
  final bool isVerified;
  final bool isPremium;
  final String action;

  const MembersInfoScreen(
      {super.key,
      required this.regId,
      required this.profileId,
      this.isVerified = false,
      this.isPremium = false,
      this.action = ""});

  @override
  State<MembersInfoScreen> createState() => _MembersInfoScreenState();
}

class _MembersInfoScreenState extends State<MembersInfoScreen> {
  MembersInfoData? membersProfile;
  bool isActive = false;
  bool requestPhoto = false;
  bool horoScope = false;
  UserModel? loggedInUser = PPSingletonClass.instance.loggedInUser;
  MembershipInfo? planInfo;

  final ApiService apiService = ApiService();

  Future<void> getMembersProfile() async {
    var params = {
      "memprofile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "memregister_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": widget.profileId,
      "register_id": widget.regId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == 'en') ? 'en' : 'tel',
    };

    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      // EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.viewprofileContcount,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetMembersProfileResponseModel successResponse =
          GetMembersProfileResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
            'Success Response ${successResponse.data?.basicInfo?.profileid}');
        setState(() {
          membersProfile = successResponse.data;
        });
        // getIdProofsPhotos();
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

  Future<void> getDataFromAPI() async {
    var params = {
      "register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "te") ? "tel" : "en"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      // EasyLoading.show();

      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.membershipApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MembershipDetailsResponse successResponse =
          MembershipDetailsResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        planInfo = successResponse.data?.first;
        setState(() {
          debugPrint('planInfo is ${planInfo?.packageName}');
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

  Widget popup({required VoidCallback onYesPressed}) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 8.0),
            Text(
              AppLocalizations.of(context)
                  .areyousuretosendthehoroscopetothisprofile,
              // You can uncomment this line if you want custom styling
              // style: Theme.of(context).textTheme.titleSmall?.copyWith(
              //       color: Colors.grey,
              //     ),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    onYesPressed(); // Calls the function passed as parameter
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appThemeMerunColor,
                  ),
                  child: Text(
                    AppLocalizations.of(context).yes,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("No"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> sendHoroscopePhotoContactDetailsRequest(String viewType) async {
    if (int.parse(loggedInUser?.memberStatus ?? '0') > 0 ||
        (planInfo?.presentCount ?? 0) > 0) {
      debugPrint('Paid User');
      debugPrint('${planInfo?.presentCount}');
      var params = {
        "viewid": membersProfile!.basicInfo?.regid,
        "memberid": PPSingletonClass.instance.loggedInUser!.registerId!,
        "viewtype": viewType,
        "lang": ApiConstants.languageId,
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      try {
        EasyLoading.show();
        Response baseResponse = await apiService.post(
          ApiConstants.userrequestHoroscope,
          {
            "type": ApiConstants.clientType,
            "Authkey": authKey,
            "params": params
          },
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
          EasyLoading.showSuccess(successResponse.data?.first.the1 ??
              AppLocalizations.of(context).updatedsuccessfully);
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
    } else {
      debugPrint('Free User');
      debugPrint('He is free user lets redirect to packages');
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const PackagesScreen(),
        ),
      );
    }
  }

  Future<void> sendDOBTOBEmailsDetailsRequest() async {
    debugPrint('sendDOBTOBEmailsDetailsRequest');
    if (int.parse(loggedInUser?.memberStatus ?? '0') > 0) {
      debugPrint('He is paid user so lets show and decrease count');
      letsdecreaseCountForView();
    } else {
      debugPrint('He is free user lets redirect to packages');
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const PackagesScreen(),
        ),
      );
    }
  }

  Future<void> letsdecreaseCountForView() async {
    var params = {
      "userid": membersProfile!.basicInfo?.regid,
      "memberid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.getContCount,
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
        // EasyLoading.showSuccess(successResponse.data?.first.the1 ??
        //     AppLocalizations.of(context).updatedsuccessfully);
        getMembersProfile();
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
    debugPrint('Members Profile Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Calling these methods sequentially instead of concurrently to avoid white screen
      // during data loading
      getMembersProfile().then((_) {
        getDataFromAPI();
      });

      debugPrint("1111111111111111111111111${widget.action}");
    });
  }

  bool hasSentExpressInterest = false;
  final scaffoldKey = GlobalKey<ScaffoldState>();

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

  Widget subhaSanKalpamUser(BuildContext context) {
    return PPleadingIconTextButton(
      titleText: AppLocalizations.of(context).unlock,
      onClick: () {
        debugPrint(
          'phone no unlock tapped phnRequestStatus == 3',
        );
        showConfirmationAlertDialog(
            context,
            () {},
            AppLocalizations.of(context)
                .toviewmoredetailsaboutthisprofilekindlycontactus,
            AppLocalizations.of(context).ok,
            ''
            // AppLocalizations.of(context).notdisclosed,
            );
      },
      titleColor: Colors.white,
      borderColor: appThemeMerunColor,
      bgColor: appThemeMerunColor,
      buttonIcon: const Icon(
        Icons.lock,
        color: Colors.white,
        size: 16.0,
      ),
    );
  }

  List<UploadImagesData> idProofImagesList = [];

  void getIdProofsPhotos() async {
    var params = {
      "img": '5',
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getimagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        idProofImagesList = [];
        idProofImagesList = successResponse.data ?? [];
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.dismiss();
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

  //This is  latest updation offer for free user only for jully 2025 month
  bool isUserEligibleForUnlimitedInterest(int rawTimestamp) {
    // Convert the raw timestamp (in seconds) to a DateTime object
    DateTime registrationDate =
        DateTime.fromMillisecondsSinceEpoch(rawTimestamp * 1000);

    // Define offer window: 1 July 2025 - 31 July 2025
    final offerStart = DateTime(2025, 7, 1);
    final offerEnd = DateTime(2025, 7, 31, 23, 59, 59);

    // Return true if the user registered within the offer window
    return registrationDate
            .isAfter(offerStart.subtract(const Duration(days: 1))) &&
        registrationDate.isBefore(offerEnd.add(const Duration(seconds: 1)));
  }

  Widget buildIconButtont(
    BuildContext context, {
    String? asset,
    required String label,
    required VoidCallback onTap,
    bool isFontAwesome = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
                height: 40,
                width: 40,
                child: Image.asset(
                  asset!,
                  // color: appThemeMerunColor,
                  height: 10,
                  width: 10,
                  // fit: BoxFit.fill,
                )),
            const SizedBox(height: 10),
            SizedBox(
              // width: 70,
              child: Text(
                label,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildIconButton(
    BuildContext context, {
    IconData? icon,
    String? asset,
    String? lottieAsset,
    required String label,
    required VoidCallback onTap,
    required Color color,
    bool isFontAwesome = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 40,
              width: 40,
              child: icon != null
                  ? Icon(
                      icon,
                      color: color,
                      size: 20,
                    )
                  : lottieAsset != null
                      ? Lottie.asset(
                          lottieAsset,
                          repeat: true,
                          fit: BoxFit.fill,
                        )
                      : asset != null
                          ? ImageIcon(
                              AssetImage(asset),
                              color: color,
                              size: 10,
                            )
                          : isFontAwesome
                              ? FaIcon(icon!, color: color, size: 24)
                              : Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 10),
            SizedBox(
              // width: 70,
              child: Text(
                label,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<String> profileImagesList = [];
    for (MPhotoPath photos in (membersProfile?.photoPath ?? [])) {
      if (photos.path != null) {
        profileImagesList.add(photos.path ?? '');
      }
    }

    int canSendexpressInRequest = membersProfile?.canSendEIRequest ?? 0;
    int expressInRequestStatus = membersProfile?.eiRequestStatus ?? 0;

    int phnRequestStatus = membersProfile?.phnRequestStatus ?? 0;

    int canSendFullViewRequest = membersProfile?.canSendFvRequest ?? 0;
    int fullViewRequestStatus = membersProfile?.fvRequestStatus ?? 0;

    List<DropdownItem> selectedHobbies = [];

    List<DropdownItem> selectedAssets = [];

    String selectedHobbiesVals = membersProfile?.socioInfo?.interests ?? '';
    List<String> selectedHobbiesValuesList = selectedHobbiesVals.split(',');
    debugPrint(
      '**** selected Hobbies values ${membersProfile?.socioInfo?.interests} **** $selectedHobbiesValuesList',
    );
    for (var hobbyvalue in selectedHobbiesValuesList) {
      // selectedHobbies.add(hobbiesList[int.parse(element)]);
      var hobby = hobbiesList.firstWhereOrNull((element) {
        debugPrint('Hobbies **** $hobbyvalue ${element.value}');
        return element.value == hobbyvalue;
      });
      if (hobby != null) {
        selectedHobbies.add(hobby);
      }
    }
    debugPrint('**** selectedHobbies **** $selectedHobbies');

    String selectedAssetsVals = membersProfile?.socioInfo?.assets ?? '';
    debugPrint('**** selectedAssetsIndexs **** $selectedAssetsVals');
    List<String> existingAssetValuesList = selectedAssetsVals.split(',');

    for (var assetValue in existingAssetValuesList) {
      var hobby = assetsList.firstWhereOrNull((element) {
        debugPrint('Assets **** $assetValue ${element.value}');
        return element.value == assetValue;
      });
      if (hobby != null) {
        selectedAssets.add(hobby);
      }
    }
    debugPrint('**** selectedAssets **** $selectedAssets');

    MyDropDownItemModel? selectedCurrencyID = currencyList.firstWhereOrNull(
        (element) =>
            element.value == membersProfile?.educationInfo?.currencyid);
    debugPrint(
      '***** favRequestStatus ${membersProfile?.fvRequestStatus}',
    );

    MyDropDownItemModel? selectedMaritalStatus =
        maritalStatusList.firstWhereOrNull((element) =>
            element.value ==
            membersProfile?.partnerDetails?.partnerMaritalstatus);

    MyDropDownItemModel? pselectedInterestedOnPets =
        interestOnPetsList.firstWhereOrNull((element) =>
            element.value ==
            membersProfile?.partnerDetails?.partnerInterestsPets);

    List<DropdownItem> pselectedHobbies = [];

    List<DropdownItem> pselectedAssets = [];

    String pselectedHobbiesVals =
        membersProfile?.partnerDetails?.partnerInterests ?? '';
    List<String> pselectedHobbiesValuesList = pselectedHobbiesVals.split(',');
    debugPrint(
      '**** selected Hobbies values ${membersProfile?.partnerDetails?.partnerInterests} **** $pselectedHobbiesValuesList',
    );
    for (var hobbyvalue in pselectedHobbiesValuesList) {
      // selectedHobbies.add(hobbiesList[int.parse(element)]);
      var hobby = hobbiesList.firstWhereOrNull((element) {
        debugPrint('Hobbies **** $hobbyvalue ${element.value}');
        return element.value == hobbyvalue;
      });

      if (hobby != null) {
        pselectedHobbies.add(hobby);
      }
      debugPrint(
        '111111111111111111111111111111111111111111111111111111111111111$pselectedHobbies',
      );
    }
    debugPrint('**** pselectedHobbies **** $pselectedHobbies');

    String pselectedAssetsVals =
        membersProfile?.partnerDetails?.partnerInterestAssets ?? '';
    debugPrint('**** selectedAssetsIndexs **** $pselectedAssetsVals');
    List<String> pexistingAssetValuesList = pselectedAssetsVals.split(',');

    for (var assetValue in pexistingAssetValuesList) {
      var hobby = assetsList.firstWhereOrNull((element) {
        debugPrint('Assets **** $assetValue ${element.value}');
        return element.value == assetValue;
      });
      if (hobby != null) {
        pselectedAssets.add(hobby);
      }
    }
    debugPrint('**** pselectedAssets **** $pselectedAssets');
// This is we added latest functinality for free user only for july 2025
    // bool isUserEligibleForUnlimitedInterest(int rawTimestamp) {
    //   DateTime registrationDate =
    //       DateTime.fromMillisecondsSinceEpoch(rawTimestamp * 1000);
    //   final offerStart = DateTime(2025, 7, 1);
    //   final offerEnd = DateTime(2025, 7, 31, 23, 59, 59);

    //   return registrationDate
    //           .isAfter(offerStart.subtract(const Duration(days: 1))) &&
    //       registrationDate.isBefore(offerEnd.add(const Duration(seconds: 1)));
    // }
    bool isUserEligibleForUnlimitedInterest(int rawTimestamp) {
      DateTime registrationDate =
          DateTime.fromMillisecondsSinceEpoch(rawTimestamp * 1000);
      final offerStart = DateTime(2025, 7, 1);

      return registrationDate.isAtSameMomentAs(offerStart) ||
          registrationDate.isAfter(offerStart);
    }

    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: titleWithDecorationBottom(
          context,
          AppLocalizations.of(context).memberinformation,
        ),
        centerTitle: true,
        actions: const [
          SizedBox(width: 48), // balances the left back arrow spacing
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: (membersProfile != null)
              ? Column(
                  children: [
                    //this is old
                    SizedBox(
                      height: 300.0,
                      width: 300.0,
                      child: Stack(
                        children: (membersProfile?.photoRequestStatus == 3)
                            ? [
                                HorizontalImagesListView(
                                  imagesList: profileImagesList,
                                  isVerified: widget.isVerified,
                                  isPremium: widget.isPremium,
                                ),
                              ]
                            : (membersProfile?.photoRequestStatus == 2)
                                ? [
                                    HorizontalImagesListView(
                                      imagesList: [profileImagesList.first],
                                      isVerified: widget.isVerified,
                                      isPremium: widget.isPremium,
                                    ),
                                  ]
                                : [
                                    HorizontalImagesListView(
                                      imagesList: [profileImagesList.first],
                                      isVerified: widget.isVerified,
                                      isPremium: widget.isPremium,
                                    ),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: BackdropFilter(
                                        filter: ImageFilter.blur(
                                            sigmaX: 10, sigmaY: 10),
                                        child: Container(
                                          color: Colors.grey
                                              .withValues(alpha: 0.1),
                                          alignment: Alignment.center,
                                          child: PPleadingIconTextButton(
                                            titleText:
                                                AppLocalizations.of(context)
                                                    .requestphoto,
                                            onClick: () {
                                              debugPrint(
                                                  'Photo profile unlock tapped');
                                              if (int.parse(loggedInUser
                                                          ?.memberStatus ??
                                                      '0') >
                                                  0) {
                                                if (membersProfile
                                                        ?.photoRequestStatus ==
                                                    2) {
                                                  debugPrint(
                                                      'Already photo request accepted');
                                                } else {
                                                  if (membersProfile
                                                          ?.photoRequestStatus ==
                                                      1) {
                                                    EasyLoading.showToast(
                                                      AppLocalizations.of(
                                                              context)
                                                          .youalreadsendphotorequesttothisprofilepleasewaitforacceptance,
                                                    );
                                                  } else {
                                                    if (!requestPhoto) {
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return popup(
                                                            onYesPressed: () {
                                                              sendHoroscopePhotoContactDetailsRequest(
                                                                  'PP');
                                                              setState(() {
                                                                requestPhoto =
                                                                    true; // Update the variable
                                                              });
                                                            },
                                                          );
                                                        },
                                                      );
                                                    } else {
                                                      EasyLoading.showToast(
                                                        AppLocalizations.of(
                                                                context)
                                                            .youalreadsendphotorequesttothisprofilepleasewaitforacceptance,
                                                      );
                                                    }
                                                  }
                                                }
                                              } else {
                                                EasyLoading.showToast(
                                                  AppLocalizations.of(context)
                                                      .tounlockthisprofilekindlyupgradeyourmembership,
                                                );
                                              }
                                            },
                                            titleColor: Colors.white,
                                            borderColor: appThemeMerunColor,
                                            bgColor: appThemeMerunColor,
                                            buttonIcon: const Icon(
                                              Icons.lock,
                                              color: Colors.white,
                                              size: 16.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 20.0,
                        left: 20.0,
                      ),
                      child: Container(
                        // margin: const EdgeInsets.symmetric(
                        //     vertical: 10.0, horizontal: 10.0),
                        padding: const EdgeInsets.only(
                            top: 2.0, bottom: 2.0, left: 10.0, right: 10.0),
                        decoration: BoxDecoration(
                          border:
                              Border.all(color: HexColor('A4C639'), width: 3),
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        child: SizedBox(
                          height: 70, // enough to fit icons + text
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                // Message
                                buildIconButton(
                                  context,
                                  icon: Icons.email,
                                  // lottieAsset: "assets/lottie/message.json",
                                  color: Colors.red,
                                  label: AppLocalizations.of(context).message,
                                  onTap: () {
                                    debugPrint('Message button tapped');
                                    if (int.parse(
                                            loggedInUser?.memberStatus ?? '0') >
                                        0) {
                                      debugPrint('Paid User');
                                      if (expressInRequestStatus == 1) {
                                        scaffoldKey.currentState!
                                            .showBottomSheet(
                                          (context) => Container(
                                            padding: const EdgeInsets.all(12.0),
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.5,
                                            child: MemberChatWidget(
                                                profileData: membersProfile!),
                                          ),
                                        );
                                      } else {
                                        EasyLoading.showToast(AppLocalizations
                                                .of(context)
                                            .forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst);
                                      }
                                    } else {
                                      EasyLoading.showToast(AppLocalizations.of(
                                              context)
                                          .tounlockthisprofilekindlyupgradeyourmembership);
                                    }
                                  },
                                ),
                                SizedBox(
                                    width: 10), // Add space between buttons
                                // PPleadingIconTextButton(
                                //   titleText: AppLocalizations.of(context)
                                //       .contactdetails,
                                //   onClick: () {
                                //     debugPrint(
                                //       'Contact Details tapped ${membersProfile?.contactcount}',
                                //     );

                                //     //As per Praveen mails 13th March 2024 below logic updated with phn_request_status
                                //     // When user is Subhasankalpam or Subhasankalpam VIP.
                                //     if ((PPSingletonClass.instance.loggedInUser!
                                //                 .memberStatus ==
                                //             '883' ||
                                //         PPSingletonClass.instance.loggedInUser!
                                //                 .memberStatus ==
                                //             '139')) {
                                //       // subhaSanKalpamUser(context);
                                //       showConfirmationAlertDialog(
                                //         context,
                                //         () => null,
                                //         AppLocalizations.of(context)
                                //             .toviewmoredetailsaboutthisprofilekindlycontactus,
                                //         AppLocalizations.of(context).ok,
                                //         AppLocalizations.of(context)
                                //             .notdisclosed,
                                //       );
                                //     } else {
                                //       if (membersProfile?.phnRequestStatus ==
                                //           4) {
                                //         if (!isActive) {
                                //           showConfirmationAlertDialog(
                                //             context,
                                //             () {
                                //               sendHoroscopePhotoContactDetailsRequest(
                                //                 'PHR',
                                //               );
                                //               isActive = true;
                                //             },
                                //             AppLocalizations.of(context)
                                //                 .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                //             AppLocalizations.of(context)
                                //                 .okcontinue,
                                //             AppLocalizations.of(context).no,
                                //           );
                                //         } else {
                                //           EasyLoading.showToast(
                                //             AppLocalizations.of(context)
                                //                 .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                //           );
                                //         }
                                //       } else if (membersProfile
                                //                   ?.phnRequestStatus ==
                                //               3 ||
                                //           membersProfile?.phnRequestStatus ==
                                //               1) {
                                //         //when user is unlock then show the contact no
                                //         if ((membersProfile?.phnRequestStatus ==
                                //                 1 ||
                                //             membersProfile?.contactcount ==
                                //                 1)) {
                                //           EasyLoading.showToast(
                                //             (membersProfile!
                                //                     .locationInfo?.mobileno) ??
                                //                 AppLocalizations.of(context)
                                //                     .notdisclosed,
                                //           );
                                //         } else {
                                //           if (int.parse(
                                //                   loggedInUser?.memberStatus ??
                                //                       '0') >
                                //               0) {
                                //             debugPrint('Paid User');
                                //             if (PPSingletonClass()
                                //                     .loggedInUser
                                //                     ?.isIdProofVerified ==
                                //                 'Y') {
                                //               showConfirmationAlertDialog(
                                //                 context,
                                //                 () =>
                                //                     letsdecreaseCountForView(),
                                //                 AppLocalizations.of(context)
                                //                     .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                //                 AppLocalizations.of(context)
                                //                     .okcontinue,
                                //                 AppLocalizations.of(context).no,
                                //               );
                                //               Text(
                                //                 membersProfile!.locationInfo
                                //                         ?.mobileno ??
                                //                     '',
                                //                 style: Theme.of(context)
                                //                     .textTheme
                                //                     .titleMedium
                                //                     ?.copyWith(
                                //                       color: Colors.black,
                                //                       fontWeight:
                                //                           FontWeight.normal,
                                //                     ),
                                //               );
                                //             } else {
                                //               showConfirmationAlertDialog(
                                //                 context,
                                //                 () => null,
                                //                 AppLocalizations.of(context)
                                //                     .pleasewaitwhileourteamevaluateyouridproof,
                                //                 AppLocalizations.of(context).ok,
                                //                 '',
                                //               );
                                //             }
                                //           } else {
                                //             debugPrint('Free User');
                                //             debugPrint(
                                //                 'He is free user lets redirect to packages');
                                //             Navigator.of(context).push(
                                //               MaterialPageRoute<void>(
                                //                 builder:
                                //                     (BuildContext context) =>
                                //                         const PackagesScreen(),
                                //               ),
                                //             );
                                //           }
                                //         }
                                //       } else if (phnRequestStatus == 2) {
                                //         EasyLoading.showToast(
                                //           AppLocalizations.of(context)
                                //               .yourequestalreadysentpleasewaitforacceptance,
                                //         );
                                //       } else if (phnRequestStatus == 0) {
                                //         EasyLoading.showToast(AppLocalizations
                                //                 .of(context)
                                //             .tounlockthisprofilekindlyupgradeyourmembership);
                                //       }
                                //     }
                                //     // if (membersProfile?.contactDetailsRequestStatus !=
                                //     //     2) {
                                //     //   if (int.parse(
                                //     //           loggedInUser?.memberStatus ?? '0') >
                                //     //       0) {
                                //     //     debugPrint('Paid User');
                                //     //     if (PPSingletonClass()
                                //     //             .loggedInUser
                                //     //             ?.isIdProofVerified ==
                                //     //         'Y') {
                                //     //       showConfirmationAlertDialog(
                                //     //         context,
                                //     //         () =>
                                //     //             sendHoroscopePhotoContactDetailsRequest(
                                //     //           'PHR',
                                //     //         ),
                                //     //         AppLocalizations.of(context)
                                //     //             .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                //     //         AppLocalizations.of(context).okcontinue,
                                //     //         AppLocalizations.of(context).no,
                                //     //       );
                                //     //     } else {
                                //     //       showConfirmationAlertDialog(
                                //     //         context,
                                //     //         () => null,
                                //     //         AppLocalizations.of(context)
                                //     //             .pleasewaitwhileourteamevaluateyouridproof,
                                //     //         AppLocalizations.of(context).ok,
                                //     //         AppLocalizations.of(context).notdisclosed,
                                //     //       );
                                //     //     }
                                //     //   } else {
                                //     //     debugPrint('Free User');
                                //     //     debugPrint(
                                //     //         'He is free user lets redirect to packages');
                                //     //     Navigator.of(context).push(
                                //     //       MaterialPageRoute<void>(
                                //     //         builder: (BuildContext context) =>
                                //     //             const PackagesScreen(),
                                //     //       ),
                                //     //     );
                                //     //   }
                                //     // } else {
                                //     //   EasyLoading.showInfo(AppLocalizations.of(
                                //     //           context)
                                //     //       .youarealreadyunlockedthecontactdetails);
                                //     // }
                                //   },
                                //   titleColor: Colors.black,
                                //   borderColor: appThemeYellowBgColor,
                                //   bgColor: appThemeYellowBgColor,
                                //   buttonIcon: Icon(
                                //     Icons.phone,
                                //     color: appThemeMerunColor,
                                //     size: 20.0,
                                //   ),
                                // ),
                                // Contact Details
                                buildIconButton(context,
                                    icon: Icons.phone,
                                    // lottieAsset: "assets/lottie/call.json",
                                    color: Colors.green,
                                    label: AppLocalizations.of(context)
                                        .contactdetails, onTap: () {
                                  {
                                    debugPrint(
                                      'Contact Details tapped ${membersProfile?.contactcount}',
                                    );

                                    //As per Praveen mails 13th March 2024 below logic updated with phn_request_status
                                    // When user is Subhasankalpam or Subhasankalpam VIP.
                                    if ((PPSingletonClass.instance.loggedInUser!
                                                .memberStatus ==
                                            '883' ||
                                        PPSingletonClass.instance.loggedInUser!
                                                .memberStatus ==
                                            '139')) {
                                      // subhaSanKalpamUser(context);
                                      showConfirmationAlertDialog(
                                          context,
                                          () {},
                                          AppLocalizations.of(context)
                                              .toviewmoredetailsaboutthisprofilekindlycontactus,
                                          AppLocalizations.of(context).ok,
                                          ''
                                          // AppLocalizations.of(context)
                                          //     .notdisclosed,
                                          );
                                    } else {
                                      if (int.parse(
                                              loggedInUser?.memberStatus ??
                                                  '0') >
                                          0) {
                                        if (membersProfile?.phnRequestStatus ==
                                            4) {
                                          if (!isActive) {
                                            showConfirmationAlertDialog(
                                              context,
                                              () {
                                                sendHoroscopePhotoContactDetailsRequest(
                                                  'PHR',
                                                );
                                                isActive = true;
                                              },
                                              AppLocalizations.of(context)
                                                  .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                              AppLocalizations.of(context)
                                                  .okcontinue,
                                              AppLocalizations.of(context).no,
                                            );
                                          } else {
                                            EasyLoading.showToast(
                                              AppLocalizations.of(context)
                                                  .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                            );
                                          }
                                        } else if (membersProfile
                                                    ?.phnRequestStatus ==
                                                3 ||
                                            membersProfile?.phnRequestStatus ==
                                                1) {
                                          //when user is unlock then show the contact no
                                          if ((membersProfile
                                                      ?.phnRequestStatus ==
                                                  1 ||
                                              membersProfile?.contactcount ==
                                                  1)) {
                                            EasyLoading.showToast(
                                              (membersProfile!.locationInfo
                                                      ?.mobileno) ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                            );
                                          } else {
                                            if (int.parse(loggedInUser
                                                        ?.memberStatus ??
                                                    '0') >
                                                0) {
                                              debugPrint('Paid User');
                                              if (PPSingletonClass()
                                                      .loggedInUser
                                                      ?.isIdProofVerified ==
                                                  'Y') {
                                                showConfirmationAlertDialog(
                                                  context,
                                                  () =>
                                                      letsdecreaseCountForView(),
                                                  AppLocalizations.of(context)
                                                      .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                  AppLocalizations.of(context)
                                                      .okcontinue,
                                                  AppLocalizations.of(context)
                                                      .no,
                                                );
                                                Text(
                                                  membersProfile!.locationInfo
                                                          ?.mobileno ??
                                                      '',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                );
                                              } else {
                                                showConfirmationAlertDialog(
                                                  context,
                                                  () {},
                                                  AppLocalizations.of(context)
                                                      .pleasewaitwhileourteamevaluateyouridproof,
                                                  AppLocalizations.of(context)
                                                      .ok,
                                                  '',
                                                );
                                              }
                                            } else {
                                              debugPrint('Free User');
                                              debugPrint(
                                                  'He is free user lets redirect to packages');
                                              Navigator.of(context).push(
                                                MaterialPageRoute<void>(
                                                  builder: (BuildContext
                                                          context) =>
                                                      const PackagesScreen(),
                                                ),
                                              );
                                            }
                                          }
                                        } else if (phnRequestStatus == 2) {
                                          EasyLoading.showToast(
                                            AppLocalizations.of(context)
                                                .yourequestalreadysentpleasewaitforacceptance,
                                          );
                                        } else if (phnRequestStatus == 0) {
                                          EasyLoading.showToast(AppLocalizations
                                                  .of(context)
                                              .tounlockthisprofilekindlyupgradeyourmembership);
                                        }
                                      } else {
                                        EasyLoading.showToast(AppLocalizations
                                                .of(context)
                                            .tounlockthisprofilekindlyupgradeyourmembership);
                                      }
                                      // if (membersProfile?.contactDetailsRequestStatus !=
                                      //     2) {
                                      //   if (int.parse(
                                      //           loggedInUser?.memberStatus ?? '0') >
                                      //       0) {
                                      //     debugPrint('Paid User');
                                      //     if (PPSingletonClass()
                                      //             .loggedInUser
                                      //             ?.isIdProofVerified ==
                                      //         'Y') {
                                      //       showConfirmationAlertDialog(
                                      //         context,
                                      //         () =>
                                      //             sendHoroscopePhotoContactDetailsRequest(
                                      //           'PHR',
                                      //         ),
                                      //         AppLocalizations.of(context)
                                      //             .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                      //         AppLocalizations.of(context).okcontinue,
                                      //         AppLocalizations.of(context).no,
                                      //       );
                                      //     } else {
                                      //       showConfirmationAlertDialog(
                                      //         context,
                                      //         () => null,
                                      //         AppLocalizations.of(context)
                                      //             .pleasewaitwhileourteamevaluateyouridproof,
                                      //         AppLocalizations.of(context).ok,
                                      //         AppLocalizations.of(context).notdisclosed,
                                      //       );
                                      //     }
                                      //   } else {
                                      //     debugPrint('Free User');
                                      //     debugPrint(
                                      //         'He is free user lets redirect to packages');
                                      //     Navigator.of(context).push(
                                      //       MaterialPageRoute<void>(
                                      //         builder: (BuildContext context) =>
                                      //             const PackagesScreen(),
                                      //       ),
                                      //     );
                                      //   }
                                      // } else {
                                      //   EasyLoading.showInfo(AppLocalizations.of(
                                      //           context)
                                      //       .youarealreadyunlockedthecontactdetails);
                                      // }
                                    }
                                  }
                                }),

                                SizedBox(width: 10),
                                buildIconButton(
                                  context,
                                  // asset: 'assets/accountheart.png',
                                  icon: Icons.contact_page_outlined,
                                  // lottieAsset: "assets/lottie/ei.json",
                                  color: appThemeYellowBgColor,
                                  label: AppLocalizations.of(context)
                                      .expressinterest,
                                  onTap: () async {
                                    String? raw = PPSingletonClass()
                                        .loggedInUser
                                        ?.datecreated;
                                    int rawTimestamp =
                                        int.tryParse(raw ?? '0') ?? 0;

                                    debugPrint(
                                        "Parsed registration timestamp: $rawTimestamp");
                                    debugPrint(
                                        "Eligibility check: ${isUserEligibleForUnlimitedInterest(rawTimestamp)}");

                                    if (hasSentExpressInterest ||
                                        expressInRequestStatus == 2) {
                                      EasyLoading.showToast(
                                        AppLocalizations.of(context)
                                            .youalreadyexpressedyourinteresttothisprofilepleasewaitforacceptance,
                                      );
                                      return;
                                    }

                                    if (!isUserEligibleForUnlimitedInterest(
                                            rawTimestamp) &&
                                        canSendexpressInRequest == 0) {
                                      EasyLoading.showToast(
                                        AppLocalizations.of(context)
                                            .youhavereachedyourlimitforsendingtheexpressinterestskindlyupgradetosendmoreinterests,
                                      );
                                      return;
                                    }

                                    final result = await showDialog<bool>(
                                      context: context,
                                      builder: (context) {
                                        return ExpressInterestPopup(
                                          fromProfileId: PPSingletonClass()
                                                  .loggedInUser
                                                  ?.profileId ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                          fromRegId: PPSingletonClass()
                                                  .loggedInUser
                                                  ?.registerId ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                          toProfileId: membersProfile
                                                  ?.basicInfo?.profileid ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                          toRegId: membersProfile
                                                  ?.basicInfo?.regid ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                        );
                                      },
                                    );

                                    if (result == true) {
                                      setState(() {
                                        hasSentExpressInterest = true;
                                        expressInRequestStatus = 2;
                                      });
                                      debugPrint("Set local flag to true");
                                    }
                                  },
                                ),
                                SizedBox(width: 10),
                                // Favourite
                                buildIconButton(
                                  context,
                                  icon: Icons.favorite_border,
                                  color: appThemeMerunColor,
                                  // lottieAsset: 'assets/lottie/heart.json',
                                  label: AppLocalizations.of(context).favourite,
                                  onTap: () {
                                    debugPrint('Favourite button tapped');
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AddToFavPopup(
                                          fromRegId: PPSingletonClass()
                                                  .loggedInUser
                                                  ?.registerId ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                          toRegId: membersProfile
                                                  ?.basicInfo?.regid ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                        );
                                      },
                                    );
                                  },
                                ),
                                SizedBox(width: 10),
                                // Personalized Messages
                                // buildIconButton(
                                //   context,
                                //   icon: FontAwesomeIcons.solidComments,
                                //   // lottieAsset: "assets/lottie/personlizemessages.json",
                                //   isFontAwesome: true,
                                //   color: appThemeMerunColor,
                                //   label: AppLocalizations.of(context)
                                //       .personalizedmessages,
                                //   onTap: () {
                                //     debugPrint('Personalized Messages tapped');
                                //     if (int.parse(
                                //             loggedInUser?.memberStatus ?? '0') >
                                //         0) {
                                //       debugPrint('Paid User');
                                //       if (expressInRequestStatus == 1) {
                                //         scaffoldKey.currentState!
                                //             .showBottomSheet(
                                //           (context) => Container(
                                //             padding: const EdgeInsets.all(12.0),
                                //             height: MediaQuery.of(context)
                                //                     .size
                                //                     .height *
                                //                 0.5,
                                //             child: MemberChatWidget(
                                //                 profileData: membersProfile!),
                                //           ),
                                //         );
                                //       } else {
                                //         EasyLoading.showToast(AppLocalizations
                                //                 .of(context)
                                //             .forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst);
                                //       }
                                //     } else {
                                //       EasyLoading.showToast(AppLocalizations.of(
                                //               context)
                                //           .tounlockthisprofilekindlyupgradeyourmembership);
                                //     }
                                //   },
                                // ),
                                // SizedBox(width: 10),
                                buildIconButtont(
                                  context,
                                  asset: 'assets/horoscope.png',
                                  // lottieAsset: "assets/lottie/horoscope.json",
                                  // color: appThemeMerunColor,
                                  label: AppLocalizations.of(context).horoscope,
                                  onTap: () {
                                    debugPrint('Horoscope tapped');
                                    if (int.parse(
                                            loggedInUser?.memberStatus ?? '0') >
                                        0) {
                                      if (membersProfile
                                              ?.horoscopeRequestStatus ==
                                          0) {
                                        if (!horoScope) {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return popup(onYesPressed: () {
                                                sendHoroscopePhotoContactDetailsRequest(
                                                    'HR');
                                              });
                                            },
                                          );
                                          horoScope = true;
                                        } else {
                                          EasyLoading.showSuccess(AppLocalizations
                                                  .of(context)
                                              .yourequestalreadysentpleasewaitforacceptance);
                                        }
                                      } else if (membersProfile
                                              ?.horoscopeRequestStatus ==
                                          1) {
                                        EasyLoading.showSuccess(AppLocalizations
                                                .of(context)
                                            .yourequestalreadysentpleasewaitforacceptance);
                                      } else if (membersProfile
                                              ?.horoscopeRequestStatus ==
                                          3) {
                                        if (membersProfile?.horoInfo == '' ||
                                            membersProfile?.horoInfo == null) {
                                          EasyLoading.showInfo(
                                              AppLocalizations.of(context)
                                                  .horoscopenotavailable);
                                        } else {
                                          showImageViewer(
                                            context,
                                            Image.network(
                                              membersProfile?.horoInfo ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              headers: {
                                                "referer": ApiConstants.referVal
                                              },
                                            ).image,
                                            swipeDismissible: true,
                                            doubleTapZoomable: true,
                                          );
                                        }
                                      }
                                    } else {
                                      EasyLoading.showToast(AppLocalizations.of(
                                              context)
                                          .tounlockthisprofilekindlyupgradeyourmembership);
                                    }
                                  },
                                ),
                                SizedBox(width: 10),

                                // Horoscope
                                // buildIconButton(
                                //   context,
                                //   asset: 'assets/zodiacwheelhd.png',
                                //   // lottieAsset: "assets/lottie/horoscope.json",
                                //   color: appThemeMerunColor,
                                //   label: AppLocalizations.of(context).horoscope,
                                //   onTap: () {
                                //     debugPrint('Horoscope tapped');
                                //     if (int.parse(
                                //             loggedInUser?.memberStatus ?? '0') >
                                //         0) {
                                //       if (membersProfile
                                //               ?.horoscopeRequestStatus ==
                                //           0) {
                                //         if (!horoScope) {
                                //           showDialog(
                                //             context: context,
                                //             builder: (context) {
                                //               return popup(onYesPressed: () {
                                //                 sendHoroscopePhotoContactDetailsRequest(
                                //                     'HR');
                                //               });
                                //             },
                                //           );
                                //           horoScope = true;
                                //         } else {
                                //           EasyLoading.showSuccess(AppLocalizations
                                //                   .of(context)
                                //               .yourequestalreadysentpleasewaitforacceptance);
                                //         }
                                //       } else if (membersProfile
                                //               ?.horoscopeRequestStatus ==
                                //           1) {
                                //         EasyLoading.showSuccess(AppLocalizations
                                //                 .of(context)
                                //             .yourequestalreadysentpleasewaitforacceptance);
                                //       } else if (membersProfile
                                //               ?.horoscopeRequestStatus ==
                                //           3) {
                                //         if (membersProfile?.horoInfo == '' ||
                                //             membersProfile?.horoInfo == null) {
                                //           EasyLoading.showInfo(
                                //               AppLocalizations.of(context)
                                //                   .horoscopenotavailable);
                                //         } else {
                                //           showImageViewer(
                                //             context,
                                //             Image.network(
                                //               membersProfile?.horoInfo ??
                                //                   AppLocalizations.of(context)
                                //                       .notdisclosed,
                                //               headers: {
                                //                 "referer": ApiConstants.referVal
                                //               },
                                //             ).image,
                                //             swipeDismissible: true,
                                //             doubleTapZoomable: true,
                                //           );
                                //         }
                                //       }
                                //     } else {
                                //       EasyLoading.showToast(AppLocalizations.of(
                                //               context)
                                //           .tounlockthisprofilekindlyupgradeyourmembership);
                                //     }
                                //   },
                                // ),
                                // SizedBox(width: 10),
                                // Request/Download Photo
                                buildIconButton(
                                  context,
                                  // asset: 'assets/pictureicon.png',
                                  // icon: Icons.photo_camera,
                                  icon: Icons.download,
                                  // lottieAsset: "assets/lottie/rp.json",
                                  color: Colors.blue,
                                  label: membersProfile?.photoRequestStatus == 3
                                      ? AppLocalizations.of(context)
                                          .downloadphoto
                                      : AppLocalizations.of(context)
                                          .requestphoto,
                                  onTap: () {
                                    debugPrint('Request Photo tapped');
                                    if (int.parse(
                                            loggedInUser?.memberStatus ?? '0') >
                                        0) {
                                      if (membersProfile?.photoRequestStatus ==
                                          3) {
                                        showImageViewer(
                                          context,
                                          Image.network(
                                            profileImagesList.first,
                                            headers: {
                                              "referer": ApiConstants.referVal
                                            },
                                          ).image,
                                          swipeDismissible: true,
                                          doubleTapZoomable: true,
                                        );
                                      } else if (membersProfile
                                              ?.photoRequestStatus ==
                                          2) {
                                        debugPrint(
                                            'Already photo request accepted');
                                      } else {
                                        if (membersProfile
                                                ?.photoRequestStatus ==
                                            1) {
                                          EasyLoading.showToast(AppLocalizations
                                                  .of(context)
                                              .youalreadsendphotorequesttothisprofilepleasewaitforacceptance);
                                        } else {
                                          if (!requestPhoto) {
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return popup(onYesPressed: () {
                                                  sendHoroscopePhotoContactDetailsRequest(
                                                      'PP');
                                                  requestPhoto = true;
                                                  setState(() {});
                                                });
                                              },
                                            );
                                          } else {
                                            EasyLoading.showToast(AppLocalizations
                                                    .of(context)
                                                .youalreadsendphotorequesttothisprofilepleasewaitforacceptance);
                                          }
                                        }
                                      }
                                    } else {
                                      EasyLoading.showToast(AppLocalizations.of(
                                              context)
                                          .tounlockthisprofilekindlyupgradeyourmembership);
                                    }
                                  },
                                ),
                                SizedBox(width: 10),
                                // Share
                                buildIconButton(
                                  context,
                                  icon: Icons.share,
                                  // lottieAsset: "assets/lottie/telegram.json",
                                  color: appThemeMerunColor,
                                  label: AppLocalizations.of(context)
                                      .forwardorshare,
                                  onTap: () {
                                    debugPrint('Forward/Share tapped');
                                    Share.share(
                                        '${AppLocalizations.of(context).checkoutthisprofilefromeenadupellipandiriprofileid} ${membersProfile?.basicInfo?.profileid}');
                                  },
                                ),
                                SizedBox(width: 10),
                                SizedBox(
                                  // height: 56.0,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      //Block
                                      buildIconButton(
                                        label:
                                            AppLocalizations.of(context).block,
                                        context,
                                        icon: Icons.block,
                                        color: HexColor('F60B0B'),
                                        onTap: () {
                                          debugPrint('Tapped on block');
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return BlockUserPopup(
                                                fromRegId: PPSingletonClass()
                                                        .loggedInUser
                                                        ?.registerId ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                toRegId: membersProfile
                                                        ?.basicInfo?.regid ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      // PPCTextButton(
                                      //   titleText: AppLocalizations.of(context).block,
                                      //   onClick: () {
                                      //     debugPrint('Tapped on block');
                                      //     showDialog(
                                      //       context: context,
                                      //       builder: (context) {
                                      //         return BlockUserPopup(
                                      //           fromRegId: PPSingletonClass()
                                      //                   .loggedInUser
                                      //                   ?.registerId ??
                                      //               AppLocalizations.of(context)
                                      //                   .notdisclosed,
                                      //           toRegId: membersProfile?.basicInfo?.regid ??
                                      //               AppLocalizations.of(context)
                                      //                   .notdisclosed,
                                      //         );
                                      //       },
                                      //     );
                                      //   },
                                      //   titleColor: Colors.white,
                                      //   borderColor: HexColor('F60B0B'),
                                      //   bgColor: HexColor('F60B0B'),
                                      // ),

                                      SizedBox(width: 10),
                                      //Ignore
                                      buildIconButton(
                                        label:
                                            AppLocalizations.of(context).ignore,
                                        context,
                                        icon: Icons.cancel,
                                        color: HexColor('F60B0B'),
                                        onTap: () {
                                          debugPrint('Tapped on ignore');
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return IgnoreUserPopup(
                                                fromRegId: PPSingletonClass()
                                                        .loggedInUser
                                                        ?.registerId ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                toRegId: membersProfile
                                                        ?.basicInfo?.regid ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      // PPCTextButton(
                                      //   titleText: AppLocalizations.of(context).ignore,
                                      //   onClick: () {
                                      //     debugPrint('Tapped on ignore');
                                      //     showDialog(
                                      //       context: context,
                                      //       builder: (context) {
                                      //         return IgnoreUserPopup(
                                      //           fromRegId: PPSingletonClass()
                                      //                   .loggedInUser
                                      //                   ?.registerId ??
                                      //               AppLocalizations.of(context)
                                      //                   .notdisclosed,
                                      //           toRegId: membersProfile?.basicInfo?.regid ??
                                      //               AppLocalizations.of(context)
                                      //                   .notdisclosed,
                                      //         );
                                      //       },
                                      //     );
                                      //   },
                                      //   titleColor: Colors.white,
                                      //   borderColor: HexColor('F60B0B'),
                                      //   bgColor: HexColor('F60B0B'),
                                      // ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // SizedBox(
                    //   height: 56.0,
                    //   child: ListView(
                    //     scrollDirection: Axis.horizontal,
                    //     children: [
                    //       //favourite
                    //       PPleadingIconTextButton(
                    //         titleText: AppLocalizations.of(context).favourite,
                    //         onClick: () {
                    //           debugPrint('Favourite btn tapped');
                    //           showDialog(
                    //             context: context,
                    //             builder: (context) {
                    //               return AddToFavPopup(
                    //                 fromRegId: PPSingletonClass()
                    //                         .loggedInUser
                    //                         ?.registerId ??
                    //                     AppLocalizations.of(context)
                    //                         .notdisclosed,
                    //                 toRegId: membersProfile?.basicInfo?.regid ??
                    //                     AppLocalizations.of(context)
                    //                         .notdisclosed,
                    //               );
                    //             },
                    //           );
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: Icon(
                    //           Icons.favorite,
                    //           size: 20.0,
                    //           color: appThemeMerunColor,
                    //         ),
                    //       ),

                    //       //express intereat

                    //       PPleadingIconTextButton(
                    //         titleText:
                    //             AppLocalizations.of(context).expressinterest,
                    //         onClick: () async {
                    //           // Fetch datecreated as String? from model
                    //           String? raw =
                    //               PPSingletonClass().loggedInUser?.datecreated;

                    //           // Safely parse the string to int (timestamp in seconds)
                    //           int rawTimestamp = int.tryParse(raw ?? '0') ?? 0;

                    //           print(
                    //               "Parsed registration timestamp: $rawTimestamp");
                    //           print(
                    //               "tttttttttttttttttttttttttttttttttttttttttttttttttttt================================${isUserEligibleForUnlimitedInterest(rawTimestamp)}");

                    //           if (hasSentExpressInterest ||
                    //               expressInRequestStatus == 2) {
                    //             EasyLoading.showToast(
                    //               AppLocalizations.of(context)
                    //                   .youalreadyexpressedyourinteresttothisprofilepleasewaitforacceptance,
                    //             );
                    //             return;
                    //           }
                    //           print(
                    //               "tttttttttttttttttttttttttttttttttttttttttttttttttttt================================${isUserEligibleForUnlimitedInterest(rawTimestamp)}");
                    //           if (!isUserEligibleForUnlimitedInterest(
                    //                   rawTimestamp) &&
                    //               canSendexpressInRequest == 0) {
                    //             EasyLoading.showToast(
                    //               AppLocalizations.of(context)
                    //                   .youhavereachedyourlimitforsendingtheexpressinterestskindlyupgradetosendmoreinterests,
                    //             );
                    //             return;
                    //           }

                    //           final result = await showDialog<bool>(
                    //             context: context,
                    //             builder: (context) {
                    //               return ExpressInterestPopup(
                    //                 fromProfileId: PPSingletonClass()
                    //                         .loggedInUser
                    //                         ?.profileId ??
                    //                     AppLocalizations.of(context)
                    //                         .notdisclosed,
                    //                 fromRegId: PPSingletonClass()
                    //                         .loggedInUser
                    //                         ?.registerId ??
                    //                     AppLocalizations.of(context)
                    //                         .notdisclosed,
                    //                 toProfileId:
                    //                     membersProfile?.basicInfo?.profileid ??
                    //                         AppLocalizations.of(context)
                    //                             .notdisclosed,
                    //                 toRegId: membersProfile?.basicInfo?.regid ??
                    //                     AppLocalizations.of(context)
                    //                         .notdisclosed,
                    //               );
                    //             },
                    //           );

                    //           if (result == true) {
                    //             setState(() {
                    //               hasSentExpressInterest = true;
                    //               expressInRequestStatus = 2;
                    //             });
                    //             print("Set local flag to true");
                    //           }
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: const ImageIcon(
                    //           AssetImage(
                    //             'assets/accountheart.png',
                    //           ),
                    //           size: 20.0,
                    //         ),
                    //       ), //personalised messages

                    //       PPleadingIconTextButton(
                    //         titleText: AppLocalizations.of(context)
                    //             .personalizedmessages,
                    //         onClick: () {
                    //           debugPrint('Personalized Messages tapped');
                    //           // As per praveens email 13th March 2024 only express interest accepted users can only send messages each other
                    //           // if (expressInRequestStatus == 1) {
                    //           //   scaffoldKey.currentState!.showBottomSheet(
                    //           //     (context) => Container(
                    //           //       padding: const EdgeInsets.all(12.0),
                    //           //       // decoration:
                    //           //       //     BoxDecoration(color: HexColor('FFF8E4')),
                    //           //       height: MediaQuery.of(context).size.height *
                    //           //           0.5,
                    //           //       child: MemberChatWidget(
                    //           //         profileData: membersProfile!,
                    //           //       ),
                    //           //     ),
                    //           //   );

                    //           if (int.parse(loggedInUser?.memberStatus ?? '0') >
                    //               0) {
                    //             debugPrint('Paid User');
                    //             if (expressInRequestStatus == 1) {
                    //               scaffoldKey.currentState!.showBottomSheet(
                    //                 (context) => Container(
                    //                   padding: const EdgeInsets.all(12.0),
                    //                   // decoration:
                    //                   //     BoxDecoration(color: HexColor('FFF8E4')),
                    //                   height:
                    //                       MediaQuery.of(context).size.height *
                    //                           0.5,
                    //                   child: MemberChatWidget(
                    //                     profileData: membersProfile!,
                    //                   ),
                    //                 ),
                    //               );
                    //             } else {
                    //               debugPrint(
                    //                 'Express Interest Status is not accepted so can not send perosnal message',
                    //               );
                    //               EasyLoading.showToast(
                    //                 AppLocalizations.of(context)
                    //                     .forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst,
                    //               );
                    //             }
                    //           } else {
                    //             debugPrint('Free User');
                    //             debugPrint(
                    //                 'He is free user lets redirect to packages');
                    //             // Navigator.of(context).push(
                    //             //   MaterialPageRoute<void>(
                    //             //     builder: (BuildContext context) =>
                    //             //         const PackagesScreen(),
                    //             //   ),
                    //             // );
                    //             EasyLoading.showToast(AppLocalizations.of(
                    //                     context)
                    //                 .tounlockthisprofilekindlyupgradeyourmembership);
                    //           }
                    //           // } else {
                    //           //   debugPrint(
                    //           //     'Express Interest Status is not accepted so can not send perosnal message',
                    //           //   );
                    //           //   EasyLoading.showToast(
                    //           //     AppLocalizations.of(context)
                    //           //         .forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst,
                    //           //   );
                    //           // }
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: FaIcon(
                    //           FontAwesomeIcons.solidComments,
                    //           color: appThemeMerunColor,
                    //           size: 20.0,
                    //         ),
                    //       ),
                    //       //horoscope
                    //       PPleadingIconTextButton(
                    //         titleText: AppLocalizations.of(context).horoscope,
                    //         onClick: () {
                    //           debugPrint('Horoscope tapped');
                    //           if (int.parse(loggedInUser?.memberStatus ?? '0') >
                    //               0) {
                    //             if (membersProfile?.horoscopeRequestStatus ==
                    //                 0) {
                    //               if (!horoScope) {
                    //                 showDialog(
                    //                   context: context,
                    //                   builder: (context) {
                    //                     return popup(
                    //                       onYesPressed: () {
                    //                         sendHoroscopePhotoContactDetailsRequest(
                    //                             'HR'); // Specific action
                    //                       },
                    //                     );
                    //                   },
                    //                 );
                    //                 horoScope = true;
                    //               } else {
                    //                 EasyLoading.showSuccess(AppLocalizations.of(
                    //                         context)
                    //                     .yourequestalreadysentpleasewaitforacceptance);
                    //               }

                    //               // sendHoroscopePhotoContactDetailsRequest('HR');
                    //             } else if (membersProfile
                    //                     ?.horoscopeRequestStatus ==
                    //                 1) {
                    //               EasyLoading.showSuccess(AppLocalizations.of(
                    //                       context)
                    //                   .yourequestalreadysentpleasewaitforacceptance);
                    //             } else if (membersProfile
                    //                     ?.horoscopeRequestStatus ==
                    //                 3) {
                    //               debugPrint('Already request accepted');
                    //               // showImageViewer(
                    //               //   context,
                    //               //   Image.network(
                    //               //     membersProfile?.horoInfo ?? AppLocalizations.of(context).notdisclosed,
                    //               //     headers: {"referer": ApiConstants.referVal},
                    //               //   ).image,
                    //               //   swipeDismissible: true,
                    //               //   doubleTapZoomable: true,
                    //               // );
                    //               debugPrint(
                    //                   "**************************${membersProfile?.horoInfo == null}");
                    //               if (membersProfile?.horoInfo == '' ||
                    //                   membersProfile?.horoInfo == null) {
                    //                 EasyLoading.showInfo(
                    //                     AppLocalizations.of(context)
                    //                         .horoscopenotavailable);
                    //               } else {
                    //                 showImageViewer(
                    //                   context,
                    //                   Image.network(
                    //                     membersProfile?.horoInfo ??
                    //                         AppLocalizations.of(context)
                    //                             .notdisclosed,
                    //                     headers: {
                    //                       "referer": ApiConstants.referVal
                    //                     },
                    //                   ).image,
                    //                   swipeDismissible: true,
                    //                   doubleTapZoomable: true,
                    //                 );
                    //               }
                    //             }
                    //           } else {
                    //             EasyLoading.showToast(AppLocalizations.of(
                    //                     context)
                    //                 .tounlockthisprofilekindlyupgradeyourmembership);
                    //           }
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: const ImageIcon(
                    //           AssetImage(
                    //             'assets/zodiacicon.png', //assets/accountheart.png
                    //           ),
                    //           size: 20.0,
                    //         ),
                    //       ),
                    //       //Request Photo

                    //       PPleadingIconTextButton(
                    //         titleText: membersProfile?.photoRequestStatus == 3
                    //             ? AppLocalizations.of(context).downloadphoto
                    //             : AppLocalizations.of(context).requestphoto,
                    //         onClick: () {
                    //           debugPrint('Request Photo tapped');
                    //           if (int.parse(loggedInUser?.memberStatus ?? '0') >
                    //               0) {
                    //             if (membersProfile?.photoRequestStatus == 3) {
                    //               showImageViewer(
                    //                 context,
                    //                 Image.network(
                    //                   profileImagesList.first,
                    //                   headers: {
                    //                     "referer": ApiConstants.referVal
                    //                   },
                    //                 ).image,
                    //                 swipeDismissible: true,
                    //                 doubleTapZoomable: true,
                    //               );
                    //             } else if (membersProfile?.photoRequestStatus ==
                    //                 2) {
                    //               debugPrint('Already photo request accepted');
                    //             } else {
                    //               if (membersProfile?.photoRequestStatus == 1) {
                    //                 EasyLoading.showToast(
                    //                   AppLocalizations.of(context)
                    //                       .youalreadsendphotorequesttothisprofilepleasewaitforacceptance,
                    //                 );
                    //               } else {
                    //                 if (!requestPhoto) {
                    //                   showDialog(
                    //                     context: context,
                    //                     builder: (context) {
                    //                       return popup(
                    //                         onYesPressed: () {
                    //                           sendHoroscopePhotoContactDetailsRequest(
                    //                               'PP');
                    //                           setState(() {
                    //                             requestPhoto =
                    //                                 true; // Update the variable
                    //                           });
                    //                         },
                    //                       );
                    //                     },
                    //                   );
                    //                 } else {
                    //                   EasyLoading.showToast(
                    //                     AppLocalizations.of(context)
                    //                         .youalreadsendphotorequesttothisprofilepleasewaitforacceptance,
                    //                   );
                    //                 }
                    //               }
                    //               // showDialog(
                    //               //   context: context,
                    //               //   builder: (context) {
                    //               //     return popup(
                    //               //       onYesPressed: () {
                    //               //         sendHoroscopePhotoContactDetailsRequest(
                    //               //             'PP'); // Specific action
                    //               //       },
                    //               //     );
                    //               //   },
                    //               // );

                    //               //sendHoroscopePhotoContactDetailsRequest('PP');
                    //             }
                    //           } else {
                    //             EasyLoading.showToast(AppLocalizations.of(
                    //                     context)
                    //                 .tounlockthisprofilekindlyupgradeyourmembership);
                    //           }
                    //           // if (int.parse(loggedInUser?.memberStatus ?? '0') >
                    //           //     0) {
                    //           //   debugPrint('Paid User');
                    //           //   sendHoroscopePhotoContactDetailsRequest('PP');
                    //           // } else {
                    //           //   debugPrint('Free User');
                    //           //   EasyLoading.showInfo(
                    //           //       AppLocalizations.of(context)
                    //           //           .upgradetopaidmembership);
                    //           // }
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: const ImageIcon(
                    //           AssetImage(
                    //             'assets/pictureicon.png', //assets/accountheart.png
                    //           ),
                    //           size: 20.0,
                    //         ),
                    //       ),
                    //       //Contact details
                    //       PPleadingIconTextButton(
                    //         titleText:
                    //             AppLocalizations.of(context).contactdetails,
                    //         onClick: () {
                    //           debugPrint(
                    //             'Contact Details tapped ${membersProfile?.contactcount}',
                    //           );

                    //           //As per Praveen mails 13th March 2024 below logic updated with phn_request_status
                    //           // When user is Subhasankalpam or Subhasankalpam VIP.
                    //           if ((PPSingletonClass.instance.loggedInUser!
                    //                       .memberStatus ==
                    //                   '883' ||
                    //               PPSingletonClass.instance.loggedInUser!
                    //                       .memberStatus ==
                    //                   '139')) {
                    //             // subhaSanKalpamUser(context);
                    //             showConfirmationAlertDialog(
                    //               context,
                    //               () => null,
                    //               AppLocalizations.of(context)
                    //                   .toviewmoredetailsaboutthisprofilekindlycontactus,
                    //               AppLocalizations.of(context).ok,
                    //               AppLocalizations.of(context).notdisclosed,
                    //             );
                    //           } else {
                    //             if (membersProfile?.phnRequestStatus == 4) {
                    //               if (!isActive) {
                    //                 showConfirmationAlertDialog(
                    //                   context,
                    //                   () {
                    //                     sendHoroscopePhotoContactDetailsRequest(
                    //                       'PHR',
                    //                     );
                    //                     isActive = true;
                    //                   },
                    //                   AppLocalizations.of(context)
                    //                       .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                    //                   AppLocalizations.of(context).okcontinue,
                    //                   AppLocalizations.of(context).no,
                    //                 );
                    //               } else {
                    //                 EasyLoading.showToast(
                    //                   AppLocalizations.of(context)
                    //                       .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                    //                 );
                    //               }
                    //             } else if (membersProfile?.phnRequestStatus ==
                    //                     3 ||
                    //                 membersProfile?.phnRequestStatus == 1) {
                    //               //when user is unlock then show the contact no
                    //               if ((membersProfile?.phnRequestStatus == 1 ||
                    //                   membersProfile?.contactcount == 1)) {
                    //                 EasyLoading.showToast(
                    //                   (membersProfile!
                    //                           .locationInfo?.mobileno) ??
                    //                       AppLocalizations.of(context)
                    //                           .notdisclosed,
                    //                 );
                    //               } else {
                    //                 if (int.parse(
                    //                         loggedInUser?.memberStatus ?? '0') >
                    //                     0) {
                    //                   debugPrint('Paid User');
                    //                   if (PPSingletonClass()
                    //                           .loggedInUser
                    //                           ?.isIdProofVerified ==
                    //                       'Y') {
                    //                     showConfirmationAlertDialog(
                    //                       context,
                    //                       () => letsdecreaseCountForView(),
                    //                       AppLocalizations.of(context)
                    //                           .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                    //                       AppLocalizations.of(context)
                    //                           .okcontinue,
                    //                       AppLocalizations.of(context).no,
                    //                     );
                    //                     Text(
                    //                       membersProfile!
                    //                               .locationInfo?.mobileno ??
                    //                           '',
                    //                       style: Theme.of(context)
                    //                           .textTheme
                    //                           .titleMedium
                    //                           ?.copyWith(
                    //                             color: Colors.black,
                    //                             fontWeight: FontWeight.normal,
                    //                           ),
                    //                     );
                    //                   } else {
                    //                     showConfirmationAlertDialog(
                    //                       context,
                    //                       () => null,
                    //                       AppLocalizations.of(context)
                    //                           .pleasewaitwhileourteamevaluateyouridproof,
                    //                       AppLocalizations.of(context).ok,
                    //                       '',
                    //                     );
                    //                   }
                    //                 } else {
                    //                   debugPrint('Free User');
                    //                   debugPrint(
                    //                       'He is free user lets redirect to packages');
                    //                   Navigator.of(context).push(
                    //                     MaterialPageRoute<void>(
                    //                       builder: (BuildContext context) =>
                    //                           const PackagesScreen(),
                    //                     ),
                    //                   );
                    //                 }
                    //               }
                    //             } else if (phnRequestStatus == 2) {
                    //               EasyLoading.showToast(
                    //                 AppLocalizations.of(context)
                    //                     .yourequestalreadysentpleasewaitforacceptance,
                    //               );
                    //             } else if (phnRequestStatus == 0) {
                    //               EasyLoading.showToast(AppLocalizations.of(
                    //                       context)
                    //                   .tounlockthisprofilekindlyupgradeyourmembership);
                    //             }
                    //           }
                    //           // if (membersProfile?.contactDetailsRequestStatus !=
                    //           //     2) {
                    //           //   if (int.parse(
                    //           //           loggedInUser?.memberStatus ?? '0') >
                    //           //       0) {
                    //           //     debugPrint('Paid User');
                    //           //     if (PPSingletonClass()
                    //           //             .loggedInUser
                    //           //             ?.isIdProofVerified ==
                    //           //         'Y') {
                    //           //       showConfirmationAlertDialog(
                    //           //         context,
                    //           //         () =>
                    //           //             sendHoroscopePhotoContactDetailsRequest(
                    //           //           'PHR',
                    //           //         ),
                    //           //         AppLocalizations.of(context)
                    //           //             .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                    //           //         AppLocalizations.of(context).okcontinue,
                    //           //         AppLocalizations.of(context).no,
                    //           //       );
                    //           //     } else {
                    //           //       showConfirmationAlertDialog(
                    //           //         context,
                    //           //         () => null,
                    //           //         AppLocalizations.of(context)
                    //           //             .pleasewaitwhileourteamevaluateyouridproof,
                    //           //         AppLocalizations.of(context).ok,
                    //           //         AppLocalizations.of(context).notdisclosed,
                    //           //       );
                    //           //     }
                    //           //   } else {
                    //           //     debugPrint('Free User');
                    //           //     debugPrint(
                    //           //         'He is free user lets redirect to packages');
                    //           //     Navigator.of(context).push(
                    //           //       MaterialPageRoute<void>(
                    //           //         builder: (BuildContext context) =>
                    //           //             const PackagesScreen(),
                    //           //       ),
                    //           //     );
                    //           //   }
                    //           // } else {
                    //           //   EasyLoading.showInfo(AppLocalizations.of(
                    //           //           context)
                    //           //       .youarealreadyunlockedthecontactdetails);
                    //           // }
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: Icon(
                    //           Icons.phone,
                    //           color: appThemeMerunColor,
                    //           size: 20.0,
                    //         ),
                    //       ),

                    //       PPleadingIconTextButton(
                    //         titleText:
                    //             AppLocalizations.of(context).forwardorshare,
                    //         onClick: () {
                    //           debugPrint('Forward/Share tapped');
                    //           Share.share(
                    //             '${AppLocalizations.of(context).checkoutthisprofilefromeenadupellipandiriprofileid} ${membersProfile?.basicInfo?.profileid}',
                    //           );
                    //         },
                    //         titleColor: Colors.black,
                    //         borderColor: appThemeYellowBgColor,
                    //         bgColor: appThemeYellowBgColor,
                    //         buttonIcon: Icon(
                    //           Icons.share,
                    //           color: appThemeMerunColor,
                    //           size: 20.0,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),

                    //  SizedBox(
                    //     height: 56.0,
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         //Block
                    //         PPCTextButton(
                    //           titleText: AppLocalizations.of(context).block,
                    //           onClick: () {
                    //             debugPrint('Tapped on block');
                    //             showDialog(
                    //               context: context,
                    //               builder: (context) {
                    //                 return BlockUserPopup(
                    //                   fromRegId: PPSingletonClass()
                    //                           .loggedInUser
                    //                           ?.registerId ??
                    //                       AppLocalizations.of(context)
                    //                           .notdisclosed,
                    //                   toRegId: membersProfile?.basicInfo?.regid ??
                    //                       AppLocalizations.of(context)
                    //                           .notdisclosed,
                    //                 );
                    //               },
                    //             );
                    //           },
                    //           titleColor: Colors.white,
                    //           borderColor: HexColor('F60B0B'),
                    //           bgColor: HexColor('F60B0B'),
                    //         ),
                    //         //Ignore
                    //         PPCTextButton(
                    //           titleText: AppLocalizations.of(context).ignore,
                    //           onClick: () {
                    //             debugPrint('Tapped on ignore');
                    //             showDialog(
                    //               context: context,
                    //               builder: (context) {
                    //                 return IgnoreUserPopup(
                    //                   fromRegId: PPSingletonClass()
                    //                           .loggedInUser
                    //                           ?.registerId ??
                    //                       AppLocalizations.of(context)
                    //                           .notdisclosed,
                    //                   toRegId: membersProfile?.basicInfo?.regid ??
                    //                       AppLocalizations.of(context)
                    //                           .notdisclosed,
                    //                 );
                    //               },
                    //             );
                    //           },
                    //           titleColor: Colors.white,
                    //           borderColor: HexColor('F60B0B'),
                    //           bgColor: HexColor('F60B0B'),
                    //         ),
                    //       ],
                    //     ),
                    //   ),

                    //About Me
                    PPCTextButton(
                      titleText: AppLocalizations.of(context).aboutme,
                      onClick: null,
                      titleColor: Colors.black,
                      borderColor: HexColor('A4C639'),
                      bgColor: HexColor('A4C639'),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              width: 2,
                              color: Colors
                                  .black26, // Set border when aboutMe is not null or empty
                            ),
                            borderRadius: BorderRadius.circular(10)),
                        height: (membersProfile!.basicInfo?.aboutMe == null ||
                                membersProfile!.basicInfo?.aboutMe == "")
                            ? 40
                            : 90,
                        width: double.infinity,
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              membersProfile!.basicInfo?.aboutMe == null
                                  ? AppLocalizations.of(context)
                                      .nodataavailablee
                                  : "${membersProfile!.basicInfo?.aboutMe == "" ? AppLocalizations.of(context).nodataavailablee : membersProfile!.basicInfo?.aboutMe}",
                              textAlign: membersProfile!.basicInfo?.aboutMe ==
                                          null ||
                                      membersProfile!.basicInfo?.aboutMe == ""
                                  ? TextAlign.center
                                  : TextAlign.justify,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    //Basic Information
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6.0,
                        horizontal: 6.0,
                      ),
                      margin: const EdgeInsets.symmetric(
                        vertical: 0.0,
                        horizontal: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: HexColor('A4C639'),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context).basicinformation,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Table(
                        defaultVerticalAlignment:
                            TableCellVerticalAlignment.middle,
                        columnWidths: const {
                          0: FlexColumnWidth(3),
                          1: FlexColumnWidth(4),
                        },
                        children: [
                          (int.parse(loggedInUser?.memberStatus ?? '0') > 0)
                              ? TableRow(
                                  decoration: BoxDecoration(
                                    color: HexColor('F3F1F1'),
                                  ),
                                  //Name
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile!.basicInfo?.name ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                  ],
                                )
                              : TableRow(
                                  // decoration: BoxDecoration(
                                  //   color: HexColor('F3F1F1'),
                                  // ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).profileid,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  membersProfile!.basicInfo?.profileid ??
                                      AppLocalizations.of(context).notdisclosed,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).religion,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  membersProfile!.socioInfo?.religionName ??
                                      AppLocalizations.of(context).notdisclosed,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          //Caste field we added
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).caste,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.socioInfo?.casteName
                                              ?.replaceAll("NULL", '')
                                              .trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.socioInfo?.casteName
                                              ?.trim() ??
                                          AppLocalizations.of(context)
                                              .notdisclosed,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          (membersProfile!.socioInfo?.religionName != "Hindu")
                              ? TableRow(
                                  decoration: BoxDecoration(
                                    color: HexColor('F3F1F1'),
                                  ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile!.socioInfo?.religionName ==
                                                "Muslim"
                                            ? AppLocalizations.of(context)
                                                .subsect
                                            : AppLocalizations.of(context)
                                                .denomination,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile!
                                                    .socioInfo?.religionName ==
                                                "Muslim"
                                            ? (membersProfile!
                                                        .socioInfo?.subcaste
                                                        ?.replaceAll("NULL", '')
                                                        .trim()
                                                        .isEmpty ??
                                                    true)
                                                ? AppLocalizations.of(context)
                                                    .notdisclosed
                                                : membersProfile!
                                                        .socioInfo?.subcaste
                                                        ?.trim() ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed
                                            : (membersProfile!.socioInfo?.deno
                                                        ?.replaceAll("NULL", '')
                                                        .trim()
                                                        .isEmpty ??
                                                    true)
                                                ? AppLocalizations.of(context)
                                                    .notdisclosed
                                                : membersProfile!
                                                        .socioInfo?.deno
                                                        ?.trim() ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                  ],
                                )
                              : const TableRow(
                                  children: [
                                    Text(''),
                                    Text(''),
                                  ],
                                ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).registeredby,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    (membersProfile!.basicInfo?.registeredby
                                                ?.replaceAll("NULL", '')
                                                .trim()
                                                .isEmpty ??
                                            true)
                                        ? AppLocalizations.of(context)
                                            .notdisclosed
                                        : membersProfile!
                                                .basicInfo?.registeredby
                                                ?.trim() ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  )),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).mobilenumber,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),

                              // When user is Subhasankalpam or Subhasankalpam VIP
                              (PPSingletonClass.instance.loggedInUser!
                                              .memberStatus ==
                                          '883' ||
                                      PPSingletonClass.instance.loggedInUser!
                                              .memberStatus ==
                                          '139')
                                  ? PPleadingIconTextButton(
                                      titleText:
                                          AppLocalizations.of(context).unlock,
                                      onClick: () {
                                        debugPrint(
                                            'phone no unlock tapped phnRequestStatus == 3');
                                        showConfirmationAlertDialog(
                                            context,
                                            () {},
                                            AppLocalizations.of(context)
                                                .toviewmoredetailsaboutthisprofilekindlycontactus,
                                            AppLocalizations.of(context).ok,
                                            '');
                                      },
                                      titleColor: Colors.white,
                                      borderColor: appThemeMerunColor,
                                      bgColor: appThemeMerunColor,
                                      buttonIcon: const Icon(
                                        Icons.lock,
                                        color: Colors.white,
                                        size: 16.0,
                                      ),
                                    )

                                  // If phnRequestStatus == 1 or 3
                                  : (membersProfile?.phnRequestStatus == 1 ||
                                          membersProfile?.phnRequestStatus == 3)
                                      ? ((membersProfile?.phnRequestStatus ==
                                                  1 ||
                                              membersProfile?.contactcount == 1)
                                          ? Text(
                                              membersProfile!
                                                      .locationInfo?.mobileno ??
                                                  '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            )
                                          : Row(
                                              children: [
                                                PPleadingIconTextButton(
                                                  titleText:
                                                      AppLocalizations.of(
                                                              context)
                                                          .unlock,
                                                  onClick: () {
                                                    debugPrint(
                                                        'phone no unlock tapped phnRequestStatus == 3');

                                                    if (int.parse(loggedInUser
                                                                ?.memberStatus ??
                                                            '0') >
                                                        0) {
                                                      // ✅ Paid User
                                                      debugPrint('Paid User');
                                                      if (PPSingletonClass()
                                                              .loggedInUser
                                                              ?.isIdProofVerified ==
                                                          'Y') {
                                                        showConfirmationAlertDialog(
                                                          context,
                                                          () =>
                                                              letsdecreaseCountForView(),
                                                          AppLocalizations.of(
                                                                  context)
                                                              .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                          AppLocalizations.of(
                                                                  context)
                                                              .okcontinue,
                                                          AppLocalizations.of(
                                                                  context)
                                                              .no,
                                                        );
                                                      } else {
                                                        showConfirmationAlertDialog(
                                                          context,
                                                          () {},
                                                          AppLocalizations.of(
                                                                  context)
                                                              .pleasewaitwhileourteamevaluateyouridproof,
                                                          AppLocalizations.of(
                                                                  context)
                                                              .ok,
                                                          '',
                                                        );
                                                      }
                                                    }
                                                    // ✅ Free user but has refer count > 1
                                                    // else if ((planInfo
                                                    //             ?.presentCount ??
                                                    //         0) >
                                                    //     1) {
                                                    //   debugPrint(
                                                    //       'Free User with Refer Count > 1');
                                                    //   // if (PPSingletonClass()
                                                    //   //         .loggedInUser
                                                    //   //         ?.isIdProofVerified ==
                                                    //   //     'Y') {
                                                    //   //   showConfirmationAlertDialog(
                                                    //   //     context,
                                                    //   //     () => letsdecreaseCountForView(),
                                                    //   //     AppLocalizations.of(context)
                                                    //   //         .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                    //   //     AppLocalizations.of(context).okcontinue,
                                                    //   //     AppLocalizations.of(context).no,
                                                    //   //   );
                                                    //   // } else {
                                                    //   //   showConfirmationAlertDialog(
                                                    //   //     context,
                                                    //   //     () => null,
                                                    //   //     AppLocalizations.of(context)
                                                    //   //         .pleasewaitwhileourteamevaluateyouridproof,
                                                    //   //     AppLocalizations.of(context).ok,
                                                    //   //     '',
                                                    //   //   );
                                                    //   // }
                                                    //   if (PPSingletonClass()
                                                    //           .loggedInUser
                                                    //           ?.isIdProofVerified ==
                                                    //       'Y') {
                                                    //     if (phnRequestStatus == 2) {
                                                    //       EasyLoading.showToast(
                                                    //         AppLocalizations.of(
                                                    //                 context)
                                                    //             .yourequestalreadysentpleasewaitforacceptance,
                                                    //       );
                                                    //     } else {
                                                    //       if (!isActive) {
                                                    //         if (phnRequestStatus ==
                                                    //             4) {
                                                    //           showConfirmationAlertDialog(
                                                    //             context,
                                                    //             () {
                                                    //               sendHoroscopePhotoContactDetailsRequest(
                                                    //                   'PHR');

                                                    //               isActive = true;
                                                    //             },
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .okcontinue,
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .no,
                                                    //           );
                                                    //         }
                                                    //       } else {
                                                    //         EasyLoading.showToast(
                                                    //           AppLocalizations.of(
                                                    //                   context)
                                                    //               .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                                    //         );
                                                    //       }
                                                    //     }
                                                    //   } else {
                                                    //     showConfirmationAlertDialog(
                                                    //       context,
                                                    //       () {},
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .pleasewaitwhileourteamevaluateyouridproof,
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .ok,
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .notdisclosed,
                                                    //     );
                                                    //   }
                                                    // }
                                                    // // ✅ Free user but has refer count > 1
                                                    // else if ((planInfo
                                                    //             ?.presentCount ??
                                                    //         0) >
                                                    //     1) {
                                                    //   debugPrint(
                                                    //       'Free User with Refer Count > 1');
                                                    //   // if (PPSingletonClass()
                                                    //   //         .loggedInUser
                                                    //   //         ?.isIdProofVerified ==
                                                    //   //     'Y') {
                                                    //   //   showConfirmationAlertDialog(
                                                    //   //     context,
                                                    //   //     () => letsdecreaseCountForView(),
                                                    //   //     AppLocalizations.of(context)
                                                    //   //         .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                    //   //     AppLocalizations.of(context).okcontinue,
                                                    //   //     AppLocalizations.of(context).no,
                                                    //   //   );
                                                    //   // } else {
                                                    //   //   showConfirmationAlertDialog(
                                                    //   //     context,
                                                    //   //     () => null,
                                                    //   //     AppLocalizations.of(context)
                                                    //   //         .pleasewaitwhileourteamevaluateyouridproof,
                                                    //   //     AppLocalizations.of(context).ok,
                                                    //   //     '',
                                                    //   //   );
                                                    //   // }
                                                    //   if (PPSingletonClass()
                                                    //           .loggedInUser
                                                    //           ?.isIdProofVerified ==
                                                    //       'Y') {
                                                    //     if (phnRequestStatus == 2) {
                                                    //       EasyLoading.showToast(
                                                    //         AppLocalizations.of(
                                                    //                 context)
                                                    //             .yourequestalreadysentpleasewaitforacceptance,
                                                    //       );
                                                    //     } else {
                                                    //       if (!isActive) {
                                                    //         if (phnRequestStatus ==
                                                    //             4) {
                                                    //           showConfirmationAlertDialog(
                                                    //             context,
                                                    //             () {
                                                    //               sendHoroscopePhotoContactDetailsRequest(
                                                    //                   'PHR');

                                                    //               isActive = true;
                                                    //             },
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .okcontinue,
                                                    //             AppLocalizations.of(
                                                    //                     context)
                                                    //                 .no,
                                                    //           );
                                                    //         }
                                                    //       } else {
                                                    //         EasyLoading.showToast(
                                                    //           AppLocalizations.of(
                                                    //                   context)
                                                    //               .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                                    //         );
                                                    //       }
                                                    //     }
                                                    //   } else {
                                                    //     showConfirmationAlertDialog(
                                                    //       context,
                                                    //       () {},
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .pleasewaitwhileourteamevaluateyouridproof,
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .ok,
                                                    //       AppLocalizations.of(
                                                    //               context)
                                                    //           .notdisclosed,
                                                    //     );
                                                    //   }
                                                    // }
                                                    // ❌ Free user without refer benefit
                                                    else {
                                                      debugPrint('Free User');
                                                      debugPrint(
                                                          'Redirecting to packages');
                                                      // Navigator.of(context).push(
                                                      //   MaterialPageRoute<void>(
                                                      //     builder: (BuildContext
                                                      //             context) =>
                                                      //         const PackagesScreen(),
                                                      //   ),
                                                      // );
                                                      checkValidationFreeOrPaidWithDacumentVarification(
                                                          context);
                                                    }
                                                  },
                                                  titleColor: Colors.white,
                                                  borderColor:
                                                      appThemeMerunColor,
                                                  bgColor: appThemeMerunColor,
                                                  buttonIcon: const Icon(
                                                    Icons.lock,
                                                    color: Colors.white,
                                                    size: 16.0,
                                                  ),
                                                ),
                                              ],
                                            ))

                                      // Default: Blur the mobile number until unlock
                                      : Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Stack(
                                            children: [
                                              ImageFiltered(
                                                imageFilter: ImageFilter.blur(
                                                    sigmaX: 5, sigmaY: 5),
                                                child: Text(
                                                  membersProfile!.locationInfo
                                                          ?.mobileno ??
                                                      AppLocalizations.of(
                                                              context)
                                                          .notdisclosed,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                ),
                                              ),
                                              PPleadingIconTextButton(
                                                titleText:
                                                    AppLocalizations.of(context)
                                                        .unlock,
                                                onClick: () {
                                                  debugPrint(
                                                      'phone no unlock tapped');

                                                  if (int.parse(loggedInUser
                                                              ?.memberStatus ??
                                                          '0') >
                                                      0) {
                                                    // ✅ Paid User
                                                    debugPrint('Paid User');
                                                    if (PPSingletonClass()
                                                            .loggedInUser
                                                            ?.isIdProofVerified ==
                                                        'Y') {
                                                      if (phnRequestStatus ==
                                                          2) {
                                                        EasyLoading.showToast(
                                                          AppLocalizations.of(
                                                                  context)
                                                              .yourequestalreadysentpleasewaitforacceptance,
                                                        );
                                                      } else {
                                                        if (!isActive) {
                                                          if (phnRequestStatus ==
                                                              4) {
                                                            showConfirmationAlertDialog(
                                                              context,
                                                              () {
                                                                sendHoroscopePhotoContactDetailsRequest(
                                                                    'PHR');
                                                                isActive = true;
                                                              },
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .okcontinue,
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .no,
                                                            );
                                                            // letsdecreaseCountForView();
                                                          }
                                                        } else {
                                                          EasyLoading.showToast(
                                                            AppLocalizations.of(
                                                                    context)
                                                                .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                                          );
                                                        }
                                                      }
                                                    } else {
                                                      showConfirmationAlertDialog(
                                                        context,
                                                        () {},
                                                        AppLocalizations.of(
                                                                context)
                                                            .pleasewaitwhileourteamevaluateyouridproof,
                                                        AppLocalizations.of(
                                                                context)
                                                            .ok,
                                                        AppLocalizations.of(
                                                                context)
                                                            .notdisclosed,
                                                      );
                                                    }
                                                  }

                                                  // ✅ Free user but has refer count > 1
                                                  else if ((planInfo
                                                              ?.presentCount ??
                                                          0) >=
                                                      1) {
                                                    debugPrint(
                                                        'Free User with Refer Count > 1');
                                                    if (PPSingletonClass()
                                                            .loggedInUser
                                                            ?.isIdProofVerified ==
                                                        'Y') {
                                                      if (phnRequestStatus ==
                                                          2) {
                                                        EasyLoading.showToast(
                                                          AppLocalizations.of(
                                                                  context)
                                                              .yourequestalreadysentpleasewaitforacceptance,
                                                        );
                                                      } else {
                                                        if (!isActive) {
                                                          if (phnRequestStatus ==
                                                              4) {
                                                            showConfirmationAlertDialog(
                                                              context,
                                                              () {
                                                                sendHoroscopePhotoContactDetailsRequest(
                                                                    'PHR');
                                                                isActive = true;
                                                              },
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .okcontinue,
                                                              AppLocalizations.of(
                                                                      context)
                                                                  .no,
                                                            );
                                                            //letsdecreaseCountForView();
                                                          }
                                                        } else {
                                                          EasyLoading.showToast(
                                                            AppLocalizations.of(
                                                                    context)
                                                                .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                                                          );
                                                        }
                                                      }
                                                    } else {
                                                      showConfirmationAlertDialog(
                                                        context,
                                                        () {},
                                                        AppLocalizations.of(
                                                                context)
                                                            .pleasewaitwhileourteamevaluateyouridproof,
                                                        AppLocalizations.of(
                                                                context)
                                                            .ok,
                                                        AppLocalizations.of(
                                                                context)
                                                            .notdisclosed,
                                                      );
                                                    }
                                                  }
                                                  // ❌ Free user without refer benefit
                                                  else {
                                                    print(
                                                        'Free User Check========${planInfo?.presentCount}');
                                                    debugPrint(
                                                        'Free User yyyy');
                                                    debugPrint(
                                                        'Redirecting to packages');
                                                    checkValidationFreeOrPaidWithDacumentVarification(
                                                        context);
                                                  }
                                                },
                                                titleColor: Colors.white,
                                                borderColor: appThemeMerunColor,
                                                bgColor: appThemeMerunColor,
                                                buttonIcon: const Icon(
                                                  Icons.lock,
                                                  color: Colors.white,
                                                  size: 16.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                            ],
                          ),
                          // TableRow(
                          //   decoration: BoxDecoration(
                          //     color: HexColor('F3F1F1'),
                          //   ),
                          //   children: [
                          //     Padding(
                          //       padding: const EdgeInsets.all(4.0),
                          //       child: Text(
                          //         AppLocalizations.of(context).mobilenumber,
                          //         style: Theme.of(context)
                          //             .textTheme
                          //             .titleMedium
                          //             ?.copyWith(
                          //               color: Colors.black,
                          //               fontWeight: FontWeight.normal,
                          //             ),
                          //       ),
                          //     ),
                          //     // When user is Subhasankalpam or Subhasankalpam VIP.

                          //     (PPSingletonClass.instance.loggedInUser!
                          //                     .memberStatus ==
                          //                 '883' ||
                          //             PPSingletonClass.instance.loggedInUser!
                          //                     .memberStatus ==
                          //                 '139')
                          //         ? PPleadingIconTextButton(
                          //             titleText:
                          //                 AppLocalizations.of(context).unlock,
                          //             onClick: () {
                          //               debugPrint(
                          //                 'phone no unlock tapped phnRequestStatus == 3',
                          //               );
                          //               showConfirmationAlertDialog(
                          //                 context,
                          //                 () {},
                          //                 AppLocalizations.of(context)
                          //                     .toviewmoredetailsaboutthisprofilekindlycontactus,
                          //                 AppLocalizations.of(context).ok,
                          //                 AppLocalizations.of(context)
                          //                     .notdisclosed,
                          //               );
                          //             },
                          //             titleColor: Colors.white,
                          //             borderColor: appThemeMerunColor,
                          //             bgColor: appThemeMerunColor,
                          //             buttonIcon: const Icon(
                          //               Icons.lock,
                          //               color: Colors.white,
                          //               size: 16.0,
                          //             ),
                          //           )
                          //         // Thise is for normal user
                          //         // : (widget.action == "5")
                          //         //     ? Text(
                          //         //         membersProfile!
                          //         //                 .locationInfo?.mobileno ??
                          //         //             AppLocalizations.of(context)
                          //         //                 .notdisclosed,
                          //         //       )
                          //         : (membersProfile?.phnRequestStatus == 1 ||
                          //                 membersProfile?.phnRequestStatus == 3)
                          //             ? ((membersProfile?.phnRequestStatus ==
                          //                         1 ||
                          //                     membersProfile?.contactcount == 1)
                          //                 ? Text(
                          //                     membersProfile!
                          //                             .locationInfo?.mobileno ??
                          //                         '',
                          //                     style: Theme.of(context)
                          //                         .textTheme
                          //                         .titleMedium
                          //                         ?.copyWith(
                          //                           color: Colors.black,
                          //                           fontWeight:
                          //                               FontWeight.normal,
                          //                         ),
                          //                   )
                          //                 : PPleadingIconTextButton(
                          //                     titleText:
                          //                         AppLocalizations.of(context)
                          //                             .unlock,
                          //                     onClick: () {
                          //                       debugPrint(
                          //                         'phone no unlock tapped phnRequestStatus == 3',
                          //                       );

                          //                       if (int.parse(loggedInUser
                          //                                   ?.memberStatus ??
                          //                               '0') >
                          //                           0) {
                          //                         debugPrint('Paid User');
                          //                         if (PPSingletonClass()
                          //                                 .loggedInUser
                          //                                 ?.isIdProofVerified ==
                          //                             'Y') {
                          //                           showConfirmationAlertDialog(
                          //                             context,
                          //                             () =>
                          //                                 letsdecreaseCountForView(),
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .okcontinue,
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .no,
                          //                           );
                          //                           Text(
                          //                             membersProfile!
                          //                                     .locationInfo
                          //                                     ?.mobileno ??
                          //                                 '',
                          //                             style: Theme.of(context)
                          //                                 .textTheme
                          //                                 .titleMedium
                          //                                 ?.copyWith(
                          //                                   color: Colors.black,
                          //                                   fontWeight:
                          //                                       FontWeight
                          //                                           .normal,
                          //                                 ),
                          //                           );
                          //                         } else {
                          //                           showConfirmationAlertDialog(
                          //                             context,
                          //                             () {},
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .pleasewaitwhileourteamevaluateyouridproof,
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .ok,
                          //                             '',
                          //                           );
                          //                         }
                          //                       } else {
                          //                         debugPrint('Free User');
                          //                         debugPrint(
                          //                             'He is free user lets redirect to packages');
                          //                         Navigator.of(context).push(
                          //                           MaterialPageRoute<void>(
                          //                             builder: (BuildContext
                          //                                     context) =>
                          //                                 const PackagesScreen(),
                          //                           ),
                          //                         );
                          //                       }
                          //                     },
                          //                     titleColor: Colors.white,
                          //                     borderColor: appThemeMerunColor,
                          //                     bgColor: appThemeMerunColor,
                          //                     buttonIcon: const Icon(
                          //                       Icons.lock,
                          //                       color: Colors.white,
                          //                       size: 16.0,
                          //                     ),
                          //                   ))
                          //             //?
                          //             //(
                          //             // (membersProfile
                          //             //               ?.phnRequestStatus ==
                          //             //           1 ||
                          //             //       membersProfile
                          //             //               ?.contactcount ==
                          //             //           1)
                          //             // ?
                          //             // Text(
                          //             //     membersProfile!
                          //             //             .locationInfo?.mobileno ??
                          //             //         AppLocalizations.of(context)
                          //             //             .notdisclosed,
                          //             //     style: Theme.of(context)
                          //             //         .textTheme
                          //             //         .titleMedium
                          //             //         ?.copyWith(
                          //             //           color: Colors.black,
                          //             //           fontWeight:
                          //             //               FontWeight.normal,
                          //             //         ),
                          //             //   )

                          //             // PPleadingIconTextButton(
                          //             //     titleText:
                          //             //         AppLocalizations.of(
                          //             //                 context)
                          //             //             .unlock,
                          //             //     onClick: () {
                          //             //       debugPrint(
                          //             //         'phone no unlock tapped phnRequestStatus == 3',
                          //             //       );

                          //             //       if (int.parse(loggedInUser
                          //             //                   ?.memberStatus ??
                          //             //               '0') >
                          //             //           0) {
                          //             //         debugPrint('Paid User');
                          //             //         if (PPSingletonClass()
                          //             //                 .loggedInUser
                          //             //                 ?.isIdProofVerified ==
                          //             //             'Y') {
                          //             //           showConfirmationAlertDialog(
                          //             //             context,
                          //             //             () =>
                          //             //                 letsdecreaseCountForView(),
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .okcontinue,
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .no,
                          //             //           );
                          //             //           Text(
                          //             //             membersProfile!
                          //             //                     .locationInfo
                          //             //                     ?.mobileno ??
                          //             //                 AppLocalizations.of(
                          //             //                         context)
                          //             //                     .notdisclosed,
                          //             //             style:
                          //             //                 Theme.of(context)
                          //             //                     .textTheme
                          //             //                     .titleMedium
                          //             //                     ?.copyWith(
                          //             //                       color: Colors
                          //             //                           .black,
                          //             //                       fontWeight:
                          //             //                           FontWeight
                          //             //                               .normal,
                          //             //                     ),
                          //             //           );
                          //             //         } else {
                          //             //           showConfirmationAlertDialog(
                          //             //             context,
                          //             //             () => null,
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .pleasewaitwhileourteamevaluateyouridproof,
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .ok,
                          //             //             AppLocalizations.of(
                          //             //                     context)
                          //             //                 .notdisclosed,
                          //             //           );
                          //             //         }
                          //             //       } else {
                          //             //         debugPrint('Free User');
                          //             //         debugPrint(
                          //             //             'He is free user lets redirect to packages');

                          //             //         // Navigator.of(context).push(
                          //             //         //   MaterialPageRoute<void>(
                          //             //         //     builder: (BuildContext
                          //             //         //             context) =>
                          //             //         //         const PackagesScreen(),
                          //             //         //   ),
                          //             //         // );
                          //             //         checkValidationFreeOrPaidWithDacumentVarification(
                          //             //             context);
                          //             //         //sendDOBTOBEmailsDetailsRequest();
                          //             //       }
                          //             //     },
                          //             //     titleColor: Colors.white,
                          //             //     borderColor:
                          //             //         appThemeMerunColor,
                          //             //     bgColor: appThemeMerunColor,
                          //             //     buttonIcon: const Icon(
                          //             //       Icons.lock,
                          //             //       color: Colors.white,
                          //             //       size: 16.0,
                          //             //     ),
                          //             //   ))
                          //             : Padding(
                          //                 padding: const EdgeInsets.all(4.0),
                          //                 child: Stack(
                          //                   children: [
                          //                     ImageFiltered(
                          //                       imageFilter: ImageFilter.blur(
                          //                           sigmaX: 5, sigmaY: 5),
                          //                       child: Text(
                          //                         membersProfile!.locationInfo
                          //                                 ?.mobileno ??
                          //                             AppLocalizations.of(
                          //                                     context)
                          //                                 .notdisclosed,
                          //                         style: Theme.of(context)
                          //                             .textTheme
                          //                             .titleMedium
                          //                             ?.copyWith(
                          //                               color: Colors.black,
                          //                               fontWeight:
                          //                                   FontWeight.normal,
                          //                             ),
                          //                       ),
                          //                     ),
                          //                     PPleadingIconTextButton(
                          //                       titleText:
                          //                           AppLocalizations.of(context)
                          //                               .unlock,
                          //                       onClick: () {
                          //                         debugPrint(
                          //                           'phone no unlock tapped',
                          //                         );

                          //                         if (int.parse(loggedInUser
                          //                                     ?.memberStatus ??
                          //                                 '0') >
                          //                             0) {
                          //                           debugPrint('Paid User');
                          //                           if (PPSingletonClass()
                          //                                   .loggedInUser
                          //                                   ?.isIdProofVerified ==
                          //                               'Y') {
                          //                             if (phnRequestStatus ==
                          //                                 2) {
                          //                               EasyLoading.showToast(
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .yourequestalreadysentpleasewaitforacceptance,
                          //                               );
                          //                             } else {
                          //                               if (!isActive) {
                          //                                 if (phnRequestStatus ==
                          //                                     4) {
                          //                                   showConfirmationAlertDialog(
                          //                                     context,
                          //                                     () {
                          //                                       sendHoroscopePhotoContactDetailsRequest(
                          //                                           'PHR');
                          //                                       isActive = true;
                          //                                     },
                          //                                     AppLocalizations.of(
                          //                                             context)
                          //                                         .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                          //                                     AppLocalizations.of(
                          //                                             context)
                          //                                         .okcontinue,
                          //                                     AppLocalizations.of(
                          //                                             context)
                          //                                         .no,
                          //                                   );
                          //                                 }
                          //                               } else {
                          //                                 EasyLoading.showToast(
                          //                                   AppLocalizations.of(
                          //                                           context)
                          //                                       .youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance,
                          //                                 );
                          //                               }
                          //                             }
                          //                           } else {
                          //                             showConfirmationAlertDialog(
                          //                               context,
                          //                               () {},
                          //                               AppLocalizations.of(
                          //                                       context)
                          //                                   .pleasewaitwhileourteamevaluateyouridproof,
                          //                               AppLocalizations.of(
                          //                                       context)
                          //                                   .ok,
                          //                               AppLocalizations.of(
                          //                                       context)
                          //                                   .notdisclosed,
                          //                             );
                          //                           }
                          //                         } else {
                          //                           debugPrint(
                          //                               'Free User yyyy');
                          //                           debugPrint(
                          //                               'He is free user lets redirect to packages');

                          //                           if (planInfo!
                          //                                   .presentCount! >
                          //                               0) {
                          //                             debugPrint('Paid User');
                          //                             if (PPSingletonClass()
                          //                                     .loggedInUser
                          //                                     ?.isIdProofVerified ==
                          //                                 'Y') {
                          //                               showConfirmationAlertDialog(
                          //                                 context,
                          //                                 () =>
                          //                                     letsdecreaseCountForView(),
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .okcontinue,
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .no,
                          //                               );
                          //                               Text(
                          //                                 membersProfile!
                          //                                         .locationInfo
                          //                                         ?.mobileno ??
                          //                                     '',
                          //                                 style:
                          //                                     Theme.of(context)
                          //                                         .textTheme
                          //                                         .titleMedium
                          //                                         ?.copyWith(
                          //                                           color: Colors
                          //                                               .black,
                          //                                           fontWeight:
                          //                                               FontWeight
                          //                                                   .normal,
                          //                                         ),
                          //                               );
                          //                             } else {
                          //                               showConfirmationAlertDialog(
                          //                                 context,
                          //                                 () {},
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .pleasewaitwhileourteamevaluateyouridproof,
                          //                                 AppLocalizations.of(
                          //                                         context)
                          //                                     .ok,
                          //                                 '',
                          //                               );
                          //                             }
                          //                           } else {
                          //                             checkValidationFreeOrPaidWithDacumentVarification(
                          //                                 context);
                          //                           }

                          //                           //sendDOBTOBEmailsDetailsRequest();
                          //                         }
                          //                         // Navigator.of(context).push(
                          //                         //   MaterialPageRoute<void>(
                          //                         //     builder: (BuildContext
                          //                         //             context) =>
                          //                         //         const PackagesScreen(),
                          //                         //   ),
                          //                         // );
                          //                       },
                          //                       titleColor: Colors.white,
                          //                       borderColor: appThemeMerunColor,
                          //                       bgColor: appThemeMerunColor,
                          //                       buttonIcon: const Icon(
                          //                         Icons.lock,
                          //                         color: Colors.white,
                          //                         size: 16.0,
                          //                       ),
                          //                     )
                          //                   ],
                          //                 ),
                          //               ),
                          //   ],
                          // ),

                          // //Email-Id
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).emailid,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              // When user is Subhasankalpam or Subhasankalpam VIP.
                              (PPSingletonClass.instance.loggedInUser!
                                              .memberStatus ==
                                          '883' ||
                                      PPSingletonClass.instance.loggedInUser!
                                              .memberStatus ==
                                          '139')
                                  ? subhaSanKalpamUser(context)
                                  : (membersProfile?.contactcount == 1)
                                      ? Text(
                                          membersProfile!.basicInfo?.email ??
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.normal,
                                              ),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Stack(
                                            children: [
                                              ImageFiltered(
                                                imageFilter: ImageFilter.blur(
                                                    sigmaX: 5, sigmaY: 5),
                                                child: Text(
                                                  membersProfile!
                                                          .basicInfo?.email ??
                                                      AppLocalizations.of(
                                                              context)
                                                          .notdisclosed,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium
                                                      ?.copyWith(
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                ),
                                              ),
                                              PPleadingIconTextButton(
                                                titleText:
                                                    AppLocalizations.of(context)
                                                        .unlock,
                                                onClick: () {
                                                  debugPrint(
                                                      'email unlock tapped');
                                                  //Now we are displaying message same like mobile no (popup alert).
                                                  checkValidationFreeOrPaidWithDacumentVarification(
                                                      context);
                                                  //sendDOBTOBEmailsDetailsRequest();
                                                },
                                                titleColor: Colors.white,
                                                borderColor: appThemeMerunColor,
                                                bgColor: appThemeMerunColor,
                                                buttonIcon: const Icon(
                                                  Icons.lock,
                                                  color: Colors.white,
                                                  size: 16.0,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).gender,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  membersProfile!.basicInfo?.gender == "F"
                                      ? AppLocalizations.of(context).female
                                      : AppLocalizations.of(context).male,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).dateofbirth,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              // When user is Subhasankalpam or Subhasankalpam VIP.
                              // (PPSingletonClass.instance.loggedInUser!
                              //                 .memberStatus ==
                              //             '883' ||
                              //         PPSingletonClass.instance.loggedInUser!
                              //                 .memberStatus ==
                              //             '139')
                              //     ? subhaSanKalpamUser(context)
                              //     : (membersProfile?.contactcount == 1)
                              int.parse(loggedInUser!.memberStatus ?? '0') > 0
                                  ? Text(
                                      membersProfile!.basicInfo?.dob ??
                                          AppLocalizations.of(context)
                                              .notdisclosed,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Stack(
                                        children: [
                                          ImageFiltered(
                                            imageFilter: ImageFilter.blur(
                                                sigmaX: 5, sigmaY: 5),
                                            child: Text(
                                              membersProfile?.basicInfo?.dob ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ),
                                          PPleadingIconTextButton(
                                            titleText:
                                                AppLocalizations.of(context)
                                                    .unlock,
                                            onClick: () {
                                              debugPrint(
                                                'date of birth unlock tapped',
                                              );
                                              //int.parse(loggedInUser.memberStatus ??
                                              //'0') >
                                              // 0
                                              //Now we are displaying message same like mobile no (popup alert).
                                              checkValidationFreeOrPaidWithDacumentVarification(
                                                  context);
                                              //sendDOBTOBEmailsDetailsRequest();
                                            },
                                            titleColor: Colors.white,
                                            borderColor: appThemeMerunColor,
                                            bgColor: appThemeMerunColor,
                                            buttonIcon: const Icon(
                                              Icons.lock,
                                              color: Colors.white,
                                              size: 16.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).timeofbirth,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              // When user is Subhasankalpam or Subhasankalpam VIP.
                              // (PPSingletonClass.instance.loggedInUser!
                              //                 .memberStatus ==
                              //             '883' ||
                              //         PPSingletonClass.instance.loggedInUser!
                              //                 .memberStatus ==
                              //             '139')
                              //     ? subhaSanKalpamUser(context)

                              // : (membersProfile?.contactcount == 1)
                              int.parse(loggedInUser!.memberStatus ?? '0') > 0
                                  ? Text(
                                      membersProfile!.basicInfo?.tob ??
                                          AppLocalizations.of(context)
                                              .notdisclosed,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Stack(
                                        children: [
                                          ImageFiltered(
                                            imageFilter: ImageFilter.blur(
                                              sigmaX: 5,
                                              sigmaY: 5,
                                            ),
                                            child: Text(
                                              membersProfile?.basicInfo?.tob ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ),
                                          PPleadingIconTextButton(
                                            titleText:
                                                AppLocalizations.of(context)
                                                    .unlock,
                                            onClick: () {
                                              debugPrint(
                                                '${AppLocalizations.of(context).timeofbirth} unlock tapped',
                                              );
                                              //Now we are displaying message same like mobile no (popup alert).
                                              checkValidationFreeOrPaidWithDacumentVarification(
                                                  context);
                                              //sendDOBTOBEmailsDetailsRequest();
                                            },
                                            titleColor: Colors.white,
                                            borderColor: appThemeMerunColor,
                                            bgColor: appThemeMerunColor,
                                            buttonIcon: const Icon(
                                              Icons.lock,
                                              color: Colors.white,
                                              size: 16.0,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).mothertongue,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  membersProfile!.basicInfo?.mothertongue ??
                                      AppLocalizations.of(context).notdisclosed,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).canspeak,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.canSpeakLanguage
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!
                                          .basicInfo!.canSpeakLanguage!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).placeofbirth,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.placeofbirth
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.basicInfo!.placeofbirth!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).maritalstatus,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.maritialstatus
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!
                                          .basicInfo!.maritialstatus!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              //When user is unmarried then thise filed it is showing empty
                              membersProfile!.basicInfo?.maritialstatus !=
                                      "unmarried"
                                  ? Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .havechildren,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ))
                                  : const SizedBox(),
                              membersProfile!.basicInfo?.maritialstatus !=
                                      "unmarried"
                                  ? Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile!
                                                .basicInfo?.childstatus ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    )
                                  : const SizedBox()
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).height,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.height
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.basicInfo!.height!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).weight,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.weight
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.basicInfo!.weight!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).complexion,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.complextion
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.basicInfo!.complextion!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).physicalstatus,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  membersProfile!.basicInfo?.physicalstatus ==
                                          'N'
                                      ? AppLocalizations.of(context).normal
                                      : (membersProfile!.basicInfo
                                                  ?.aboutphysicalstatus
                                                  ?.trim()
                                                  .isNotEmpty ??
                                              false
                                          ? membersProfile!
                                              .basicInfo!.aboutphysicalstatus!
                                          : AppLocalizations.of(context)
                                              .notdisclosed),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          TableRow(
                            decoration: BoxDecoration(
                              color: HexColor('F3F1F1'),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).bodytype,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  (membersProfile!.basicInfo?.bodytype
                                              ?.trim()
                                              .isEmpty ??
                                          true)
                                      ? AppLocalizations.of(context)
                                          .notdisclosed
                                      : membersProfile!.basicInfo!.bodytype!
                                          .trim(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  AppLocalizations.of(context).bloodgroup,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ),
                              Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    // (membersProfile!.basicInfo?.bloodgroup
                                    //             ?.trim()
                                    //             .isEmpty ??
                                    //         true)
                                    //     ? AppLocalizations.of(context)
                                    //         .notdisclosed
                                    //     :
                                    membersProfile!.basicInfo?.bloodgroup !=
                                            'Don'
                                        ? membersProfile!.basicInfo?.bloodgroup
                                                ?.trim() ??
                                            AppLocalizations.of(context)
                                                .notdisclosed
                                        : AppLocalizations.of(context).dontknow,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    (fullViewRequestStatus == 1)
                        ? Column(
                            children: [
                              ExpansionTile(
                                title: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 90, right: 90),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Container(
                                      height: 40,
                                      width: 1,
                                      color: appThemeMerunColor,
                                      child: Center(
                                        child: Text(
                                          AppLocalizations.of(context)
                                              .viewfullprofile,
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                            fontSize: 14.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6.0,
                                      horizontal: 6.0,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 0.0,
                                      horizontal: 6.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: HexColor('A4C639'),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .socioreligiousinformation,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Table(
                                      defaultVerticalAlignment:
                                          TableCellVerticalAlignment.middle,
                                      columnWidths: const {
                                        0: FlexColumnWidth(3),
                                        1: FlexColumnWidth(4),
                                      },
                                      children: [
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .religion,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!.socioInfo
                                                            ?.religionName
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!.socioInfo!
                                                        .religionName!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .caste,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!.socioInfo
                                                            ?.casteName
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!
                                                        .socioInfo!.casteName!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .subcaste,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!
                                                            .socioInfo?.subcaste
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!
                                                        .socioInfo!.subcaste!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .star,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!.socioInfo?.star
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!
                                                        .socioInfo!.star!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .gothramgotra,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              (membersProfile!
                                                          .socioInfo?.gothram
                                                          ?.trim()
                                                          .isEmpty ??
                                                      true)
                                                  ? AppLocalizations.of(context)
                                                      .notdisclosed
                                                  : membersProfile!
                                                      .socioInfo!.gothram!
                                                      .trim(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .rasizodiacsignmoonsign,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              (membersProfile!.socioInfo?.raasi
                                                          ?.trim()
                                                          .isEmpty ??
                                                      true)
                                                  ? AppLocalizations.of(context)
                                                      .notdisclosed
                                                  : membersProfile!
                                                      .socioInfo!.raasi!
                                                      .trim(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .familytype,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!.socioInfo
                                                            ?.familyType
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!
                                                        .socioInfo!.familyType!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .familymembers,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              (membersProfile!.socioInfo
                                                          ?.familyMembers
                                                          ?.trim()
                                                          .isEmpty ??
                                                      true)
                                                  ? AppLocalizations.of(context)
                                                      .notdisclosed
                                                  : membersProfile!
                                                      .socioInfo!.familyMembers!
                                                      .trim(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .familyhometown,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              (membersProfile!.socioInfo
                                                          ?.familyHometown
                                                          ?.trim()
                                                          .isEmpty ??
                                                      true)
                                                  ? AppLocalizations.of(context)
                                                      .notdisclosed
                                                  : membersProfile!.socioInfo!
                                                      .familyHometown!
                                                      .trim(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .familycurrentliving,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                (membersProfile!.socioInfo
                                                            ?.familyLivingcity
                                                            ?.trim()
                                                            .isEmpty ??
                                                        true)
                                                    ? AppLocalizations.of(
                                                            context)
                                                        .notdisclosed
                                                    : membersProfile!.socioInfo!
                                                        .familyLivingcity!
                                                        .trim(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .fathername,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.fatherName ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .fathersoccupation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.fatherOccupation ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .mothername,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.motherName ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .mothersoccupation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.motherOccupation ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                '${AppLocalizations.of(context).brothers} ${AppLocalizations.of(context).unmarried}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.familyBrothersUnmarried ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                '${AppLocalizations.of(context).brothers} ${AppLocalizations.of(context).married}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.familyBrothersMarried ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                '${AppLocalizations.of(context).sisters} ${AppLocalizations.of(context).unmarried}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.familySistersUnmarried ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                '${AppLocalizations.of(context).sisters} ${AppLocalizations.of(context).married}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.socioInfo
                                                        ?.familySistersMarried ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .foodhabits,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .socioInfo?.diet ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .drink,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .socioInfo?.drink ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .smoke,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .socioInfo?.smoke ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .drink,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .socioInfo?.drink ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .smoke,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .socioInfo?.smoke ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .hobbiesorinterests,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                concatenateLabels(
                                                    selectedHobbies),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .assets,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                concatenateLabels(
                                                    selectedAssets),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  //education_info
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6.0,
                                      horizontal: 6.0,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 0.0,
                                      horizontal: 6.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: HexColor('A4C639'),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .educationalandemploymentinfo,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Table(
                                      defaultVerticalAlignment:
                                          TableCellVerticalAlignment.middle,
                                      columnWidths: const {
                                        0: FlexColumnWidth(3),
                                        1: FlexColumnWidth(4),
                                      },
                                      children: [
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .qualification,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.qualification ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .education,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.education ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .occupation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.occupation ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .specialization,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.specialization ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .schoolorcollege,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!
                                                      .educationInfo?.college ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .boardoruniversity,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!.educationInfo
                                                      ?.university ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .yearofpassing,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.yearofpassing ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .placeofstudy,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!.educationInfo
                                                      ?.placeofstudy ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .designation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!.educationInfo
                                                      ?.designation ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .occupation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.occupation ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .companyname,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.companyName ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .employmentlocation,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.employementLoc ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .totalworkexperience,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.totalWorkExperiance ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .income,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.educationInfo
                                                        ?.income ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .currency,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                selectedCurrencyID?.label ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  //location_info
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6.0,
                                      horizontal: 6.0,
                                    ),
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 0.0,
                                      horizontal: 6.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: HexColor('A4C639'),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .locationinformation,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Table(
                                      defaultVerticalAlignment:
                                          TableCellVerticalAlignment.middle,
                                      columnWidths: const {
                                        0: FlexColumnWidth(3),
                                        1: FlexColumnWidth(4),
                                      },
                                      children: [
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .currentaddress,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .citizenship,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.citizenship ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .countrylivingin,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!
                                                        .locationInfo?.living ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .residentstatus,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.residingstatus ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .state,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.tempStateName ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .citydistrict,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!.locationInfo
                                                      ?.tempCityName ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .cityortownorvillage,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!
                                                      .locationInfo?.tempTown ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .pincode,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.tempPincode ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .permanentaddress,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              AppLocalizations.of(context)
                                                  .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .country,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              //Display only one line text
                                              maxLines: 1,
                                              membersProfile!.locationInfo
                                                      ?.countryName ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .state,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              membersProfile!.locationInfo
                                                      ?.stateName ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .city,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.cityName ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .facebook,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.facebiikLink ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        TableRow(
                                          decoration: BoxDecoration(
                                            color: HexColor('F3F1F1'),
                                          ),
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                AppLocalizations.of(context)
                                                    .linkedin,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                membersProfile!.locationInfo
                                                        ?.linkedinLink ??
                                                    AppLocalizations.of(context)
                                                        .notdisclosed,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  //partner_details
                                  // Container(
                                  //   padding: const EdgeInsets.symmetric(
                                  //     vertical: 6.0,
                                  //     horizontal: 6.0,
                                  //   ),
                                  //   margin: const EdgeInsets.symmetric(
                                  //     vertical: 0.0,
                                  //     horizontal: 6.0,
                                  //   ),
                                  //   decoration: BoxDecoration(
                                  //     color: HexColor('A4C639'),
                                  //     borderRadius: const BorderRadius.all(
                                  //       Radius.circular(10),
                                  //     ),
                                  //   ),
                                  //   child: Center(
                                  //     child: Text(
                                  //       AppLocalizations.of(context)
                                  //           .partnerpreferences,
                                  //       style: Theme.of(context)
                                  //           .textTheme
                                  //           .titleLarge
                                  //           ?.copyWith(
                                  //             color: Colors.black,
                                  //             fontWeight: FontWeight.bold,
                                  //           ),
                                  //     ),
                                  //   ),
                                  // ),
                                  // Padding(
                                  //   padding: const EdgeInsets.all(8.0),
                                  //   child: Table(
                                  //     defaultVerticalAlignment:
                                  //         TableCellVerticalAlignment.middle,
                                  //     columnWidths: const {
                                  //       0: FlexColumnWidth(3),
                                  //       1: FlexColumnWidth(4),
                                  //     },
                                  //     children: [
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.minage ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.maxage ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height}',
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerMinh ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height}',
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerMaxh ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .complexion,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Text(
                                  //             membersProfile!.partnerDetails
                                  //                     ?.complextion ??
                                  //                 AppLocalizations.of(context)
                                  //                     .notdisclosed,
                                  //             style: Theme.of(context)
                                  //                 .textTheme
                                  //                 .titleMedium
                                  //                 ?.copyWith(
                                  //                   color: Colors.black,
                                  //                   fontWeight:
                                  //                       FontWeight.normal,
                                  //                 ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .religion,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerReligionname ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .caste,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerCastename ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .willingtomarryothercasteandreligion,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Text(
                                  //             membersProfile!.partnerDetails
                                  //                     ?.willingTomarryothresCast ??
                                  //                 AppLocalizations.of(context)
                                  //                     .notdisclosed,
                                  //             style: Theme.of(context)
                                  //                 .textTheme
                                  //                 .titleMedium
                                  //                 ?.copyWith(
                                  //                   color: Colors.black,
                                  //                   fontWeight:
                                  //                       FontWeight.normal,
                                  //                 ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .education,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerEducation ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .qualification,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Text(
                                  //             membersProfile!.partnerDetails
                                  //                     ?.partnerQualification ??
                                  //                 AppLocalizations.of(context)
                                  //                     .notdisclosed,
                                  //             style: Theme.of(context)
                                  //                 .textTheme
                                  //                 .titleMedium
                                  //                 ?.copyWith(
                                  //                   color: Colors.black,
                                  //                   fontWeight:
                                  //                       FontWeight.normal,
                                  //                 ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .occupation,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Text(
                                  //             membersProfile!.partnerDetails
                                  //                     ?.partnerOccupation ??
                                  //                 AppLocalizations.of(context)
                                  //                     .notdisclosed,
                                  //             style: Theme.of(context)
                                  //                 .textTheme
                                  //                 .titleMedium
                                  //                 ?.copyWith(
                                  //                   color: Colors.black,
                                  //                   fontWeight:
                                  //                       FontWeight.normal,
                                  //                 ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .familytype,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerFamilyType ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .foodhabits,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerDiet ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .smoke,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerSmoke ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .drink,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerDrink ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .maritalstatus,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               selectedMaritalStatus?.label ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .country,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               maxLines: 1,
                                  //               membersProfile!.partnerDetails
                                  //                       ?.partnerCountryname ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .interestonpets,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               pselectedInterestedOnPets
                                  //                       ?.label ??
                                  //                   AppLocalizations.of(context)
                                  //                       .notdisclosed,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .hobbiesorinterests,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               concatenateLabels(
                                  //                   pselectedHobbies),
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       TableRow(
                                  //         decoration: BoxDecoration(
                                  //           color: HexColor('F3F1F1'),
                                  //         ),
                                  //         children: [
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               AppLocalizations.of(context)
                                  //                   .assets,
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //           Padding(
                                  //             padding:
                                  //                 const EdgeInsets.all(4.0),
                                  //             child: Text(
                                  //               concatenateLabels(
                                  //                   pselectedAssets),
                                  //               style: Theme.of(context)
                                  //                   .textTheme
                                  //                   .titleMedium
                                  //                   ?.copyWith(
                                  //                     color: Colors.black,
                                  //                     fontWeight:
                                  //                         FontWeight.normal,
                                  //                   ),
                                  //             ),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                ],
                              ),

                              //Socio Info
                              //   Container(
                              //     padding: const EdgeInsets.symmetric(
                              //       vertical: 6.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     margin: const EdgeInsets.symmetric(
                              //       vertical: 0.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     decoration: BoxDecoration(
                              //       color: HexColor('A4C639'),
                              //       borderRadius: const BorderRadius.all(
                              //         Radius.circular(10),
                              //       ),
                              //     ),
                              //     child: Center(
                              //       child: Text(
                              //         AppLocalizations.of(context)
                              //             .socioreligiousinformation,
                              //         style: Theme.of(context)
                              //             .textTheme
                              //             .titleLarge
                              //             ?.copyWith(
                              //               color: Colors.black,
                              //               fontWeight: FontWeight.bold,
                              //             ),
                              //       ),
                              //     ),
                              //   ),
                              //   Padding(
                              //     padding: const EdgeInsets.all(8.0),
                              //     child: Table(
                              //       defaultVerticalAlignment:
                              //           TableCellVerticalAlignment.middle,
                              //       columnWidths: const {
                              //         0: FlexColumnWidth(3),
                              //         1: FlexColumnWidth(4),
                              //       },
                              //       children: [
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .religion,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.religionName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).caste,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.casteName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .subcaste,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.subcaste ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).star,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.star ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .gothramgotra,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.socioInfo?.gothram ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .rasizodiacsignmoonsign,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.socioInfo?.raasi ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .familytype,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.familyType ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .familymembers,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .socioInfo?.familyMembers ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .familyhometown,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .socioInfo?.familyHometown ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .familycurrentliving,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo
                              //                         ?.familyLivingcity ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .fathername,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.fatherName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .fathersoccupation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.fatherOccupation ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .mothername,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .socioInfo?.motherName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .mothersoccupation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.motherOccupation ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).brothers} ${AppLocalizations.of(context).unmarried}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo
                              //                         ?.familyBrothersUnmarried ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).brothers} ${AppLocalizations.of(context).married}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo
                              //                         ?.familyBrothersMarried ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).sisters} ${AppLocalizations.of(context).unmarried}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo
                              //                         ?.familySistersUnmarried ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).sisters} ${AppLocalizations.of(context).married}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo
                              //                         ?.familySistersMarried ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .foodhabits,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.diet ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).drink,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.drink ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).smoke,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.smoke ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).drink,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.drink ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).smoke,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.socioInfo?.smoke ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .hobbiesorinterests,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 concatenateLabels(selectedHobbies),
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).assets,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 concatenateLabels(selectedAssets),
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              //   //education_info
                              //   Container(
                              //     padding: const EdgeInsets.symmetric(
                              //       vertical: 6.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     margin: const EdgeInsets.symmetric(
                              //       vertical: 0.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     decoration: BoxDecoration(
                              //       color: HexColor('A4C639'),
                              //       borderRadius: const BorderRadius.all(
                              //         Radius.circular(10),
                              //       ),
                              //     ),
                              //     child: Center(
                              //       child: Text(
                              //         AppLocalizations.of(context)
                              //             .educationalandemploymentinfo,
                              //         style: Theme.of(context)
                              //             .textTheme
                              //             .titleLarge
                              //             ?.copyWith(
                              //               color: Colors.black,
                              //               fontWeight: FontWeight.bold,
                              //             ),
                              //       ),
                              //     ),
                              //   ),
                              //   Padding(
                              //     padding: const EdgeInsets.all(8.0),
                              //     child: Table(
                              //       defaultVerticalAlignment:
                              //           TableCellVerticalAlignment.middle,
                              //       columnWidths: const {
                              //         0: FlexColumnWidth(3),
                              //         1: FlexColumnWidth(4),
                              //       },
                              //       children: [
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .qualification,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.qualification ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .education,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .educationInfo?.education ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .occupation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.occupation ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .specialization,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.specialization ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .schoolorcollege,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .educationInfo?.college ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .boardoruniversity,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .educationInfo?.university ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .yearofpassing,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.yearofpassing ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .placeofstudy,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.educationInfo
                              //                       ?.placeofstudy ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .designation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .educationInfo?.designation ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .occupation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.occupation ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .companyname,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.companyName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .employmentlocation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.employementLoc ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .totalworkexperience,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.educationInfo
                              //                         ?.totalWorkExperiance ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).income,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .educationInfo?.income ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .currency,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 selectedCurrencyID?.label ?? AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              //   //location_info
                              //   Container(
                              //     padding: const EdgeInsets.symmetric(
                              //       vertical: 6.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     margin: const EdgeInsets.symmetric(
                              //       vertical: 0.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     decoration: BoxDecoration(
                              //       color: HexColor('A4C639'),
                              //       borderRadius: const BorderRadius.all(
                              //         Radius.circular(10),
                              //       ),
                              //     ),
                              //     child: Center(
                              //       child: Text(
                              //         AppLocalizations.of(context)
                              //             .locationinformation,
                              //         style: Theme.of(context)
                              //             .textTheme
                              //             .titleLarge
                              //             ?.copyWith(
                              //               color: Colors.black,
                              //               fontWeight: FontWeight.bold,
                              //             ),
                              //       ),
                              //     ),
                              //   ),
                              //   Padding(
                              //     padding: const EdgeInsets.all(8.0),
                              //     child: Table(
                              //       defaultVerticalAlignment:
                              //           TableCellVerticalAlignment.middle,
                              //       columnWidths: const {
                              //         0: FlexColumnWidth(3),
                              //         1: FlexColumnWidth(4),
                              //       },
                              //       children: [
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .currentaddress,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.bold,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .citizenship,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.citizenship ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .countrylivingin,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .locationInfo?.living ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .residentstatus,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.residingstatus ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).state,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.tempStateName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .citydistrict,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .locationInfo?.tempCityName ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .cityortownorvillage,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .locationInfo?.tempTown ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .pincode,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.tempPincode ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .permanentaddress,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.bold,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .country,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               //Display only one line text
                              //               maxLines: 1,
                              //               membersProfile!
                              //                       .locationInfo?.countryName ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).state,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!
                              //                       .locationInfo?.stateName ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).city,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .locationInfo?.cityName ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .facebook,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.facebiikLink ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .linkedin,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.locationInfo
                              //                         ?.linkedinLink ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              //   //partner_details
                              //   Container(
                              //     padding: const EdgeInsets.symmetric(
                              //       vertical: 6.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     margin: const EdgeInsets.symmetric(
                              //       vertical: 0.0,
                              //       horizontal: 6.0,
                              //     ),
                              //     decoration: BoxDecoration(
                              //       color: HexColor('A4C639'),
                              //       borderRadius: const BorderRadius.all(
                              //         Radius.circular(10),
                              //       ),
                              //     ),
                              //     child: Center(
                              //       child: Text(
                              //         AppLocalizations.of(context)
                              //             .partnerpreferences,
                              //         style: Theme.of(context)
                              //             .textTheme
                              //             .titleLarge
                              //             ?.copyWith(
                              //               color: Colors.black,
                              //               fontWeight: FontWeight.bold,
                              //             ),
                              //       ),
                              //     ),
                              //   ),
                              //   Padding(
                              //     padding: const EdgeInsets.all(8.0),
                              //     child: Table(
                              //       defaultVerticalAlignment:
                              //           TableCellVerticalAlignment.middle,
                              //       columnWidths: const {
                              //         0: FlexColumnWidth(3),
                              //         1: FlexColumnWidth(4),
                              //       },
                              //       children: [
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .partnerDetails?.minage ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!
                              //                         .partnerDetails?.maxage ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerMinh ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height}',
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerMaxh ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .complexion,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.partnerDetails
                              //                       ?.complextion ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .religion,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerReligionname ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).caste,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerCastename ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .willingtomarryothercasteandreligion,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.partnerDetails
                              //                       ?.willingTomarryothresCast ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .education,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerEducation ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .qualification,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.partnerDetails
                              //                       ?.partnerQualification ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .occupation,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Text(
                              //               membersProfile!.partnerDetails
                              //                       ?.partnerOccupation ??
                              //                   AppLocalizations.of(context).notdisclosed,
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .titleMedium
                              //                   ?.copyWith(
                              //                     color: Colors.black,
                              //                     fontWeight: FontWeight.normal,
                              //                   ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .familytype,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerFamilyType ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .foodhabits,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerDiet ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).smoke,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerSmoke ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).drink,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerDrink ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .maritalstatus,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 selectedMaritalStatus?.label ?? AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .country,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 maxLines: 1,
                              //                 membersProfile!.partnerDetails
                              //                         ?.partnerCountryname ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .interestonpets,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 pselectedInterestedOnPets?.label ??
                              //                     AppLocalizations.of(context).notdisclosed,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context)
                              //                     .hobbiesorinterests,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 concatenateLabels(pselectedHobbies),
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //         TableRow(
                              //           decoration: BoxDecoration(
                              //             color: HexColor('F3F1F1'),
                              //           ),
                              //           children: [
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 AppLocalizations.of(context).assets,
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //             Padding(
                              //               padding: const EdgeInsets.all(4.0),
                              //               child: Text(
                              //                 concatenateLabels(pselectedAssets),
                              //                 style: Theme.of(context)
                              //                     .textTheme
                              //                     .titleMedium
                              //                     ?.copyWith(
                              //                       color: Colors.black,
                              //                       fontWeight: FontWeight.normal,
                              //                     ),
                              //               ),
                              //             ),
                              //           ],
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                            ],
                          )
                        : PPCTextButton(
                            titleText:
                                AppLocalizations.of(context).viewfullprofile,
                            onClick: () {
                              if (PPSingletonClass.instance.loggedInUser!
                                          .memberStatus ==
                                      '883' ||
                                  PPSingletonClass.instance.loggedInUser!
                                          .memberStatus ==
                                      '139') {
                                // subhaSanKalpamUser(context);
                                showConfirmationAlertDialog(
                                  context,
                                  () {},
                                  AppLocalizations.of(context)
                                      .toviewmoredetailsaboutthisprofilekindlycontactus,
                                  AppLocalizations.of(context).ok,
                                  AppLocalizations.of(context).notdisclosed,
                                );
                              } else {
                                if (fullViewRequestStatus == 2) {
                                  EasyLoading.showToast(
                                    AppLocalizations.of(context)
                                        .youarealreadyunlockedthecontactdetails,
                                  );
                                } else if ((canSendFullViewRequest == 1) &&
                                    (fullViewRequestStatus == 0)) {
                                  debugPrint(
                                    'Make api call for full view request',
                                  );
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return popup(
                                        onYesPressed: () {
                                          sendHoroscopePhotoContactDetailsRequest(
                                              'FV'); // Specific action
                                        },
                                      );
                                    },
                                  );

                                  //sendHoroscopePhotoContactDetailsRequest('FV');
                                } else if (canSendFullViewRequest == 0) {
                                  checkValidationFreeOrPaidWithDacumentVarification(
                                      context);
                                  // Navigator.of(context).push(
                                  //   MaterialPageRoute<void>(
                                  //     builder: (BuildContext context) =>
                                  //         const PackagesScreen(),
                                  //   ),
                                  // );
                                }
                              }
                            },
                            titleColor: Colors.white,
                            borderColor: appThemeMerunColor,
                            bgColor: appThemeMerunColor,
                          ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Container(
                      padding: const EdgeInsets.all(4.0),
                      margin: const EdgeInsets.all(4.0),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              PPSingletonClass.instance.loggedInUser?.path !=
                                      null
                                  ? CircleAvatar(
                                      radius: 24.0,
                                      backgroundImage: NetworkImage(
                                        PPSingletonClass
                                                .instance.loggedInUser?.path ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        headers: {
                                          "referer": ApiConstants.referVal
                                        },
                                      ),
                                    )
                                  : const CircleAvatar(
                                      radius: 24.0,
                                      backgroundImage: AssetImage(
                                        'assets/male.png',
                                      ),
                                    ),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                  ),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Text(
                                    '${AppLocalizations.of(context).yourprofilematchingcriteriais} ${countTrue(membersProfile!.matching!.toJson())} / 10',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                ),
                              ),
                              CircleAvatar(
                                radius: 24.0,
                                backgroundImage: NetworkImage(
                                  membersProfile!.photoPath?.first.path ??
                                      AppLocalizations.of(context).notdisclosed,
                                  headers: {"referer": ApiConstants.referVal},
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: kDefaultPadding,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Table(
                              defaultVerticalAlignment:
                                  TableCellVerticalAlignment.middle,
                              columnWidths: const {
                                0: FlexColumnWidth(3),
                                1: FlexColumnWidth(4),
                                2: FlexColumnWidth(1),
                              },
                              children: [
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).religion,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile
                                                ?.matching?.religion?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.religion
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).caste,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        (membersProfile!.socioInfo?.casteName
                                                    ?.replaceAll("NULL", '')
                                                    .trim()
                                                    .isEmpty ??
                                                true)
                                            ? AppLocalizations.of(context)
                                                .notdisclosed
                                            : membersProfile!
                                                    .socioInfo?.casteName
                                                    ?.trim() ??
                                                AppLocalizations.of(context)
                                                    .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      // Text(
                                      //   membersProfile
                                      //           ?.matching?.caste?.value ??
                                      //       AppLocalizations.of(context)
                                      //           .notdisclosed,
                                      //   style: Theme.of(context)
                                      //       .textTheme
                                      //       .titleMedium
                                      //       ?.copyWith(
                                      //         color: Colors.black,
                                      //         fontWeight: FontWeight.normal,
                                      //       ),
                                      // ),
                                    ),
                                    (membersProfile
                                                ?.matching?.caste?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).age,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile?.matching?.age?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.age?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).height,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile
                                                ?.matching?.height?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile
                                                ?.matching?.height?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).complexion,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                        color: HexColor('E3F3CF'),
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0,
                                        ),
                                        padding: const EdgeInsets.all(4.0),
                                        child: Text(
                                          (membersProfile?.matching?.complexions
                                                      ?.value
                                                      ?.trim()
                                                      .isEmpty ??
                                                  true)
                                              ? AppLocalizations.of(context)
                                                  .notdisclosed
                                              : membersProfile?.matching
                                                      ?.complexions?.value
                                                      ?.trim() ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.normal,
                                              ),
                                        )),
                                    (membersProfile?.matching?.complexions
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).education,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile
                                                ?.matching?.education?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.education
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).occupation,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile
                                                ?.matching?.occupation?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.occupation
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context)
                                            .hobbiesorinterests,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        selectedHobbies
                                            .map((item) => item.label)
                                            .join(", "),

                                        // membersProfile
                                        //         ?.matching?.hobbies?.value!
                                        //         .replaceAll('Hobbies',
                                        //              AppLocalizations.of(context).notdisclosed,) ??
                                        //     'uuuuuuu',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.hobbies
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                        vertical: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).foodhabits,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                        color: HexColor('E3F3CF'),
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0,
                                        ),
                                        padding: const EdgeInsets.all(4.0),
                                        child: Text(
                                          (membersProfile?.matching?.foodhabits
                                                      ?.value
                                                      ?.trim()
                                                      .isEmpty ??
                                                  true)
                                              ? AppLocalizations.of(context)
                                                  .notdisclosed
                                              : membersProfile?.matching
                                                      ?.foodhabits?.value
                                                      ?.trim() ??
                                                  AppLocalizations.of(context)
                                                      .notdisclosed,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: Colors.black,
                                                fontWeight: FontWeight.normal,
                                              ),
                                        )),
                                    (membersProfile?.matching?.foodhabits
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                                TableRow(
                                  children: [
                                    Container(
                                      color: HexColor('1E791A'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        AppLocalizations.of(context).location,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      color: HexColor('E3F3CF'),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4.0,
                                      ),
                                      padding: const EdgeInsets.all(4.0),
                                      child: Text(
                                        membersProfile
                                                ?.matching?.location?.value ??
                                            AppLocalizations.of(context)
                                                .notdisclosed,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ),
                                    (membersProfile?.matching?.location
                                                ?.ismatched ==
                                            'true')
                                        ? const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20.0,
                                            ),
                                          )
                                        : const Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              size: 20.0,
                                            ),
                                          ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                  ],
                )
              : Column(
                  children: [
                    const SizedBox(height: 16.0),
                    ShimmerProfileImageLoader(),
                    const SizedBox(height: 16.0),
                    ShimmerTextLoader(width: 200.0, height: 24.0),
                    const SizedBox(height: 8.0),
                    ShimmerTextLoader(width: 150.0, height: 16.0),
                    const SizedBox(height: 24.0),
                    ShimmerCardLoader(height: 120.0),
                    const SizedBox(height: 16.0),
                    ShimmerListItemLoader(itemCount: 15, itemHeight: 60.0),
                  ],
                ),
        ),
      ),
    );
  }

  void checkValidationFreeOrPaidWithDacumentVarification(BuildContext context) {
    (int.parse(PPSingletonClass.instance.loggedInUser!.memberStatus ?? '0') > 0)
        ? (PPSingletonClass().loggedInUser?.isIdProofVerified == 'Y')
            ? {
                showConfirmationAlertDialog(
                  context,
                  () => letsdecreaseCountForView(),
                  AppLocalizations.of(context)
                      .areyousurethatyouwanttounlockthisprofiledecreasedby1,
                  AppLocalizations.of(context).okcontinue,
                  AppLocalizations.of(context).no,
                ),
              }
            : showConfirmationAlertDialog(
                context,
                () {},
                AppLocalizations.of(context)
                    .pleasewaitwhileourteamevaluateyouridproof,
                AppLocalizations.of(context).ok,
                AppLocalizations.of(context).notdisclosed,
              )
        : EasyLoading.showToast(AppLocalizations.of(context)
            .tounlockthisprofilekindlyupgradeyourmembership);
  }
}
