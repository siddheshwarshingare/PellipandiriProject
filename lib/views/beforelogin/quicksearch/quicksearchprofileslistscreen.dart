// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:pellipandiri/models/quicksearchresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/views/freeregistration/freeregistrationscreen.dart';

//AppLocalizations.of(context).yes,
// Function to normalize image URL
String getImageUrl(String rawUrl) {
  if (rawUrl.startsWith("http")) {
    return rawUrl;
  } else if (rawUrl.startsWith("photo_horo")) {
    // Remove the square brackets and prepend base URL
    String cleanPath = rawUrl.replaceAll("[", "").replaceAll("]", "");
    return "https://pellipandiri-new-bucket.s3.ap-south-1.amazonaws.com/$cleanPath";
  } else {
    return rawUrl;
  }
}

Widget quickSearchProfileCard({
  required BuildContext context,
  required String imgUrl,
  required String profileId,
  required String regId,
  required String job,
  required String caste,
  required String age,
  required String gender,
}) {
  debugPrint("Gender$gender");
  final normalizedUrl = getImageUrl(imgUrl);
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

// Card(
//   elevation: 4.0,
//   child: Container(
//     padding: const EdgeInsets.all(6.0),
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(8.0),
//     ),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(
//           width: MediaQuery.of(context).size.width * 0.35,
//           height: MediaQuery.of(context).size.width * 0.35,
//           child: Image.network(
//             imgUrl,
//             fit: BoxFit.contain,
//             errorBuilder: (context, error, stackTrace) {
//               debugPrint('Error in loading image $error');
//               return Center(
//                 child: Image.asset(
//                     gender == 'M' ? "assets/male.png" : "assets/female.png"),
//               );
//               // const Center(
//               //   child: Icon(
//               //     Icons.error,
//               //   ),
//               // );
//             },
//             headers: {"referer": ApiConstants.referVal},
//           ),
//         ),
//         Expanded(
//           // width: MediaQuery.of(context).size.width * 0.5,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 '${AppLocalizations.of(context).profileid} : $profileId',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       color: Colors.black,
//                       fontWeight: FontWeight.normal,
//                     ),
//               ),
//               Divider(
//                 color: appThemeMerunColor,
//                 height: 1.0,
//                 thickness: 1.0,
//               ),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Text(
//                   '${AppLocalizations.of(context).caste} : $caste',
//                   textAlign: TextAlign.center,
//                   maxLines: 1,
//                   style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                         color: Colors.black,
//                         fontWeight: FontWeight.normal,
//                       ),
//                 ),
//               ),
//               Text(
//                 '${AppLocalizations.of(context).age} : $age',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       color: Colors.black,
//                       fontWeight: FontWeight.normal,
//                     ),
//               ),
//               Text(
//                 '${AppLocalizations.of(context).job} : $job',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       color: Colors.black,
//                       fontWeight: FontWeight.normal,
//                     ),
//               ),
//               Divider(
//                 color: appThemeMerunColor,
//                 height: 1.0,
//                 thickness: 1.0,
//               ),
//               Center(
//                 child: Padding(
//                   padding: const EdgeInsets.all(2.0),
//                   child: TextButton.icon(
//                     icon: const Icon(
//                       Icons.account_circle,
//                       color: Colors.white,
//                     ),
//                     style: ButtonStyle(
//                       backgroundColor: WidgetStateProperty.all(
//                         appThemeMerunColor,
//                       ),
//                       shape: WidgetStateProperty.all<RoundedRectangleBorder>(
//                         RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                           side: BorderSide(
//                             color: appThemeMerunColor,
//                             width: 1,
//                             style: BorderStyle.solid,
//                           ),
//                         ),
//                       ),
//                     ),
//                     onPressed: () async {
//                       debugPrint(
//                           'Search profile tapped quick search profiles list');
//                       String registeredId = await SecureStorageService()
//                           .getValueForKey(registrationIdKey);
//                       debugPrint('*** \n registeredId ===> $registeredId \n');
//                       if (registeredId.isNotEmpty) {
//                         Navigator.of(context).push(
//                           MaterialPageRoute<void>(
//                             builder: (BuildContext context) =>
//                                 MembersInfoScreen(
//                               regId: regId,
//                               profileId: profileId,
//                             ),
//                           ),
//                         );
//                       } else {
//                         Navigator.of(context).pushNamed(AppRoutes().login);
//                       }
//                     },
//                     label: Text(
//                       AppLocalizations.of(context).viewprofile,
//                       textAlign: TextAlign.center,
//                       style:
//                           Theme.of(context).textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                                 color: appThemeYellowBgColor,
//                               ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   ),
// );

class QuickSearchProfileListScreen extends StatefulWidget {
  final MyDropDownItemModel gender;
  final int minAge;
  final int maxAge;
  final String casteId;
  final String religionId;
  final String denominationId;

  const QuickSearchProfileListScreen({
    super.key,
    required this.gender,
    required this.minAge,
    required this.maxAge,
    this.casteId = '',
    required this.religionId,
    required this.denominationId,
  });

  @override
  State<QuickSearchProfileListScreen> createState() =>
      _QuickSearchProfileListScreenState();
}

class _QuickSearchProfileListScreenState
    extends State<QuickSearchProfileListScreen> {
  int limit = 500;
  int offSet = 0;
  int profileCount = 0;
  List<QuickSearchProfile> profileList = [];

  final ScrollController _scrollController = ScrollController();

  final ApiService apiService = ApiService();

  Future<void> getProfiles(
    int limit,
    int offSet,
  ) async {
    try {
      var params = {
        "gender": widget.gender.value,
        "denomination2":
            (widget.religionId == '2') ? widget.denominationId : '',
        "denomination": (widget.religionId == '3') ? widget.denominationId : '',
        "minage": widget.minAge,
        "maxage": widget.maxAge,
        "caste_id": (widget.religionId == '2') ? '' : widget.casteId,
        "religion_id": widget.religionId,
        "limit": limit,
        "offset": offSet,
        "lang":
            (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getQuickSearch,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      QuickSearchResponseModel successResponse =
          QuickSearchResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.data != null) {
          profileList.addAll(successResponse.data!.first.profiles);
          profileCount = successResponse.data!.first.counts;
        }
        if (mounted) {
          setState(() {});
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getProfiles(limit, offSet);
    });
    onScroll();

    debugPrint('Quick Search Profiles Screen');
  }

  void onScroll() {
    _scrollController.addListener(() {
      var triggerFetchMoreSize =
          0.9 * _scrollController.position.maxScrollExtent;

      if (_scrollController.position.pixels > triggerFetchMoreSize) {
        if (profileCount > profileList.length) {
          getProfiles(limit, offSet + limit);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // _scrollController.addListener(() {
    //   var triggerFetchMoreSize =
    //       0.9 * _scrollController.position.maxScrollExtent;

    //   if (_scrollController.position.pixels > triggerFetchMoreSize) {
    //     if (profileCount > profileList.length) {
    //       getProfiles(limit, offSet + limit);
    //     }
    //   }
    // });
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
                child: Text(
                  AppLocalizations.of(context).quicksearch,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: appThemeMerunColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
            profileList.isNotEmpty
                ? Expanded(
                    child: ListView.builder(
                      //controller: _scrollController,
                      itemBuilder: (context, index) {
                        debugPrint(
                          'Profile is ererr${profileList[index].profileName}',
                        );
                        return quickSearchProfileCard(
                          context: context,
                          regId: profileList[index].registerId ?? '',
                          imgUrl: profileList[index].path ?? '',
                          age:
                              '${profileList[index].age} ${AppLocalizations.of(context).yrs}',
                          job: profileList[index].occupation ?? '',
                          caste: profileList[index].casteName ?? '',
                          profileId: profileList[index].profileId ?? '',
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
