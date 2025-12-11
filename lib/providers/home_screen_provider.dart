// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/offerpackagesdialogue.dart';
import 'package:pellipandiri/greetingpopup.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/greetingsresponsemodel.dart';
import 'package:pellipandiri/models/rewardsmodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/utils/servertime.dart';
import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/beforelogin/home/beforeloginhomescreen.dart';
import 'package:pellipandiri/views/popups/upgraepackagepopupalert.dart';
import 'package:pellipandiri/views/sidemenu/rewardscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/loginsuccessresponse.dart';
import '../models/matchescountresponsemodel.dart';
import '../services/apierrors.dart';
import '../services/appsingletonclass.dart';
import '../views/popups/homescreenprofilecompletepopup.dart';
import '../views/popups/profilecompletenessinfopop.dart';
import 'package:get/get.dart' as extraget;
import 'package:intl/intl.dart';

class HomeScreenProvider with ChangeNotifier {
  AfterLoginHomeData? _afterLoginHomeData;
  List<Memulike>? _suitableMatchesList;
  List<Memulike>? _memulikeMatchesList;
  List<Memulike>? _recentMatchesList;
  List<Memulike>? _premiumMatchesList;
  String? _dailyMatchesCount;
  String? _weeklyMatchesCount;
  UserModel loggedInUser = UserModel();
  int count = 0;
  BLoginHomeScreen greeting = BLoginHomeScreen();

  // Flag to skip photo popup when photos are uploaded in edit profile
  static bool skipPhotoPopup = false;

  AfterLoginHomeData? get afterLoginHomeData => _afterLoginHomeData;
  List<Memulike>? get suitableMatchesList => _suitableMatchesList;
  List<Memulike>? get memulikeMatchesList => _memulikeMatchesList;
  List<Memulike>? get recentMatchesList => _recentMatchesList;
  List<Memulike>? get premiumMatchesList => _premiumMatchesList;
  String? get dailyMatchesCount => _dailyMatchesCount;
  String? get weeklyMatchesCount => _weeklyMatchesCount;
  void updatePhoto() {
    // Logic to update photo goes here
    loggedInUser.thumbnailpath;

    notifyListeners(); // Notify listeners that the photo has been updated
  }

