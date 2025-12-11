import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getmessageshomegenresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/providers/home_screen_provider.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/sharemyprofilescreen.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/afterlogin/membership/membershipscreen.dart';
import 'package:pellipandiri/views/afterlogin/messages/mymessagespage.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/afterlogin/verifyemailmobile/verifyemailscreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/popups/homescreenprofilecompletepopup.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
//AppLocalizations.of(context).yes,

void showLogoutAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.logout, size: 40, color: Colors.redAccent),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context).areyousureyouwanttologout,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        AppLocalizations.of(context).no,
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        SecureStorageService().deleteAll();
                        Provider.of<HomeScreenProvider>(context, listen: false)
                            .onLogOut();
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            AppRoutes().loginRegisterSkip, (route) => false);
                      },
                      child: Text(
                        AppLocalizations.of(context).yes,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

Widget mailTitleWithCount(
  BuildContext context,
  String title,
  bool isBgColor,
) {
  return Container(
    color: isBgColor ? HexColor('EBE5E5') : Colors.white,
    padding: const EdgeInsets.all(8.0),
    child: Text(
      title,
      textAlign: TextAlign.start,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
    ),
  );
}

Widget profileMailsSection({
  required BuildContext context,
  required bool isExpanded,
  required bool isInbox,
  required String expressInterestAccepted,
  required String expressInterestYetToRespond,
  required String expressInterestDeclined,
  required String myRequestsHoroscope,
  required String myRequestsPhoto,
  required String myRequestsPhone,
  required String messagesYetToRespond,
  required String messagesRead,
  required String messagesReplied,
  required String messagesDeclined,
  required String messagesNotReplied,
  required String fullView,
  required Function(
    int,
    String,
    String,
    int,
  ) onClick,
}) {
  return Card(
    elevation: 6.0,
    child: Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(36),
        ),
        border: Border.all(
          color: Colors.white,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            color: HexColor('204377'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.email_outlined,
                      color: Colors.white,
                      size: 32.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                      ),
                      child: Text(
                        isInbox
                            ? AppLocalizations.of(context).inbox
                            : AppLocalizations.of(context).send,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                      ),
                    )
                  ],
                ),
                Icon(
                  isExpanded
                      ? Icons.expand_more_outlined
                      : Icons.expand_less_outlined,
                  color: Colors.white,
                  size: 32.0,
                ),
              ],
            ),
          ),
          isExpanded
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    underLineText(
                        context,
                        isInbox
                            ? AppLocalizations.of(context)
                                .expressinterestreceived
                            : AppLocalizations.of(context).expressinterestsent),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 1 : 0,
                          isInbox
                              ? AppLocalizations.of(context)
                                  .expressinterestreceived
                              : AppLocalizations.of(context)
                                  .expressinterestsent,
                          isInbox ? 'inbox' : 'outbox',
                          0,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).accecpted} ($expressInterestAccepted)',
                        true,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 1 : 0,
                          isInbox
                              ? AppLocalizations.of(context)
                                  .expressinterestreceived
                              : AppLocalizations.of(context)
                                  .expressinterestsent,
                          isInbox ? 'inbox' : 'outbox',
                          1,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).yettorespond} ($expressInterestYetToRespond)',
                        false,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 1 : 0,
                          isInbox
                              ? AppLocalizations.of(context)
                                  .expressinterestreceived
                              : AppLocalizations.of(context)
                                  .expressinterestsent,
                          isInbox ? 'inbox' : 'outbox',
                          2,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).declined} ($expressInterestDeclined)',
                        true,
                      ),
                    ),
                    underLineText(
                      context,
                      isInbox
                          ? AppLocalizations.of(context).myrequestsreceived
                          : AppLocalizations.of(context).myrequestssent,
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 5 : 4,
                          isInbox
                              ? AppLocalizations.of(context).myrequestsreceived
                              : AppLocalizations.of(context).myrequestssent,
                          isInbox ? 'inbox' : 'outbox',
                          3,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).horoscope} ($myRequestsHoroscope)',
                        true,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 5 : 4,
                          isInbox
                              ? AppLocalizations.of(context).myrequestsreceived
                              : AppLocalizations.of(context).myrequestssent,
                          isInbox ? 'inbox' : 'outbox',
                          1,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).photo} ($myRequestsPhoto)',
                        false,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 5 : 4,
                          isInbox
                              ? AppLocalizations.of(context).myrequestsreceived
                              : AppLocalizations.of(context).myrequestssent,
                          isInbox ? 'inbox' : 'outbox',
                          2,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).phone} ($myRequestsPhone)',
                        true,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 5 : 4,
                          isInbox
                              ? AppLocalizations.of(context).myrequestsreceived
                              : AppLocalizations.of(context).myrequestssent,
                          isInbox ? 'inbox' : 'outbox',
                          0,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).fullview} ($fullView)',
                        false,
                      ),
                    ),
                    underLineText(
                      context,
                      isInbox
                          ? AppLocalizations.of(context).messagesreceived
                          : AppLocalizations.of(context).messagessent,
                    ),
                    isInbox
                        ? InkWell(
                            onTap: () {
                              onClick(
                                isInbox ? 3 : 2,
                                isInbox
                                    ? AppLocalizations.of(context)
                                        .messagesreceived
                                    : AppLocalizations.of(context).messagessent,
                                isInbox ? 'inbox' : 'outbox',
                                0,
                              );
                            },
                            child: mailTitleWithCount(
                              context,
                              ' ${AppLocalizations.of(context).yettorespond} ($messagesYetToRespond)',
                              true,
                            ),
                          )
                        : const SizedBox(),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 3 : 2,
                          isInbox
                              ? AppLocalizations.of(context).messagesreceived
                              : AppLocalizations.of(context).messagessent,
                          isInbox ? 'inbox' : 'outbox',
                          1,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).read} ($messagesRead)',
                        false,
                      ),
                    ),
                    isInbox
                        ? const SizedBox()
                        : InkWell(
                            onTap: () {
                              onClick(
                                isInbox ? 3 : 2,
                                isInbox
                                    ? AppLocalizations.of(context)
                                        .messagesreceived
                                    : AppLocalizations.of(context).messagessent,
                                isInbox ? 'inbox' : 'outbox',
                                0,
                              );
                            },
                            child: mailTitleWithCount(
                              context,
                              ' ${AppLocalizations.of(context).notread} ($messagesYetToRespond)',
                              false,
                            ),
                          ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 3 : 2,
                          isInbox
                              ? AppLocalizations.of(context).messagesreceived
                              : AppLocalizations.of(context).messagessent,
                          isInbox ? 'inbox' : 'outbox',
                          2,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).replied} ($messagesReplied)',
                        true,
                      ),
                    ),
                    isInbox
                        ? const SizedBox()
                        : InkWell(
                            onTap: () {
                              onClick(
                                isInbox ? 3 : 2,
                                isInbox
                                    ? AppLocalizations.of(context)
                                        .messagesreceived
                                    : AppLocalizations.of(context).messagessent,
                                isInbox ? 'inbox' : 'outbox',
                                0,
                              );
                            },
                            child: mailTitleWithCount(
                              context,
                              ' ${AppLocalizations.of(context).notreplied} ($messagesNotReplied)',
                              false,
                            ),
                          ),
                    InkWell(
                      onTap: () {
                        onClick(
                          isInbox ? 3 : 2,
                          isInbox
                              ? AppLocalizations.of(context).messagesreceived
                              : AppLocalizations.of(context).messagessent,
                          isInbox ? 'inbox' : 'outbox',
                          3,
                        );
                      },
                      child: mailTitleWithCount(
                        context,
                        ' ${AppLocalizations.of(context).declined} ($messagesDeclined)',
                        true,
                      ),
                    ),
                  ],
                )
              : const SizedBox(),
        ],
      ),
    ),
  );
}

