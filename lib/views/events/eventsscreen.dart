import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/models/eventsresponsemodel.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/parichyavedikaevent/eventloginscreen.dart';
import 'package:pellipandiri/sharemyprofilescreen.dart';
import 'package:pellipandiri/viewcomponents/horizontalimagelistview.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  List<String> mceventImagesList = [];
  List<String> pveventImagesList = [];
  final ApiService apiService = ApiService();

  Future<void> getMCEventsDataFromAPI() async {
    try {
      EasyLoading.show();
      var params = {
        "event_name": "mc",
        "lang": ApiConstants.languageId,
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.events,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      EventsResponseModel successResponse = EventsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          mceventImagesList = successResponse.data ?? [];
        });
        getPVEventsDataFromAPI();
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

  Future<void> getPVEventsDataFromAPI() async {
    try {
      EasyLoading.show();
      var params = {
        "event_name": "pv",
        "lang": ApiConstants.languageId,
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.events,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      EventsResponseModel successResponse = EventsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          pveventImagesList = successResponse.data ?? [];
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

  @override
  void initState() {
    super.initState();
    debugPrint('Events Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getMCEventsDataFromAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: titleWithDecorationBottom(
                context, AppLocalizations.of(context).parichayavedika),
          ),
          Text(
            AppLocalizations.of(context)
                .eenadupellipandiriparichayavedikaisauniqueserviceofferedbyeenadupellipandiri,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
          ),
          const SizedBox(
            height: 24.0,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                AppLocalizations.of(context).toregisterforourevents,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(
                width: 6.0,
              ),

              //Click Here Button
              ElevatedButton(
                onPressed: () {
                  debugPrint('Click here tapped');
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (_) => const Eventloginscreen(),
                  //   ),
                  // );
                  Navigator.of(context).pushNamed(
                    AppRoutes().eventRegistration,
                  );
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(appThemeMerunColor),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context).clickhere,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: appThemeYellowBgColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
          titleWithDecorationBottom(
            context,
            AppLocalizations.of(context).forthcomingparichayavedikas,
          ),
          // Text(
          //   AppLocalizations.of(context).comingsoon,
          //   textAlign: TextAlign.center,
          //   style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          //         color: Colors.black,
          //         fontWeight: FontWeight.bold,
          //       ),
          // ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: appThemeYellowBgColor.withOpacity(0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                // Heart Icon + Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: appThemeMerunColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.groups,
                        color: appThemeMerunColor,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppLocalizations.of(context).virtualParichayaTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Description
                Text(
                  AppLocalizations.of(context).virtualParichayaDesc,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[800],
                    fontSize: 15,
                    height: 1.6,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 28),

                // Clean Buy Now Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(
                      AppRoutes().packages,
                      arguments: {'selectedIndex': 3},
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appThemeMerunColor,
                    foregroundColor: appThemeYellowBgColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 6,
                    shadowColor: appThemeMerunColor.withOpacity(0.4),
                  ),
                  child: Text(
                    AppLocalizations.of(context).buynow,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
          titleWithDecorationBottom(
            context,
            AppLocalizations.of(context).parichayavedikaphotosgallery,
          ),
          SizedBox(
            // height: 256.0,
            height: MediaQuery.sizeOf(context).width <= 480 ? 256 : 350,
            child: HorizontalImagesListView(
              imagesList: pveventImagesList,
            ),
          ),
          titleWithDecorationBottom(
            context,
            AppLocalizations.of(context).mediacoverage,
          ),

          SizedBox(
            // height: 256.0,
            height: MediaQuery.sizeOf(context).width <= 480 ? 256 : 350,
            child: HorizontalImagesListView(
              imagesList: mceventImagesList,
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          joinyTheFamilyBanner(context),
        ],
      ),
    );
  }
}

Widget titleWithDecorationBottom(BuildContext context, String title) {
  return Column(
    //crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const SizedBox(
        height: kDefaultPadding,
      ),
      Center(
        child: Text(
          title,
          //textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: appThemeMerunColor,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
      Image.asset('assets/headingline.png'),
      /* 
                  “Eenadu Pellipandiri Parichaya Vedika” is a unique service offered by Eenadu Pellipandiri, This unique interactive feature is specially designed for prospective brides and bridegrooms of same religion and same community to meet and select their life partners in an interactive session arranged by Eenadu Pellipandiri.
                  */
      const SizedBox(
        height: kDefaultPadding,
      ),
    ],
  );
}





// Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Card(
//                 elevation: 20,
//                 shadowColor: Colors.black38,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(28)),
//                 child: Container(
//                   padding: const EdgeInsets.all(28),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(28),
//                     gradient: LinearGradient(
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       colors: [
//                         Colors.white,
//                         Colors.amber.shade50.withOpacity(0.6)
//                       ],
//                     ),
//                     border: Border.all(
//                         color: Colors.amber.shade600.withOpacity(0.6),
//                         width: 2),
//                   ),
//                   child: Column(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF6B0D0D).withOpacity(0.15),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(Icons.groups,
//                             size: 60, color: Color(0xFF6B0D0D)),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         "Virtual Parichaya Vedika",
//                         style: Theme.of(context)
//                             .textTheme
//                             .headlineMedium!
//                             .copyWith(
//                               color: const Color(0xFF6B0D0D),
//                               fontWeight: FontWeight.bold,
//                             ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 16),
//                       Text(
//                         "Meet your life partner in our exclusive Virtual Parichaya Vedika!\nInteract with verified profiles from your community in a safe & guided session.",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.grey[800],
//                           height: 1.7,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       const SizedBox(height: 32),
//                       ElevatedButton(
//                         onPressed: () {
//                           Navigator.of(context).pushNamed(
//                             AppRoutes().packages,
//                             arguments: {'selectedIndex': 3},
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF6B0D0D),
//                           foregroundColor: Colors.amber.shade700,
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 60, vertical: 20),
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(30)),
//                           elevation: 15,
//                         ),
//                         child: Text(
//                           AppLocalizations.of(context).buynow.toUpperCase(),
//                           style: const TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 2,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),