  Future<void> getDataFromAPI(
      final UserModel userData, BuildContext context) async {
    // EasyLoading.show();
    final params = {
      "rid": userData.registerId,
      "pid": userData.profileId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.alHomeWeb,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      AfterLoginHomeWebResponseModel successResponse =
          AfterLoginHomeWebResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      // EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        _afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = _afterLoginHomeData;
        notifyListeners();

        // storeData(afterLoginHomeData!);
        debugPrint(
            "######################################${_afterLoginHomeData!.toJson().toString()}");
        getMatches(userData, context);

        // Check if today is the user's DOB
        if (_afterLoginHomeData?.basicInfo?.dob != null) {
          String dobString = _afterLoginHomeData!.basicInfo!.dob!;

          try {
            // Define the expected date format
            DateFormat format = DateFormat('dd-MM-yyyy');

            // Parse the DOB string to DateTime
            DateTime userDob =
                format.parse(dobString); // Now we use the format for parsing
            DateTime today = DateTime.now();

            debugPrint(
                "111111111111111111111111111111111111111111111 ${userDob.day == today.day && userDob.month == today.month}");

            // Compare day and month
            if (userDob.day == today.day && userDob.month == today.month) {
              showBirthdayTemplateDialog(
                  context, _afterLoginHomeData?.basicInfo?.name ?? '');
            }
          } catch (e) {
            debugPrint("Error parsing DOB: $e");
          }
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      // EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  void showBirthdayTemplateDialog(BuildContext context, String userName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Stack(
          alignment: Alignment.center, // Center aligns content on the image
          children: [
            // Background image
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Image.asset(
                'assets/template.jpeg', // Replace with your image path
                width: double.infinity,
                height: 450,
                fit: BoxFit.cover,
              ),
            ),
            // Text overlays
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 50,
                ),
                Text(
                  "Dear $userName", // Use the dynamic user name
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // Adjust text color for contrast
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Eenadu Pellipandiri",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: appThemeMerunColor,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Wishes you a very",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Happy Birthday",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: appThemeMerunColor),
                ),
                const SizedBox(height: 15),
                const Text(
                  "May you have a great partner search and\ncompanionship this year.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Good Luck",
                  style: TextStyle(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    // Close the dialog after 2 seconds
    // Future.delayed(const Duration(seconds: 4), () {
    //   Navigator.of(context).pop();
    // });
  }

  Future<void> getMatches(
      final UserModel userData, BuildContext context) async {
    // EasyLoading.show();
    final params = {
      "rid": userData.registerId,
      "pid": userData.profileId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.alHomeMatches,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      AfterLoginHomeMatchesResponseModel successResponse =
          AfterLoginHomeMatchesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      //EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        // final SharedPreferences prefs = await SharedPreferences.getInstance();
        _suitableMatchesList = successResponse.data?.first.suitable ?? [];
        _recentMatchesList = successResponse.data?.first.recent ?? [];
        _memulikeMatchesList = successResponse.data?.first.memulike ?? [];
        _premiumMatchesList = successResponse.data?.first.premium ?? [];
        notifyListeners();

        //await prefs.setStringList('items', <String>['Earth', 'Moon', 'Sun']);

        //  EasyLoading.dismiss();
        getDailyMatchesCount(userData);
        getWeeklyMatchesCount(userData);
        String name =
            formatExpiryDate(PPSingletonClass.instance.loggedInUser!.pkgExp);
        debugPrint("555555555555555555555555555555555555555============$name");
        int isNearExpiry = daysUntilExpiry(name);
        //print("44444444444444444444444444444444444444444${isExpiryDateNear(name)}");
        debugPrint(
            "555555555555555555555555555555555555555......................$isNearExpiry");
        //isNearExpiry >0||isNearExpiry==-1?   UpgradeYourPackagePopupAlert(remaingDays: isNearExpiry) : null;

        count == 0 ? showIncompleteDetailsPopups(isNearExpiry, context) : null;
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      // EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> getDailyMatchesCount(final UserModel userData) async {
    final params = {
      "rid": userData.registerId,
      "profileid": userData.profileId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser?.gender == "M") ? "F" : "M",
      "START": "0",
      "END": "500",
      "CNT": "*",
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
    };

    final authKey = getHmacHashInBase64FromJSON(params);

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
      // EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        _dailyMatchesCount =
            (successResponse.data?.first.count ?? 0).toString();
        notifyListeners();
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      // EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> getWeeklyMatchesCount(final UserModel userData) async {
    final params = {
      "rid": userData.registerId,
      "profileid": userData.profileId,
      "RGENDER":
          (PPSingletonClass.instance.loggedInUser?.gender == "M") ? "F" : "M",
      "START": "0",
      "END": "500",
      "CNT": "*",
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      //(ApiConstants.languageId == "en") ? ApiConstants.languageId : "tel"
    };

    final authKey = getHmacHashInBase64FromJSON(params);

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
      //  EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');

        _weeklyMatchesCount =
            (successResponse.data?.first.count ?? 0).toString();
        notifyListeners();
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      //EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  Future<void> onLogOut() async {
    _afterLoginHomeData = null;
    _suitableMatchesList = null;
    _memulikeMatchesList = null;
    _recentMatchesList = null;
    _premiumMatchesList = null;
    _dailyMatchesCount = null;
    _weeklyMatchesCount = null;
    count = 0;
    notifyListeners();
  }

//Calculate the packge date
  String formatExpiryDate(String? epochTimestamp) {
    if (epochTimestamp == null || epochTimestamp == "0") {
      return "Invalid expiry date";
    }

    try {
      // Convert epoch to DateTime
      DateTime expiryDate = DateTime.fromMillisecondsSinceEpoch(
        int.parse(epochTimestamp) * 1000,
      );

      // Format the DateTime to 'dd-MMM-yy'
      String formattedDate = DateFormat('dd-MMM-yy').format(expiryDate);

      // Calculate 7 days before expiry
      DateTime sevenDaysBefore = expiryDate.subtract(const Duration(days: 7));
      DateTime today = DateTime.now();

      // Return formatted date with expiry warning if applicable
      if (today.isAfter(sevenDaysBefore) && today.isBefore(expiryDate)) {
        return formattedDate;
      }

      return formattedDate; // Return the formatted date
    } catch (e) {
      debugPrint("Error formatting expiry date: $e");
      return "Error parsing expiry date";
    }
  }

  int daysUntilExpiry(String inputDate) {
    DateTime expiryDate;
    DateTime parseFormattedDate(String formattedDate) {
      return DateFormat('dd-MMM-yy').parse(formattedDate);
    }

    try {
      if (inputDate.contains('-')) {
        // Input is a formatted date
        expiryDate = parseFormattedDate(inputDate);
      } else {
        // Input is an epoch timestamp
        expiryDate = DateTime.fromMillisecondsSinceEpoch(
          int.parse(inputDate) * 1000,
        );
      }

      DateTime today = DateTime.now();
      debugPrint("Today's date: $today");
      debugPrint("Expiry date: $expiryDate");

      Duration difference = expiryDate.difference(today);
      debugPrint("Difference in days: ${difference.inDays}");

      if (difference.inDays > 0 && difference.inDays <= 7) {
        return difference.inDays; // Days until expiry within 7-day window
      } else if (difference.inDays > 7) {
        return -2; // Not within 7 days but still valid
      } else {
        return -1; // Already expired or invalid
      }
    } catch (e) {
      debugPrint("Error processing date: $e");
      return -4; // Error occurred or invalid date
    }
  }

  //Check the package date
  // bool isExpiryDateNear(String inputDate) {
  //   DateTime expiryDate;
  //   DateTime parseFormattedDate(String formattedDate) {
  //     return DateFormat('dd-MMM-yy').parse(formattedDate);
  //   }

  //   try {
  //     if (inputDate.contains('-')) {
  //       // Input is a formatted date
  //       expiryDate = parseFormattedDate(inputDate);
  //     } else {
  //       // Input is an epoch timestamp
  //       expiryDate = DateTime.fromMillisecondsSinceEpoch(
  //         int.parse(inputDate) * 1000,
  //       );
  //     }

  //     DateTime sevenDaysBefore = expiryDate.subtract(const Duration(days: 9));
  //     DateTime today = DateTime.now();

  //     return today.isAfter(sevenDaysBefore) && today.isBefore(expiryDate);
  //   } catch (e) {
  //     debugPrint("Error processing date: $e");
  //     return false;
  //   }
  // }
  Future<void> checkAndShowRewardPopup(BuildContext context) async {
    try {
      final uri = Uri.parse(ApiConstants.getRewards);
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final rewardsModel = RewardsModel.fromJson(jsonData);
        final rewards = rewardsModel.data ?? [];

        final prefs = await SharedPreferences.getInstance();
        for (final reward in rewards) {
          final scratched = prefs.getBool('scratched_${reward.id}') ?? false;
          final isActive = reward.action == "1" || reward.action == 1;
          if (!scratched && isActive) {
            // Found unscratched reward, show dialog
            _showScratchDialog(context, reward);
            break;
          }
        }
      }
    } catch (e) {
      debugPrint("Error checking rewards: $e");
    }
  }

  void _showScratchDialog(BuildContext context, Data reward) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: RewardCard(
          reward: reward,
          onScratched: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                content: Text(
                  'Reward scratched successfully! Code You can check in rewards section.',
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void showIncompleteDetailsPopups(
      int isNearExpiry, BuildContext context) async {
    debugPrint('showIncompleteDetailsPopups');

    // Only show no profile popup if skipPhotoPopup is false
    if (!skipPhotoPopup &&
        (PPSingletonClass.instance.loggedInUser?.thumbnailpath == null ||
            PPSingletonClass.instance.loggedInUser?.thumbnailpath ==
                'https://pellipandiri-new-bucket.s3.ap-south-1.amazonaws.com/assets/images/male.jpg' ||
            PPSingletonClass.instance.loggedInUser?.thumbnailpath ==
                'https://pellipandiri-new-bucket.s3.ap-south-1.amazonaws.com/assets/images/female.jpg')) {
      noProfileFound(context);
    }

    DateTime serverTime = await ServerTimeService.getServerTime();
    final saleStatus = ServerTimeResponse.fromServerTime(serverTime);
    if (saleStatus.isDiscountActive) {
      // AshadhamSpecialSaleDialog.show(context);
    }
    debugPrint('Server Time----->> $serverTime');
    GreetingHandler().fetchAndShowGreeting(context);

    List<Widget> popupsList = [
      // ProfileCompletenessInfoPopup(
      //   afterLoginHomeData: afterLoginHomeData!,
      //   userModel: loggedInUser,
      // ),
      // const VerifyEmailPopup(),
      // const UploadIDProofPopup(),
      // const UploadPhotosPopup(),
      // const UpgradeToPaidMembershipPopup(),
    ];
    if ((isNearExpiry > 0 && isNearExpiry <= 7) || isNearExpiry == -1) {
      // const UpgradeYourPackagePopupAlert();
      popupsList.add(
        UpgradeYourPackagePopupAlert(remaingDays: isNearExpiry),
      );
    }
    if (_afterLoginHomeData?.profileComplete?.totalprogress != 100) {
      // debugPrint(_afterLoginHomeData);
      popupsList.add(
        ProfileCompletenessInfoPopup(
          afterLoginHomeData: afterLoginHomeData!,
          userModel: PPSingletonClass.instance.loggedInUser!,
        ),
      );
    }
    if (PPSingletonClass.instance.loggedInUser?.isEmailVerified != '1') {
      popupsList.add(
        const VerifyEmailPopup(),
      );
    }
    if (PPSingletonClass.instance.loggedInUser?.isIdProofVerified != 'Y') {
      popupsList.add(
        const UploadIDProofPopup(),
      );
    }

    if (PPSingletonClass.instance.loggedInUser?.photoPop == 1) {
      popupsList.add(
        const UploadPhotosPopup(),
      );
    }

    if (PPSingletonClass.instance.loggedInUser?.memPop == 1) {
      popupsList.add(
        const UpgradeToPaidMembershipPopup(),
      );
    }

    if (popupsList.isNotEmpty) {
      extraget.Get.dialog(HomepagePopupsWidget(popUpsList: popupsList))
          .then((_) {
        // After closing all popups
        checkAndShowRewardPopup(context);
      });
    } else {
      // No popups, directly check rewards
      checkAndShowRewardPopup(context);
    }
    // noProfileFound(context);

    count = 1;
    notifyListeners();
  }

  void noProfileFound(BuildContext context) {
    // Skip showing popup if photos were just uploaded
    if (skipPhotoPopup) {
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false, // Allows tap outside to dismiss
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Exclamation icon
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 20),
                // Title
                const Text(
                  'Oops! No Images Found',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                // Description
                const Text(
                  'Please upload your profile images to view matches and get the best experience.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                // Upload Images button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.upload_file),
                    label: const Text(
                      'Upload Images',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const EditProfileScreen(
                                    firstIndex: 2,
                                  )));
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Method to update user profile photo information
  Future<void> updateUserProfilePhoto(UserModel updatedUser) async {
    // Update the singleton user data
    PPSingletonClass.instance.loggedInUser = updatedUser;

    // If we have home data loaded, refresh it to ensure consistency
    if (_afterLoginHomeData != null) {
      // Update any relevant data in afterLoginHomeData if needed
      // This ensures other parts of the app see the updated photo

      // Notify all listeners to rebuild their UI
      notifyListeners();
    }
  }
}