Widget profileSection1(BuildContext context, UserModel userModel,
    List<UploadImagesData> profilePhotos) {
  final screenWidth = MediaQuery.of(context).size.width;
  final screenHeight = MediaQuery.of(context).size.height;
  debugPrint(userModel.toString());
  return Card(
    elevation: 6.0,
    child: Container(
      height: MediaQuery.sizeOf(context).width <= 480 ? 300 : 371,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
        // border: Border.all(
        //   color: Colors.white,
        //   width: 1,
        //   style: BorderStyle.solid,
        // ),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              (userModel.thumbnailpath != null)
                  ? Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.pink, // Set the border color here
                          width: 2.0, // Set the border width here
                        ),
                        borderRadius: BorderRadius.circular(
                            13.0), // Apply border radius here too
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                            11.0), // Apply slightly smaller border radius to image
                        child: Image.network(
                          userModel.path!,
                          //width: screenWidth / 2.4,
                          width: MediaQuery.sizeOf(context).width <= 480
                              ? 130
                              : 180,
                          height: MediaQuery.sizeOf(context).width <= 480
                              ? 140
                              : 190,
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Error in loading image $error');
                            return const Center(
                              child: SizedBox(
                                width: 130,
                                height: 140,
                                child: Icon(
                                  size: 100,
                                  Icons.person,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          },
                          headers: {"referer": ApiConstants.referVal},
                        ),
                      ),
                    )
                  : Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.pink, // Set the border color here
                          width: 2.0, // Set the border width here
                        ),
                        borderRadius: BorderRadius.circular(
                            13.0), // Apply border radius here too
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(11.0),
                        child: SizedBox(
                          width: 130,
                          height: 140,
                          child: GestureDetector(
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
                            child: const Icon(
                              size: 100,
                              Icons.person,
                              color: Color.fromARGB(255, 173, 225, 210),
                            ),
                          ),
                        ),
                      ),
                      // profilePhotos[0].prPhotoPath != null
                      //     ? ClipRRect(
                      //         borderRadius: BorderRadius.circular(
                      //             11.0), // Apply slightly smaller border radius to image
                      //         child: Image.network(
                      //           profilePhotos[0].prPhotoPath ?? "",
                      //           //width: screenWidth / 2.4,
                      //           width:
                      //               MediaQuery.sizeOf(context).width <= 480
                      //                   ? 130
                      //                   : 180,
                      //           height:
                      //               MediaQuery.sizeOf(context).width <= 480
                      //                   ? 140
                      //                   : 190,
                      //           fit: BoxFit.fill,
                      //           errorBuilder: (context, error, stackTrace) {
                      //             debugPrint(
                      //                 'Error in loading image $error');
                      //             return const Center(
                      //               child: SizedBox(
                      //                 width: 130,
                      //                 height: 140,
                      //                 child: Icon(
                      //                   size: 100,
                      //                   Icons.person,
                      //                   color: Colors.grey,
                      //                 ),
                      //               ),
                      //             );
                      //           },
                      //           headers: {"referer": ApiConstants.referVal},
                      //         ),
                      //       )
                      //     : ClipRRect(
                      //         borderRadius: BorderRadius.circular(11.0),
                      //         child: SizedBox(
                      //           width: 130,
                      //           height: 140,
                      //           child: GestureDetector(
                      //             onTap: () {
                      //               Navigator.of(context).push(
                      //                 MaterialPageRoute<void>(
                      //                   builder: (BuildContext context) =>
                      //                       const EditProfileScreen(
                      //                     firstIndex: 2,
                      //                   ), // Replace with your upload image screen
                      //                 ),
                      //               );
                      //             },
                      //             child: const Icon(
                      //               size: 100,
                      //               Icons.person,
                      //               color:
                      //                   Color.fromARGB(255, 173, 225, 210),
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                    ),
              MediaQuery.sizeOf(context).width <= 480
                  ? const SizedBox(
                      width: 5,
                    )
                  : const SizedBox(
                      width: 50,
                    ),
              Expanded(
                  child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Row(
                          children: [
                            Text(AppLocalizations.of(context).name,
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
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: appThemeMerunColor,
                                        )),
                            const SizedBox(
                              width: 35,
                            ),
                            Text(
                              ' :',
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
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: appThemeMerunColor,
                                      ),
                            )
                          ],
                        ),
                        Flexible(
                          child: Text(" ${userModel.name ?? '-'}",
                              overflow: TextOverflow.ellipsis,
                              style: MediaQuery.sizeOf(context).width <= 480
                                  ? Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.normal,
                                        color: Colors.black,
                                      )
                                  : Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 22,
                                        color: Colors.black,
                                      )),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Row(
                      children: [
                        Row(
                          children: [
                            Text(
                              AppLocalizations.of(context).profileid,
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
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: appThemeMerunColor,
                                      ),
                            ),
                            const SizedBox(
                              width: 13,
                            ),
                            Text(
                              "  : ",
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
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: appThemeMerunColor,
                                      ),
                            )
                          ],
                        ),
                        Text(userModel.profileId ?? '-',
                            style: MediaQuery.sizeOf(context).width <= 480
                                ? Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black,
                                    )
                                : Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                      fontSize: 22,
                                      color: Colors.black,
                                    ))
                      ],
                    ),

                    //   Row(
                    //   children: [
                    //     Expanded(child:Text('${AppLocalizations.of(context).profileid} : ',
                    //      style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.bold,
                    //               color: appThemeMerunColor,
                    //             ),) ),
                    //     Expanded(child: Text(userModel.profileId??'-',
                    //         style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.normal,
                    //               color: Colors.black,
                    //             ),))
                    //   ],
                    // ),
                    // RichText(
                    //   textAlign: TextAlign.start,
                    //   text: TextSpan(
                    //     children: <TextSpan>[
                    //       TextSpan(
                    //         text: '${AppLocalizations.of(context).name} : ',
                    //         style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.bold,
                    //               color: appThemeMerunColor,
                    //             ),
                    //       ),
                    //       TextSpan(
                    //         text: userModel.name,
                    //         style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.normal,
                    //               color: Colors.black,
                    //             ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const SizedBox(
                      height: 6,
                    ),
                    // RichText(
                    //   textAlign: TextAlign.start,
                    //   text: TextSpan(
                    //     children: <TextSpan>[
                    //       TextSpan(
                    //         text:
                    //             '${AppLocalizations.of(context).profileid} : ',
                    //         style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.bold,
                    //               color: appThemeMerunColor,
                    //             ),
                    //       ),
                    //       TextSpan(
                    //         text: userModel.profileId,
                    //         style: Theme.of(context)
                    //             .textTheme
                    //             .titleMedium
                    //             ?.copyWith(
                    //               fontWeight: FontWeight.normal,
                    //               color: Colors.black,
                    //             ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(height: 6,),
                    Row(
                      children: [
                        Text(AppLocalizations.of(context).mobileno,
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
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      color: appThemeMerunColor,
                                    )),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(":     ",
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
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      color: appThemeMerunColor,
                                    )),
                        Icon(
                          Icons.verified,
                          color: Colors.green,
                          size: screenWidth * 0.05,
                        )
                        // Expanded(
                        //   child: (userModel.isEmailVerified == '1')
                        //       ? Image.asset(
                        //           'assets/verified.png',
                        //           //width: 8.0,
                        //           height: 20,
                        //         )
                        //       : SizedBox(
                        //         height: 29,
                        //         width: 20,
                        //         child:
                        //         // TextButton(onPressed: (){
                        //         //   debugPrint('Email verify tapped');
                        //         //       Navigator.of(context).push(
                        //         //         MaterialPageRoute<void>(
                        //         //           builder: (BuildContext context) =>
                        //         //               const VerifyMobileScreen(),
                        //         //         ),
                        //         //       );
                        //         // }, child: const Text('Verify',style: TextStyle(fontSize: 11),))
                        //         PPCTextButton(
                        //             titleText:
                        //                 '${AppLocalizations.of(context).verify}?',
                        //             titleColor: HexColor('0F5CBF'),
                        //             bgColor: Colors.white,
                        //             borderColor: Colors.white,
                        //             padding: 0,
                        //             font: 9,
                        //             onClick: () {
                        //               debugPrint('Email verify tapped');
                        //               Navigator.of(context).push(
                        //                 MaterialPageRoute<void>(
                        //                   builder: (BuildContext context) =>
                        //                       const VerifyMobileScreen(),
                        //                 ),
                        //               );
                        //             }),
                        //       ),
                        // ),
                      ],
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Row(
                      children: [
                        Row(
                          children: [
                            Text(AppLocalizations.of(context).mailid,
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
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: appThemeMerunColor,
                                        )),
                            const SizedBox(
                              width: 30,
                            ),
                            Text(" :     ",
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
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: appThemeMerunColor,
                                        ))
                          ],
                        ),
                        // Text(
                        //   '${AppLocalizations.of(context).mobileno} : ',
                        //   style:
                        //       Theme.of(context).textTheme.titleMedium?.copyWith(
                        //             fontWeight: FontWeight.bold,
                        //             color: appThemeMerunColor,
                        //           ),
                        // ),
                        // Expanded(
                        //   child: Align(
                        //     alignment: Alignment.centerLeft,
                        //     child: Image.asset(
                        //       'assets/verified.png',
                        //       height: 14,
                        //       width: 14.0,
                        //     ),
                        //   ),
                        // ),
                        (userModel.isEmailVerified == '1')
                            ? Icon(
                                Icons.verified,
                                color: Colors.green,
                                size: screenWidth * 0.05,
                              )
                            :
                            //  SizedBox(
                            //   height: 29,
                            //   width: 20,
                            //   child: TextButton(onPressed: (){
                            //     debugPrint('Email verify tapped');
                            //         Navigator.of(context).push(
                            //           MaterialPageRoute<void>(
                            //             builder: (BuildContext context) =>
                            //                 const VerifyMobileScreen(),
                            //           ),
                            //         );
                            //   }, child: const Text('Verify',style: TextStyle(fontSize: 11),))
                            // )
                            SizedBox(
                                height: 29,
                                width: 80,
                                child: PPCTextButton(
                                    titleText:
                                        '${AppLocalizations.of(context).verify}?',
                                    titleColor: HexColor('0F5CBF'),
                                    bgColor: Colors.white,
                                    borderColor: Colors.white,
                                    padding: 0,
                                    font: 9,
                                    onClick: () {
                                      debugPrint('Email verify tapped');
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (BuildContext context) =>
                                              const VerifyEmailScreen(),
                                        ),
                                      );
                                    }),
                              ),
                      ],
                    ),
                    // Row(
                    //   children: [
                    //     Text(
                    //       '${AppLocalizations.of(context).mailid} : ',
                    //       style:
                    //           Theme.of(context).textTheme.titleMedium?.copyWith(
                    //                 fontWeight: FontWeight.bold,
                    //                 color: appThemeMerunColor,
                    //               ),
                    //     ),
                    //     (userModel.isEmailVerified == '1')
                    //         ? Image.asset(
                    //             'assets/verified.png',
                    //             width: 14.0,
                    //           )
                    //         : PPCTextButton(
                    //             titleText:
                    //                 '${AppLocalizations.of(context).verify}?',
                    //             titleColor: HexColor('0F5CBF'),
                    //             bgColor: Colors.white,
                    //             borderColor: Colors.white,
                    //             padding: 0,
                    //             onClick: () {
                    //               debugPrint('Email verify tapped');
                    //               Navigator.of(context).push(
                    //                 MaterialPageRoute<void>(
                    //                   builder: (BuildContext context) =>
                    //                       const VerifyEmailScreen(),
                    //                 ),
                    //               );
                    //             }),
                    //   ],
                    // ),
                    const SizedBox(
                      height: 6,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(AppLocalizations.of(context).idproof,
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
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: appThemeMerunColor,
                                        )),
                            const SizedBox(
                              width: 23,
                            ),
                            Text(" :     ",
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
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 22,
                                          color: appThemeMerunColor,
                                        ))
                          ],
                        ),
                        // Text(
                        //   '${AppLocalizations.of(context).mobileno} : ',
                        //   style:
                        //       Theme.of(context).textTheme.titleMedium?.copyWith(
                        //             fontWeight: FontWeight.bold,
                        //             color: appThemeMerunColor,
                        //           ),
                        // ),
                        // Expanded(
                        //   child: Align(
                        //     alignment: Alignment.centerLeft,
                        //     child: Image.asset(
                        //       'assets/verified.png',
                        //       height: 14,
                        //       width: 14.0,
                        //     ),
                        //   ),
                        // ),
                        (userModel.isIdProofVerified == 'Y')
                            ? Icon(
                                Icons.verified,
                                color: Colors.green,
                                size: screenWidth * 0.05,
                              )
                            : SizedBox(
                                height: 29,
                                width: 80,
                                child: PPCTextButton(
                                    titleText:
                                        '${AppLocalizations.of(context).verify}?',
                                    titleColor: HexColor('0F5CBF'),
                                    bgColor: Colors.white,
                                    borderColor: Colors.white,
                                    padding: 0,
                                    font: 9,
                                    onClick: () {
                                      debugPrint('ID Proof verify tapped');
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return const UploadIDProofPopup();
                                          });
                                    }),
                              ),
                      ],
                    ),

                    // Row(
                    //   children: [
                    //     Text(
                    //       '${AppLocalizations.of(context).idproof} : ',
                    //       style:
                    //           Theme.of(context).textTheme.titleMedium?.copyWith(
                    //                 fontWeight: FontWeight.bold,
                    //                 color: appThemeMerunColor,
                    //               ),
                    //     ),
                    //     (userModel.isIdProofVerified == 'Y')
                    //         ? Image.asset(
                    //             'assets/verified.png',
                    //             width: 14.0,
                    //           )
                    //         : PPCTextButton(
                    //             titleText:
                    //                 '${AppLocalizations.of(context).verify}?',
                    //             titleColor: HexColor('0F5CBF'),
                    //             bgColor: Colors.white,
                    //             borderColor: Colors.white,
                    //             padding: 0,
                    //             onClick: () {
                    //               debugPrint('ID Proof verify tapped');
                    //               showDialog(
                    //                   context: context,
                    //                   builder: (context) {
                    //                     return const UploadIDProofPopup();
                    //                   });
                    //             }),
                    //   ],
                    // ),
                  ],
                ),
              ))
            ],
          ),
        ),
        // const SizedBox(
        //   height: kDefaultPadding / 3,

        // int.parse(userModel.memberStatus ?? '0') > 0
        //     ?
        //     Padding(
        //        padding: const EdgeInsets.only(left: 14),
        //         child: SizedBox(
        //           height: 80,
        //           child: ListView.builder(
        //             scrollDirection: Axis.horizontal,
        //             itemBuilder: (context, index) {
        //               return Padding(
        //                 padding: const EdgeInsets.symmetric(
        //                   vertical: 6.0,
        //                   horizontal: 8.0,
        //                 ),
        //                 child: Container(
        //                   decoration: BoxDecoration(
        //                     border: Border.all(
        //                       color: Colors.pink, // Set the border color here
        //                       width: 2.0, // Set the border width here
        //                     ),
        //                     borderRadius: BorderRadius.circular(
        //                         13.0), // Apply border radius here too
        //                   ),
        //                   child: ClipRRect(
        //                     borderRadius: BorderRadius.circular(11.0),
        //                     child: Image.network(
        //                       profilePhotos[index].prPhotoPath ?? '',
        //                       width: 51,
        //                       // height: 45,
        //                       fit: BoxFit.fill,
        //                       errorBuilder: (context, error, stackTrace) {
        //                         debugPrint('Error in loading image $error');
        //                         return const Center(
        //                           child: Icon(
        //                             Icons.error,
        //                           ),
        //                         );
        //                       },
        //                       headers: {"referer": ApiConstants.referVal},
        //                     ),
        //                   ),
        //                 ),
        //               );
        //             },
        //             itemCount: profilePhotos.length ,
        //           ),
        //         ),
        //       )
        //     // It is showing when free user is login .
        //     : Padding(
        //         padding: const EdgeInsets.only(left: 24),
        //         child: SizedBox(
        //           height: 80,
        //           child: ListView.builder(
        //             scrollDirection: Axis.horizontal,
        //             itemBuilder: (context, index) {
        //               return Column(
        //                 children: [
        //                   Container(
        //                     decoration: BoxDecoration(
        //                       border: Border.all(
        //                         color: Colors
        //                             .black, // Set the border color here
        //                         width: 2.0, // Set the border width here
        //                       ),
        //                       //color: appThemeMerunColor,
        //                       borderRadius: BorderRadius.circular(
        //                           13.0), // Apply border radius here too
        //                     ),
        //                     child: GestureDetector(
        //                       onTap: () {
        //                         Navigator.of(context).push(
        //                           MaterialPageRoute<void>(
        //                             builder: (BuildContext context) =>
        //                                 const PackagesScreen(),
        //                           ),
        //                         );
        //                       },
        //                       child: const SizedBox(
        //                           height: 40,
        //                           width: 40,
        //                           child: Icon(Icons.add)),
        //                     ),
        //                   ),
        //                   const SizedBox(
        //                     height: 4,
        //                   ),
        //                   Text(
        //                     'Add photo',
        //                     style: TextStyle(
        //                       fontSize: 10,
        //                       color: appThemeMerunColor,
        //                     ),
        //                   ),
        //                    const SizedBox(
        //                     width: 62,
        //                   ),

        //                 ],
        //               );

        //             },
        //             itemCount: profilePhotos.length,

        //           ),
        //         ),
        //       )

        // This is for pais user only

        int.parse(userModel.memberStatus ?? '0') > 0
            ? Padding(
                padding: const EdgeInsets.only(left: 14),
                child: SizedBox(
                  height: MediaQuery.sizeOf(context).width <= 480 ? 90 : 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: profilePhotos.length +
                        (2 -
                            profilePhotos
                                .length), // Allow adding photos up to a total of 3
                    itemBuilder: (context, index) {
                      if (index < profilePhotos.length) {
                        // Display existing photos

                        //]print("profilePhotos.lengthttttttttttttttttt$profilePhotos.length " );
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 6.0,
                            horizontal: 8.0,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.pink, // Set the border color here
                                width: 2.0, // Set the border width here
                              ),
                              borderRadius: BorderRadius.circular(
                                  13.0), // Apply border radius here too
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(11.0),
                              child: Image.network(
                                profilePhotos[index].prPhotoPath ?? '',
                                width: MediaQuery.sizeOf(context).width <= 480
                                    ? 51
                                    : 72,
                                height: MediaQuery.sizeOf(context).width <= 480
                                    ? 51
                                    : 51,
                                fit: BoxFit.fill,
                                errorBuilder: (context, error, stackTrace) {
                                  debugPrint('Error in loading image $error');
                                  return const Center(
                                    child: Icon(
                                      Icons.error,
                                    ),
                                  );
                                },
                                headers: {"referer": ApiConstants.referVal},
                              ),
                            ),
                          ),
                        );
                      } else {
                        // Show option to add a new photo if less than 3 photos are present
                        return Column(
                          children: [
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      Colors.pink, // Set the border color here
                                  width: 2.0, // Set the border width here
                                ),
                                borderRadius: BorderRadius.circular(
                                    13.0), // Apply border radius here too
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  // Navigate to the upload image screen or open image picker
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (BuildContext context) =>
                                          const EditProfileScreen(
                                        firstIndex: 2,
                                      ), // Replace with your upload image screen
                                    ),
                                  );
                                },
                                child: SizedBox(
                                  height:
                                      MediaQuery.sizeOf(context).width <= 480
                                          ? 51
                                          : 60,
                                  width: 40,
                                  child: Icon(Icons.camera_alt, size: 30),
                                ),
                              ),
                            ),
                            // const SizedBox(
                            //   height: 5,
                            // ),
                            Text(AppLocalizations.of(context).addphoto,
                                style: MediaQuery.sizeOf(context).width <= 480
                                    ? const TextStyle()
                                    : const TextStyle(fontSize: 18)
                                // 'Add photo',

                                ),
                            const SizedBox(
                              width: 62,
                            ),
                          ],
                        );
                      }
                    },
                  ),
                ),
              )
            // When user is free
            : Padding(
                padding: const EdgeInsets.only(left: 11),
                child: SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 2, // Only one item for "Add photo"
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {
                              EasyLoading.showToast(AppLocalizations.of(context)
                                  .kindlyupgradetouploadmorephotos);

                              // Navigator.of(context).push(
                              //   MaterialPageRoute<void>(
                              //     builder: (BuildContext context) =>
                              //         const PackagesScreen(),
                              //   ),
                              // );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(13.0),
                              ),
                              child: const SizedBox(
                                height: 51,
                                width: 40,
                                child: Icon(Icons.camera_alt, size: 30),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(AppLocalizations.of(context).addphoto
                              //'Add photo',
                              ),
                          const SizedBox(width: 62),
                        ],
                      );
                    },
                  ),
                ),
              ),
      ]
          // children: [
          //   Row(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //       (userModel.thumbnailpath != null)
          //           ?Image.network(
          //               userModel.thumbnailpath!,
          //               width: screenWidth / 2,
          //               height: 200,
          //               fit: BoxFit.contain,
          //               errorBuilder: (context, error, stackTrace) {
          //                 debugPrint('Error in loading image $error');
          //                 return const Center(
          //                   child: Icon(
          //                     Icons.error,
          //                   ),
          //                 );
          //               },
          //               headers: {"referer": ApiConstants.referVal},
          //             )
          //           : SizedBox(
          //               width: screenWidth / 2,
          //               height: 200,
          //               child: const Icon(Icons.error),
          //             ),
          //       Expanded(
          //           child: Padding(
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
          //         child: Column(
          //           crossAxisAlignment: CrossAxisAlignment.start,
          //           mainAxisAlignment: MainAxisAlignment.start,
          //           children: [
          //             RichText(
          //               textAlign: TextAlign.start,
          //               text: TextSpan(
          //                 children: <TextSpan>[
          //                   TextSpan(
          //                     text: '${AppLocalizations.of(context).name} : ',
          //                     style: Theme.of(context)
          //                         .textTheme
          //                         .titleMedium
          //                         ?.copyWith(
          //                           fontWeight: FontWeight.bold,
          //                           color: appThemeMerunColor,
          //                         ),
          //                   ),
          //                   TextSpan(
          //                     text: userModel.name,
          //                     style: Theme.of(context)
          //                         .textTheme
          //                         .titleMedium
          //                         ?.copyWith(
          //                           fontWeight: FontWeight.normal,
          //                           color: Colors.black,
          //                         ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //             RichText(
          //               textAlign: TextAlign.start,
          //               text: TextSpan(
          //                 children: <TextSpan>[
          //                   TextSpan(
          //                     text:
          //                         '${AppLocalizations.of(context).profileid} : ',
          //                     style: Theme.of(context)
          //                         .textTheme
          //                         .titleMedium
          //                         ?.copyWith(
          //                           fontWeight: FontWeight.bold,
          //                           color: appThemeMerunColor,
          //                         ),
          //                   ),
          //                   TextSpan(
          //                     text: userModel.profileId,
          //                     style: Theme.of(context)
          //                         .textTheme
          //                         .titleMedium
          //                         ?.copyWith(
          //                           fontWeight: FontWeight.normal,
          //                           color: Colors.black,
          //                         ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //             Row(
          //               children: [
          //                 Text(
          //                   '${AppLocalizations.of(context).mobileno} : ',
          //                   style:
          //                       Theme.of(context).textTheme.titleMedium?.copyWith(
          //                             fontWeight: FontWeight.bold,
          //                             color: appThemeMerunColor,
          //                           ),
          //                 ),
          //                 Image.asset(
          //                   'assets/verified.png',
          //                   width: 14.0,
          //                 ),
          //               ],
          //             ),
          //             Row(
          //               children: [
          //                 Text(
          //                   '${AppLocalizations.of(context).mailid} : ',
          //                   style:
          //                       Theme.of(context).textTheme.titleMedium?.copyWith(
          //                             fontWeight: FontWeight.bold,
          //                             color: appThemeMerunColor,
          //                           ),
          //                 ),
          //                 (userModel.isEmailVerified == '1')
          //                     ? Image.asset(
          //                         'assets/verified.png',
          //                         width: 14.0,
          //                       )
          //                     : PPCTextButton(
          //                         titleText:
          //                             '${AppLocalizations.of(context).verify}?',
          //                         titleColor: HexColor('0F5CBF'),
          //                         bgColor: Colors.white,
          //                         borderColor: Colors.white,
          //                         padding: 0,
          //                         onClick: () {
          //                           debugPrint('Email verify tapped');
          //                           Navigator.of(context).push(
          //                             MaterialPageRoute<void>(
          //                               builder: (BuildContext context) =>
          //                                   const VerifyEmailScreen(),
          //                             ),
          //                           );
          //                         }),
          //               ],
          //             ),
          //             Row(
          //               children: [
          //                 Text(
          //                   '${AppLocalizations.of(context).idproof} : ',
          //                   style:
          //                       Theme.of(context).textTheme.titleMedium?.copyWith(
          //                             fontWeight: FontWeight.bold,
          //                             color: appThemeMerunColor,
          //                           ),
          //                 ),
          //                 (userModel.isIdProofVerified == 'Y')
          //                     ? Image.asset(
          //                         'assets/verified.png',
          //                         width: 14.0,
          //                       )
          //                     : PPCTextButton(
          //                         titleText:
          //                             '${AppLocalizations.of(context).verify}?',
          //                         titleColor: HexColor('0F5CBF'),
          //                         bgColor: Colors.white,
          //                         borderColor: Colors.white,
          //                         padding: 0,
          //                         onClick: () {
          //                           debugPrint('ID Proof verify tapped');
          //                           showDialog(
          //                               context: context,
          //                               builder: (context) {
          //                                 return const UploadIDProofPopup();
          //                               });
          //                         }),
          //               ],
          //             ),
          //           ],
          //         ),
          //       ))
          //     ],
          //   ),
          //   const SizedBox(
          //     height: kDefaultPadding / 3,
          //   ),
          //   SizedBox(
          //     height: 80,
          //     child: ListView.builder(
          //       scrollDirection: Axis.horizontal,
          //       itemBuilder: (context, index) {
          //         return Padding(
          //           padding: const EdgeInsets.symmetric(
          //             vertical: 6.0,
          //             horizontal: 4.0,
          //           ),
          //           child: Image.network(
          //             profilePhotos[index].prPhotoPath ?? '',
          //             width: 64,
          //             height: 64,
          //             fit: BoxFit.contain,
          //             errorBuilder: (context, error, stackTrace) {
          //               debugPrint('Error in loading image $error');
          //               return const Center(
          //                 child: Icon(
          //                   Icons.error,
          //                 ),
          //               );
          //             },
          //             headers: {"referer": ApiConstants.referVal},
          //           ),
          //         );
          //       },
          //       itemCount: profilePhotos.length,
          //     ),
          //   ),
          // ],

          ),
    ),
  );
}

Widget profileUpdateButton(
  BuildContext context,
  String titletext,
  Icon buttonIcon,
  Color bgColor,
) {
  double screenWidth = MediaQuery.of(context).size.width * 0.9;

  return Container(
    width: screenWidth / 2,
    height: screenWidth / 2.7,
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: const BorderRadius.all(
        Radius.circular(16),
      ),
      border: Border.all(
        color: Colors.white,
        width: 2,
        style: BorderStyle.solid,
      ),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        buttonIcon,
        TextButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              bgColor,
            ),
          ),
          onPressed: null,
          child: Text(
            titletext,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
          ),
        )
      ],
    ),
  );
}

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({
    super.key,
  });

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  UserModel loggedInUser = UserModel();

  void loadLoggedInUserInfo() async {
    String loggedInUserInfo =
        await SecureStorageService().getValueForKey(userInfo);
    debugPrint('*** \n loggedInUserInfo ===> $loggedInUserInfo \n');
    if (loggedInUserInfo.isNotEmpty) {
      loggedInUser = UserModel.fromJson(
        jsonDecode(
          loggedInUserInfo,
        ),
      );
    }
    debugPrint(
      '*** \n logged In User ===> ${loggedInUser.registerId} ${loggedInUser.name} \n',
    );
    getDataFromAPI();
  }

  bool isInboxSectionExpanded = true;
  bool isSendSectionExpanded = true;

  Map<String, int>? messagesData;

  List<UploadImagesData> profilePhotos = [];

  final ApiService apiService = ApiService();

  void getProfilePhotos(String imageId) async {
    var params = {
      "img": imageId,
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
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
        profilePhotos = successResponse.data ?? [];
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

  Future<void> getDataFromAPI() async {
    var params = {
      "memberid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      // EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getmessageshomegen,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetMessagesHomeGenResponseModel successResponse =
          GetMessagesHomeGenResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          messagesData = successResponse.data?.first;
        });
        getProfilePhotos('1');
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

  void gotoMessagesScreen({
    required int messageSection,
    required String messageTitle,
    required String msgboxcategory,
    required int inboxtype,
  }) {
    debugPrint('Goto Messages Screen based on click');
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => MyMessagesScreen(
          messageSection: messageSection,
          messageTitle: messageTitle,
          msgboxcategory: msgboxcategory, //'inbox', //: 'outbox',
          subCatIndex: inboxtype,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    debugPrint('My Profile Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadLoggedInUserInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(19)),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          backgroundColor: appThemeMerunColor,
          foregroundColor: appThemeYellowBgColor,
          elevation: 0,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ShareMyprofile()),
            );
          },
          icon: const Icon(Icons.share),
          label: const Text("Share Profile"),
        ),
      ),
      body: SafeArea(
        child: Scrollbar(
          thickness: 10.0,
          trackVisibility: true,
          thumbVisibility: true,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Container(
              padding: const EdgeInsets.all(0.0),
              child: (messagesData != null)
                  ? Column(
                      children: [
                        Center(
                          child: titleWithDecorationBottom(
                              context, AppLocalizations.of(context).myprofile),
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        profileSection1(context, loggedInUser, profilePhotos),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        const EditProfileScreen(
                                      firstIndex: 0,
                                    ),
                                  ),
                                );
                              },
                              child: profileUpdateButton(
                                context,
                                AppLocalizations.of(context).editprofile,
                                const Icon(
                                  Icons.person_outlined,
                                  color: Colors.white,
                                  size: 40.0,
                                ),
                                HexColor('FFA922'),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        const EditProfileScreen(
                                      firstIndex: 1,
                                    ),
                                  ),
                                );
                              },
                              child: profileUpdateButton(
                                context,
                                AppLocalizations.of(context)
                                    .editpartnerpreference,
                                const Icon(
                                  Icons.people_outline_outlined,
                                  color: Colors.white,
                                  size: 40.0,
                                ),
                                HexColor('A2D037'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            // const Padding(padding: EdgeInsets.only(left: 20)),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        const EditProfileScreen(
                                      firstIndex: 3,
                                    ),
                                  ),
                                );
                              },
                              child: profileUpdateButton(
                                context,
                                AppLocalizations.of(context).addorupdateidproof,
                                const Icon(
                                  Icons.badge_outlined,
                                  color: Colors.white,
                                  size: 40.0,
                                ),
                                HexColor('38E09E'),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (BuildContext context) =>
                                        const MembershipScreen(),
                                  ),
                                );
                              },
                              child: profileUpdateButton(
                                context,
                                AppLocalizations.of(context).mymembership,
                                const Icon(
                                  Icons.card_membership_outlined,
                                  color: Colors.white,
                                  size: 40.0,
                                ),
                                HexColor('CF3731'),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              isInboxSectionExpanded = !isInboxSectionExpanded;
                            });
                          },
                          child:
                              //  profileMailsSection(
                              //   context,
                              //   isInboxSectionExpanded,
                              //   true,
                              // ),
                              profileMailsSection(
                            context: context,
                            isExpanded: isInboxSectionExpanded,
                            isInbox: true,
                            expressInterestAccepted:
                                messagesData!['inacc'].toString(),
                            expressInterestYetToRespond:
                                messagesData!['inpen'].toString(),
                            expressInterestDeclined:
                                messagesData!['indec'].toString(),
                            myRequestsHoroscope:
                                messagesData!['inhoro'].toString(),
                            myRequestsPhoto:
                                messagesData!['inphoto'].toString(),
                            myRequestsPhone:
                                messagesData!['inphone'].toString(),
                            messagesYetToRespond:
                                messagesData!['innew'].toString(),
                            messagesRead: messagesData!['inread'].toString(),
                            messagesReplied:
                                messagesData!['inreply'].toString(),
                            messagesDeclined:
                                messagesData!['indeclined'].toString(),
                            messagesNotReplied:
                                messagesData!['innew'].toString(),
                            fullView: messagesData!['infullview'].toString(),
                            onClick: (
                              messageSection,
                              messageTitle,
                              msgboxcategory,
                              inboxtype,
                            ) {
                              gotoMessagesScreen(
                                messageSection: messageSection,
                                messageTitle: messageTitle,
                                msgboxcategory: msgboxcategory,
                                inboxtype: inboxtype,
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              isSendSectionExpanded = !isSendSectionExpanded;
                            });
                          },
                          child: profileMailsSection(
                            context: context,
                            isExpanded: isSendSectionExpanded,
                            isInbox: false,
                            expressInterestAccepted:
                                messagesData!['outacc'].toString(),
                            expressInterestYetToRespond:
                                messagesData!['outpen'].toString(),
                            expressInterestDeclined:
                                messagesData!['outdec'].toString(),
                            myRequestsHoroscope:
                                messagesData!['outhoro'].toString(),
                            myRequestsPhoto:
                                messagesData!['outphoto'].toString(),
                            myRequestsPhone:
                                messagesData!['outphone'].toString(),
                            messagesYetToRespond:
                                messagesData!['outnew'].toString(),
                            messagesRead: messagesData!['outread'].toString(),
                            messagesReplied:
                                messagesData!['outreply'].toString(),
                            messagesDeclined:
                                messagesData!['outdeclined'].toString(),
                            messagesNotReplied:
                                messagesData!['outnoreply'].toString(),
                            fullView: messagesData!['outfullview'].toString(),
                            onClick: (
                              messageSection,
                              messageTitle,
                              msgboxcategory,
                              inboxtype,
                            ) {
                              gotoMessagesScreen(
                                messageSection: messageSection,
                                messageTitle: messageTitle,
                                msgboxcategory: msgboxcategory,
                                inboxtype: inboxtype,
                              );
                            },
                          ),
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        PPleadingIconTextButton(
                          titleText: AppLocalizations.of(context).logout,
                          onClick: () {
                            debugPrint('user logout');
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
                        ),
                        const SizedBox(
                          height: kDefaultPadding,
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Center(
                          child: titleWithDecorationBottom(
                              context, AppLocalizations.of(context).myprofile),
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        ProfileShimmerLoader(
                          screenWidth: MediaQuery.of(context).size.width,
                          screenHeight: MediaQuery.of(context).size.height,
                        ),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        ButtonsShimmerLoader(),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        ButtonsShimmerLoader(),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        MailsSectionShimmerLoader(),
                        const SizedBox(
                          height: kDefaultPadding / 2,
                        ),
                        MailsSectionShimmerLoader(),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shimmer loader for the profile section while data is loading
class ProfileShimmerLoader extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;

  const ProfileShimmerLoader({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6.0,
      child: Container(
        height: MediaQuery.sizeOf(context).width <= 480 ? 300 : 371,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width:
                          MediaQuery.sizeOf(context).width <= 480 ? 130 : 180,
                      height:
                          MediaQuery.sizeOf(context).width <= 480 ? 140 : 190,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11.0),
                        border: Border.all(
                          color: Colors.grey[300]!,
                          width: 2.0,
                        ),
                      ),
                    ),
                    MediaQuery.sizeOf(context).width <= 480
                        ? const SizedBox(width: 5)
                        : const SizedBox(width: 50),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4.0,
                          vertical: 2.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 20,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              margin: const EdgeInsets.only(bottom: 12),
                            ),
                            Container(
                              height: 20,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              margin: const EdgeInsets.only(bottom: 12),
                            ),
                            Container(
                              height: 20,
                              width: 200,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              margin: const EdgeInsets.only(bottom: 12),
                            ),
                            Container(
                              height: 20,
                              width: 250,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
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
}

/// Shimmer loader for the mails/messages section while data is loading
class MailsSectionShimmerLoader extends StatelessWidget {
  const MailsSectionShimmerLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6.0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(36),
          ),
          border: Border.all(
            color: Colors.white,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                color: Colors.grey[300],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 32,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: List.generate(
                    3,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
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
}

/// Shimmer loader for action buttons while data is loading
class ButtonsShimmerLoader extends StatelessWidget {
  const ButtonsShimmerLoader({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width * 0.9;

    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            width: screenWidth / 2,
            height: screenWidth / 2.7,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.all(
                Radius.circular(16),
              ),
            ),
          ),
          Container(
            width: screenWidth / 2,
            height: screenWidth / 2.7,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.all(
                Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
