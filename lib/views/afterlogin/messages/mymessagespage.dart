// // import 'dart:ui';

// // import 'package:flutter/foundation.dart';
// // import 'package:flutter/material.dart';
// // import 'package:hexcolor/hexcolor.dart';
// // import 'package:intl/intl.dart';
// // import 'package:pellipandiri/constants/appconstants.dart';
// // import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
// // import 'package:pellipandiri/models/getmessagesresponsemodel.dart';
// // import 'package:pellipandiri/models/getpersonalmessagesresponsemodel.dart';
// // import 'package:pellipandiri/models/getrequestsresponsemodel.dart';
// // import 'package:pellipandiri/models/matchescountresponsemodel.dart';
// // import 'package:pellipandiri/services/appsingletonclass.dart';
// // import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
// // import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
// // import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
// // import 'package:data_table_2/data_table_2.dart';

// // import 'dart:convert';
// // import 'package:flutter_easyloading/flutter_easyloading.dart';
// // import 'package:http/http.dart';
// // import 'package:pellipandiri/services/apiconstants.dart';
// // import 'package:pellipandiri/services/apiservice.dart';
// // import 'package:pellipandiri/services/apierrors.dart';
// // import 'package:pellipandiri/views/afterlogin/memberinformation/memberchatwidget.dart';
// // import 'package:pellipandiri/views/popups/messagepopup.dart';
// // import 'package:pellipandiri/l10n/app_localizations.dart';
// // //AppLocalizations.of(context).yes,

// // class MyMessagesScreen extends StatefulWidget {
// //   final int messageSection;
// //   final String messageTitle;
// //   final String msgboxcategory;
// //   final int subCatIndex;
// //   const MyMessagesScreen({
// //     super.key,
// //     required this.messageSection,
// //     required this.messageTitle,
// //     required this.msgboxcategory,
// //     required this.subCatIndex,
// //   });
// //   @override
// //   State<MyMessagesScreen> createState() => _MyMessagesScreenState();
// // }

// // class _MyMessagesScreenState extends State<MyMessagesScreen> {
// //   List<ExpressInterestRequestModel> expressInterestRequestsList = [];
// //   String totalMessagesCount = '0';

// //   List<RequestMessageDataModel> requestsList = [];

// //   List<ChatMessageModel> personalizedChatMessages = [];

// //   String msgBoxType = 'outbox';
// //   int subCategoryIndex = 0;

// //   String subCategoryVal = 'accept';

// //   int selectedMessageCategoryIndex = 0;
// //   int selectedStatusTypeIndex = 0;
// //   String messageTitle = 'Express Interest Sent';

// //   final ApiService apiService = ApiService();
// //   final scaffoldKey = GlobalKey<ScaffoldState>();

// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       selectUpdateMessageCategoryTypeIndex(
// //         widget.messageSection,
// //         widget.messageTitle,
// //         widget.msgboxcategory,
// //         widget.subCatIndex,
// //       );
// //     });
// //   }

// //   void selectUpdateMessageCategoryTypeIndex(
// //     int index,
// //     String title,
// //     String msgboxcategory,
// //     int subIndex,
// //   ) {
// //     setState(() {
// //       msgBoxType = msgboxcategory;
// //       messageTitle = title;
// //       selectedMessageCategoryIndex = index;
// //     });
// //     switch (selectedMessageCategoryIndex) {
// //       case 0:
// //         updateEIRequestStatusTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       case 1:
// //         updateEIRequestStatusTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       case 2:
// //         updateMessagesStatusTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       case 3:
// //         updateMessagesStatusTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       case 4:
// //         updateSelectedRequestsTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       case 5:
// //         updateSelectedRequestsTypeIndex(
// //           subIndex,
// //         );
// //         break;
// //       default:
// //         break;
// //     }
// //   }

// //   void updateEIRequestStatusTypeIndex(
// //     int index,
// //   ) {
// //     // you can send  accept || pending || decline
// //     switch (index) {
// //       case 0:
// //         subCategoryVal = 'accept';
// //         break;
// //       case 1:
// //         subCategoryVal = 'pending';
// //         break;
// //       case 2:
// //         subCategoryVal = 'decline';
// //         break;
// //       default:
// //         subCategoryVal = 'accept';
// //         break;
// //     }
// //     setState(() {
// //       expressInterestRequestsList = [];
// //       selectedStatusTypeIndex = index;
// //     });
// //     getExpressInterestMessagesFromAPI(
// //       paraminboxtype: subCategoryVal,
// //       paramsgBox: msgBoxType,
// //     );
// //   }

// //   void updateMessagesStatusTypeIndex(
// //     int index,
// //   ) {
// //     String messageStatus = 'new';
// //     switch (index) {
// //       case 0:
// //         messageStatus = 'new';
// //         break;
// //       case 1:
// //         messageStatus = 'read';
// //         break;
// //       case 2:
// //         messageStatus = 'reply';
// //         break;
// //       case 3:
// //         messageStatus = 'declined';
// //         break;
// //       default:
// //         messageStatus = 'new';
// //         break;
// //     }
// //     setState(() {
// //       expressInterestRequestsList = [];
// //       requestsList = [];
// //       selectedStatusTypeIndex = index;
// //     });
// //     getPersonalMessagesRequestsFromAPI(
// //       paraminboxtype: messageStatus,
// //       paramsgBox: msgBoxType,
// //     );
// //   }

// //   void updateSelectedRequestsTypeIndex(
// //     int index,
// //   ) {
// //     String requestType = 'FV';
// //     // you can send  accept || pending || decline
// //     switch (index) {
// //       case 0:
// //         requestType = 'FV';
// //         break;
// //       case 1:
// //         requestType = 'PP';
// //         break;
// //       case 2:
// //         requestType = 'PHR';
// //         break;
// //       case 3:
// //         requestType = 'HR';
// //         break;
// //       default:
// //         requestType = 'FV';
// //         break;
// //     }
// //     setState(() {
// //       expressInterestRequestsList = [];
// //       requestsList = [];
// //       selectedStatusTypeIndex = index;
// //     });
// //     (selectedMessageCategoryIndex == 4)
// //         ? getRequestMessagesSentFromAPI(
// //             requestType: requestType,
// //           )
// //         : getRequestMessagesRecievedFromAPI(
// //             requestType: requestType,
// //           );
// //   }

// //   Future<void> getExpressInterestMessagesFromAPI({
// //     required String paramsgBox,
// //     required String paraminboxtype,
// //   }) async {
// //     var params = {
// //       "memberid": PPSingletonClass()
// //           .loggedInUser
// //           ?.registerId, // you can send  only user id
// //       "msgbox": paramsgBox, // you can send  inbox || outbox
// //       "inboxtype":
// //           paraminboxtype, // you can send  accept || pending || decline || read || replay || noreplay
// //       "lang": ApiConstants.languageId,
// //     };
// //     // final authKey = getHmacHashInBase64FromString(params);

// //     try {
// //       EasyLoading.show();

// //       Response baseResponse = await apiService.post(
// //         ApiConstants.getmessagesexpressinterest,
// //         {"type": '', "Authkey": '', "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       GetMessagesResponseModel successResponse =
// //           GetMessagesResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       expressInterestRequestsList = [];
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response ************* ');
// //         expressInterestRequestsList = successResponse.data?.first.chat ?? [];
// //         totalMessagesCount = '${successResponse.data?.first.count ?? 0}';
// //         if (mounted) {
// //           setState(() {});
// //         }
// //       } else {
// //         if (mounted) {
// //           setState(() {});
// //         }

// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> expressInterestAccept(String messageId) async {
// //     EasyLoading.show();
// //     final params = {
// //       "msgid": messageId,
// //       "lang": ApiConstants.languageId,
// //     };
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.expressInterestAccept,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         getExpressInterestMessagesFromAPI(
// //           paramsgBox: msgBoxType,
// //           paraminboxtype: subCategoryVal,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> expressInterestDecline(String messageId) async {
// //     EasyLoading.show();
// //     final params = {
// //       "msgid": messageId,
// //       "lang": ApiConstants.languageId,
// //     };
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.expressInterestDecline,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         getExpressInterestMessagesFromAPI(
// //           paramsgBox: msgBoxType,
// //           paraminboxtype: subCategoryVal,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> getRequestMessagesSentFromAPI({
// //     required String requestType,
// //   }) async {
// //     var params = {
// //       "from_id": PPSingletonClass.instance.loggedInUser?.registerId,
// //       "request_type": requestType,
// //       "lang": ApiConstants.languageId,
// //     };
// //     // final authKey = getHmacHashInBase64FromString(params);

// //     try {
// //       EasyLoading.show();

// //       Response baseResponse = await apiService.post(
// //         ApiConstants.outboxreqApp,
// //         {"type": '', "Authkey": '', "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       GetRequestsResponseModel successResponse =
// //           GetRequestsResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       expressInterestRequestsList = [];
// //       requestsList = [];
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         requestsList = successResponse.data ?? [];
// //         totalMessagesCount = '${successResponse.data?.length ?? 0}';
// //         if (mounted) {
// //           setState(() {});
// //         }
// //       } else {
// //         if (mounted) {
// //           setState(() {});
// //         }

// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> getRequestMessagesRecievedFromAPI({
// //     required String requestType,
// //   }) async {
// //     var params = {
// //       "to_id": PPSingletonClass.instance.loggedInUser?.registerId,
// //       "request_type": requestType,
// //       "lang": ApiConstants.languageId,
// //     };
// //     // final authKey = getHmacHashInBase64FromString(params);

// //     try {
// //       EasyLoading.show();

// //       Response baseResponse = await apiService.post(
// //         ApiConstants.inboxreqApp,
// //         {"type": '', "Authkey": '', "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       GetRequestsResponseModel successResponse =
// //           GetRequestsResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       expressInterestRequestsList = [];
// //       requestsList = [];
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         requestsList = successResponse.data ?? [];
// //         totalMessagesCount = '${successResponse.data?.length ?? 0}';
// //         if (mounted) {
// //           setState(() {});
// //         }
// //       } else {
// //         if (mounted) {
// //           setState(() {});
// //         }

// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> requestAccept(
// //     String messageId,
// //     String reqid,
// //     String memberid,
// //     String reqtype,
// //   ) async {
// //     EasyLoading.show();
// //     final params = {
// //       "msgid": messageId,
// //       "reqid": reqid,
// //       "memberid": memberid,
// //       "reqtype": reqtype,
// //       "lang": ApiConstants.languageId,
// //     };
// //     // {"msgid":"156385","reqid":"582960","memberid":"582934","reqtype":"fullview"}
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.requestacceptapp,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         updateSelectedRequestsTypeIndex(
// //           0,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> requestDecline(
// //     String messageId,
// //     String reqid,
// //     String memberid,
// //     String reqtype,
// //   ) async {
// //     EasyLoading.show();
// //     final params = {
// //       "msgid": messageId,
// //       "reqid": reqid,
// //       "memberid": memberid,
// //       "reqtype": reqtype,
// //       "lang": ApiConstants.languageId,
// //     };
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.requestdeclineapp,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         updateSelectedRequestsTypeIndex(
// //           0,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> getPersonalMessagesRequestsFromAPI({
// //     required String paramsgBox,
// //     required String paraminboxtype,
// //   }) async {
// // //     msgbox -----> outbox / inbox
// // // inboxtype -----> new / read / reply / declined
// //     var params = {
// //       "memberid": PPSingletonClass.instance.loggedInUser?.registerId,
// //       "msgbox": paramsgBox,
// //       "inboxtype": paraminboxtype,
// //       "lang": ApiConstants.languageId,
// //     };

// //     try {
// //       EasyLoading.show();

// //       Response baseResponse = await apiService.post(
// //         ApiConstants.getmessagesApp,
// //         {"type": '', "Authkey": '', "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       GetPersonalChatMessagesResponseModel successResponse =
// //           GetPersonalChatMessagesResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       expressInterestRequestsList = [];
// //       requestsList = [];
// //       personalizedChatMessages = [];
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response &&&&&&');
// //         // debugPrint("***********${PPSingletonClass.instance.loggedInUser!.toJson()}");
// //         // PPSingletonClass.instance.loggedInUser!.memberStatus > 0 ??'';
// //         /**
// //         *  PPSingletonClass.instance.loggedInUser?.memberStatus ==1 ?
// //         {
// //               personalizedChatMessages = successResponse.data ?? [],
// //               totalMessagesCount = '${successResponse.data?.length ?? 0}',
// //               if (mounted) {
// //               setState(() {}),
// //         }
// //         }:const SizedBox();
// //         */

// //         personalizedChatMessages = successResponse.data ?? [];
// //         totalMessagesCount = '${successResponse.data?.length ?? 0}';
// //         if (mounted) {
// //           setState(() {});
// //         } else {
// //           // If you need a widget here, return a SizedBox
// //           const SizedBox();
// //         }
// //       } else {
// //         if (mounted) {
// //           setState(() {});
// //         }

// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> personalizedMessagesAccept(
// //       String senderId, String recieverId) async {
// //     EasyLoading.show();
// //     final params = {
// //       "sender_register_id": senderId,
// //       "receiver_register_id": recieverId,
// //       "lang": ApiConstants.languageId,
// //     };
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.acceptchatApi,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         updateMessagesStatusTypeIndex(
// //           0,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> personalizedMessagesDecline(
// //       String senderid, String recieverId) async {
// //     EasyLoading.show();
// //     final params = {
// //       "sender_register_id": senderid,
// //       "receiver_register_id": recieverId,
// //       "chat_message_text": "block",
// //       "lang": ApiConstants.languageId,
// //     };
// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.blockchatApi,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       MatchesCountResponseModel successResponse =
// //           MatchesCountResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint('Success Response');
// //         updateMessagesStatusTypeIndex(
// //           0,
// //         );
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   Future<void> getMembersProfileandGotoChat({
// //     required String profileId,
// //     required String registerId,
// //   }) async {
// //     var params = {
// //       "memprofile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
// //       "memregister_id": PPSingletonClass.instance.loggedInUser!.registerId!,
// //       "profile_id": profileId,
// //       "register_id": registerId,
// //       "lang": ApiConstants.languageId,
// //     };

// //     final authKey = getHmacHashInBase64FromJSON(params);

// //     try {
// //       EasyLoading.show();
// //       Response baseResponse = await apiService.post(
// //         ApiConstants.viewprofileContcount,
// //         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
// //       );
// //       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

// //       GetMembersProfileResponseModel successResponse =
// //           GetMembersProfileResponseModel.fromJson(
// //         jsonDecode(
// //           responseBody,
// //         ),
// //       );
// //       EasyLoading.dismiss();
// //       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
// //         debugPrint(
// //             'Success Response ${successResponse.data?.basicInfo?.profileid}');
// //         MembersInfoData? membersProfile = successResponse.data;
// //         if (int.parse(
// //                 PPSingletonClass.instance.loggedInUser?.memberStatus ?? '0') >
// //             0) {
// //           debugPrint('Paid User');
// //           scaffoldKey.currentState!.showBottomSheet(
// //             (context) => Container(
// //               padding: const EdgeInsets.all(12.0),
// //               // decoration:
// //               //     BoxDecoration(color: HexColor('FFF8E4')),
// //               height: MediaQuery.of(context).size.height * 0.8,
// //               child: MemberChatWidget(
// //                 profileData: membersProfile!,
// //               ),
// //             ),
// //           );
// //         } else {
// //           debugPrint('Free User ***********************');
// //           debugPrint('He is free user lets redirect to packages');
// //           // Navigator.of(context).push(
// //           //   MaterialPageRoute<void>(
// //           //     builder: (BuildContext context) => const PackagesScreen(),
// //           //   ),
// //           // );
// //         }
// //       } else {
// //         EasyLoading.showError(
// //           successResponse.errorDetails?.first.errorDescription ?? "API Error",
// //         );
// //       }
// //     } on AppException catch (error) {
// //       EasyLoading.dismiss();
// //       EasyLoading.showError(
// //         error.toString(),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       key: scaffoldKey,
// //       appBar: const PellipandiriAppBar(),
// //       body: SafeArea(
// //         child: Container(
// //           padding: const EdgeInsets.all(8.0),
// //           child: Column(
// //             children: [
// //               SizedBox(
// //                 height: 56.0,
// //                 child: ListView(
// //                   scrollDirection: Axis.horizontal,
// //                   children: [
// //                     PPCTextButton(
// //                       titleText:
// //                           AppLocalizations.of(context).expressinterestsent,
// //                       onClick: () {
// //                         //inbox || outbox
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           0,
// //                           AppLocalizations.of(context).expressinterestsent,
// //                           'outbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 0)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 0)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 0)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                     PPCTextButton(
// //                       titleText:
// //                           AppLocalizations.of(context).expressinterestreceived,
// //                       onClick: () {
// //                         //inbox || outbox
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           1,
// //                           AppLocalizations.of(context).expressinterestreceived,
// //                           'inbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 1)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 1)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 1)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                     PPCTextButton(
// //                       titleText: AppLocalizations.of(context).messagessent,
// //                       onClick: () {
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           2,
// //                           AppLocalizations.of(context).messagessent,
// //                           'outbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 2)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 2)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 2)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                     PPCTextButton(
// //                       titleText: AppLocalizations.of(context).messagesreceived,
// //                       onClick: () {
// //                         debugPrint("##################");
// //                         //inbox || outbox
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           3,
// //                           AppLocalizations.of(context).messagesreceived,
// //                           'inbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 3)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 3)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 3)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                     PPCTextButton(
// //                       titleText: AppLocalizations.of(context).requestsent,
// //                       onClick: () {
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           4,
// //                           AppLocalizations.of(context).requestsent,
// //                           'outbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 4)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 4)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 4)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                     PPCTextButton(
// //                       titleText: AppLocalizations.of(context).requestreceived,
// //                       onClick: () {
// //                         selectUpdateMessageCategoryTypeIndex(
// //                           5,
// //                           AppLocalizations.of(context).requestreceived,
// //                           'inbox',
// //                           0,
// //                         );
// //                       },
// //                       titleColor: (selectedMessageCategoryIndex == 5)
// //                           ? appThemeYellowBgColor
// //                           : appThemeMerunColor,
// //                       borderColor: (selectedMessageCategoryIndex == 5)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                       bgColor: (selectedMessageCategoryIndex == 5)
// //                           ? appThemeMerunColor
// //                           : appThemeYellowBgColor,
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const SizedBox(
// //                 height: kDefaultPadding / 2,
// //               ),
// //               underLineText(context, messageTitle),
// //               const SizedBox(
// //                 height: kDefaultPadding / 2,
// //               ),
// //               ((selectedMessageCategoryIndex == 4) ||
// //                       (selectedMessageCategoryIndex == 5))
// //                   ? SizedBox(
// //                       height: 56.0,
// //                       child: ListView(
// //                         scrollDirection: Axis.horizontal,
// //                         children: [
// //                           PPCTextButton(
// //                             titleText: AppLocalizations.of(context).fullview,
// //                             onClick: () => updateSelectedRequestsTypeIndex(
// //                               0,
// //                             ),
// //                             titleColor: (selectedStatusTypeIndex == 0)
// //                                 ? appThemeYellowBgColor
// //                                 : appThemeMerunColor,
// //                             borderColor: (selectedStatusTypeIndex == 0)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                             bgColor: (selectedStatusTypeIndex == 0)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                           ),
// //                           PPCTextButton(
// //                             titleText:
// //                                 AppLocalizations.of(context).photorequest,
// //                             onClick: () => updateSelectedRequestsTypeIndex(
// //                               1,
// //                             ),
// //                             titleColor: (selectedStatusTypeIndex == 1)
// //                                 ? appThemeYellowBgColor
// //                                 : appThemeMerunColor,
// //                             borderColor: (selectedStatusTypeIndex == 1)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                             bgColor: (selectedStatusTypeIndex == 1)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                           ),
// //                           PPCTextButton(
// //                             titleText: AppLocalizations.of(context).phonenumber,
// //                             onClick: () => updateSelectedRequestsTypeIndex(
// //                               2,
// //                             ),
// //                             titleColor: (selectedStatusTypeIndex == 2)
// //                                 ? appThemeYellowBgColor
// //                                 : appThemeMerunColor,
// //                             borderColor: (selectedStatusTypeIndex == 2)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                             bgColor: (selectedStatusTypeIndex == 2)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                           ),
// //                           PPCTextButton(
// //                             titleText: AppLocalizations.of(context).horoscope,
// //                             onClick: () => updateSelectedRequestsTypeIndex(
// //                               3,
// //                             ),
// //                             titleColor: (selectedStatusTypeIndex == 3)
// //                                 ? appThemeYellowBgColor
// //                                 : appThemeMerunColor,
// //                             borderColor: (selectedStatusTypeIndex == 3)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                             bgColor: (selectedStatusTypeIndex == 3)
// //                                 ? appThemeMerunColor
// //                                 : appThemeYellowBgColor,
// //                           ),
// //                         ],
// //                       ),
// //                     )
// //                   : ((selectedMessageCategoryIndex == 2) ||
// //                           (selectedMessageCategoryIndex == 3))
// //                       ? SizedBox(
// //                           height: 56.0,
// //                           child: ListView(
// //                             scrollDirection: Axis.horizontal,
// //                             children: [
// //                               PPCTextButton(
// //                                 titleText:
// //                                     AppLocalizations.of(context).yettorespond,
// //                                 onClick: () => updateMessagesStatusTypeIndex(0),
// //                                 titleColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                               PPCTextButton(
// //                                 titleText: AppLocalizations.of(context).read,
// //                                 onClick: () => updateMessagesStatusTypeIndex(1),
// //                                 titleColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                               PPCTextButton(
// //                                 titleText: AppLocalizations.of(context).replied,
// //                                 onClick: () => updateMessagesStatusTypeIndex(2),
// //                                 titleColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                               //new / read / reply / declined
// //                               PPCTextButton(
// //                                 titleText:
// //                                     AppLocalizations.of(context).declined,
// //                                 onClick: () => updateMessagesStatusTypeIndex(3),
// //                                 titleColor: (selectedStatusTypeIndex == 3)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 3)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 3)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                             ],
// //                           ),
// //                         )
// //                       : SizedBox(
// //                           height: 56.0,
// //                           child: ListView(
// //                             scrollDirection: Axis.horizontal,
// //                             children: [
// //                               PPCTextButton(
// //                                 titleText:
// //                                     AppLocalizations.of(context).accepted,
// //                                 onClick: () => updateEIRequestStatusTypeIndex(
// //                                   0,
// //                                 ),
// //                                 titleColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 0)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                               PPCTextButton(
// //                                 titleText:
// //                                     AppLocalizations.of(context).yettorespond,
// //                                 onClick: () => updateEIRequestStatusTypeIndex(
// //                                   1,
// //                                 ),
// //                                 titleColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 1)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                               PPCTextButton(
// //                                 titleText:
// //                                     AppLocalizations.of(context).declined,
// //                                 onClick: () => updateEIRequestStatusTypeIndex(
// //                                   2,
// //                                 ),
// //                                 titleColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeYellowBgColor
// //                                     : appThemeMerunColor,
// //                                 borderColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                                 bgColor: (selectedStatusTypeIndex == 2)
// //                                     ? appThemeMerunColor
// //                                     : appThemeYellowBgColor,
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //               const SizedBox(
// //                 height: kDefaultPadding,
// //               ),
// //               (expressInterestRequestsList.isNotEmpty &&
// //                       ((selectedMessageCategoryIndex == 0) ||
// //                           (selectedMessageCategoryIndex == 1)))
// //                   ? Expanded(
// //                       child: DataTable2(
// //                         columnSpacing: 4,
// //                         horizontalMargin: 4,
// //                         fixedLeftColumns: 1,
// //                         dataRowHeight: 140,

// //                         headingRowColor: WidgetStateProperty.all(
// //                           HexColor('EC5793'),
// //                         ),
// //                         // minWidth: 600,
// //                         columns: [
// //                           DataColumn2(
// //                             label: Text(
// //                               (msgBoxType == 'inbox')
// //                                   ? AppLocalizations.of(context).from
// //                                   : AppLocalizations.of(context).to,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).message,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.L,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).date,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                         ],
// //                         rows: List<DataRow>.generate(
// //                           expressInterestRequestsList.length,
// //                           (index) {
// //                             ExpressInterestRequestModel
// //                                 cexpressInterestRequest =
// //                                 expressInterestRequestsList[index];
// //                             debugPrint(
// //                                 'Created Date ${cexpressInterestRequest.datecreated}');
// //                             DateTime createDateTime =
// //                                 DateTime.fromMillisecondsSinceEpoch(
// //                               int.parse(cexpressInterestRequest.datecreated!) *
// //                                   1000,
// //                             );
// //                             debugPrint(
// //                                 'Created createDateTime  $createDateTime');
// //                             String createDateTimeStr =
// //                                 DateFormat('dd-MM-yy').format(createDateTime);
// //                             return DataRow(
// //                               onSelectChanged: (result) {
// //                                 debugPrint(
// //                                     'We are in Express Interest action before popup isAccept ${cexpressInterestRequest.isAccept} isDecline ${cexpressInterestRequest.isDecline} selectedMessageTypeIndex $selectedMessageCategoryIndex ');
// //                                 (((cexpressInterestRequest.isAccept == '0') &&
// //                                             (cexpressInterestRequest
// //                                                     .isDecline ==
// //                                                 '0')) &&
// //                                         (selectedMessageCategoryIndex == 1))
// //                                     ? showDialog(
// //                                         context: context,
// //                                         builder: (context) {
// //                                           return MessagePopUp(
// //                                             fullMessage: cexpressInterestRequest
// //                                                     .message ??
// //                                                 '',
// //                                             onAccept: () {
// //                                               debugPrint('Accept tapped');
// //                                               expressInterestAccept(
// //                                                 cexpressInterestRequest
// //                                                     .messageId!,
// //                                               );
// //                                             },
// //                                             onDecline: () {
// //                                               debugPrint('Decline tapped');
// //                                               expressInterestDecline(
// //                                                 cexpressInterestRequest
// //                                                     .messageId!,
// //                                               );
// //                                             },
// //                                           );
// //                                         })
// //                                     : null;
// //                               },
// //                               cells: [
// //                                 DataCell(
// //                                   Text(
// //                                     (msgBoxType == 'inbox')
// //                                         ? cexpressInterestRequest
// //                                                 .senderProfileId ??
// //                                             ''
// //                                         : cexpressInterestRequest
// //                                                 .receiverProfileId ??
// //                                             '',
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                                 DataCell(
// //                                   Text(
// //                                     cexpressInterestRequest.message ?? '',
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                                 DataCell(
// //                                   Text(
// //                                     createDateTimeStr,
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             );
// //                           },
// //                         ),
// //                       ),
// //                     )
// //                   : const SizedBox(),
// //               (personalizedChatMessages.isNotEmpty &&
// //                       ((selectedMessageCategoryIndex == 2) ||
// //                           (selectedMessageCategoryIndex == 3)))
// //                   ? Expanded(
// //                       child: DataTable2(
// //                         columnSpacing: 4,
// //                         horizontalMargin: 4,
// //                         fixedLeftColumns: 1,
// //                         headingRowColor:
// //                             WidgetStateProperty.all(HexColor('EC5793')),
// //                         // minWidth: 600,
// //                         columns: [
// //                           DataColumn2(
// //                             label: Text(
// //                               (msgBoxType == 'inbox')
// //                                   ? AppLocalizations.of(context).from
// //                                   : AppLocalizations.of(context).to,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).message,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.L,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).date,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                         ],
// //                         rows: List<DataRow>.generate(
// //                           personalizedChatMessages.length,
// //                           (index) {
// //                             ChatMessageModel personalChat =
// //                                 personalizedChatMessages[index];
// //                             debugPrint(
// //                                 'Created Date tttt ${personalChat.datecreated}');
// //                             DateTime createDateTime =
// //                                 DateTime.fromMillisecondsSinceEpoch(
// //                               int.parse(personalChat.datecreated!) * 1000,
// //                             );
// //                             debugPrint(
// //                                 'Created createDateTime yyyy$createDateTime');
// //                             String createDateTimeStr =
// //                                 DateFormat('dd-MM-yy').format(createDateTime);
// //                             return DataRow(
// //                               onSelectChanged: (result) {
// //                                 debugPrint(
// //                                   'We are in Personal Message action before popup isAccept ${personalChat.isAccept} isDecline ${personalChat.isDecline} selectedMessageTypeIndex $selectedMessageCategoryIndex ',
// //                                 );
// //                                 if (PPSingletonClass
// //                                         .instance.loggedInUser!.memberStatus ==
// //                                     "0") {
// //                                   EasyLoading.showToast(
// //                                     AppLocalizations.of(context)
// //                                         .kindlyupgradeyourpackagetoviewsendthemessages,
// //                                   );
// //                                 } else {
// //                                   getMembersProfileandGotoChat(
// //                                     profileId: (msgBoxType == 'inbox')
// //                                         ? personalChat.senderProfileId ?? ''
// //                                         : personalChat.receiverProfileId ?? '',
// //                                     registerId: (msgBoxType == 'inbox')
// //                                         ? personalChat.senderRegisterId ?? ''
// //                                         : personalChat.receiverRegisterId ?? '',
// //                                   );
// //                                 }
// //                               },
// //                               cells: [
// //                                 DataCell(
// //                                   Text(
// //                                     (msgBoxType == 'inbox')
// //                                         ? personalChat.senderProfileId ?? ''
// //                                         : personalChat.receiverProfileId ?? '',
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                                 DataCell(int.parse(PPSingletonClass.instance
// //                                                 .loggedInUser!.memberStatus ??
// //                                             '0') >
// //                                         0
// //                                     ? Text(
// //                                         personalChat.message ?? '',
// //                                         textAlign: TextAlign.center,
// //                                         style: Theme.of(context)
// //                                             .textTheme
// //                                             .titleMedium
// //                                             ?.copyWith(
// //                                               fontWeight: FontWeight.normal,
// //                                               color: Colors.black,
// //                                             ),
// //                                       )
// //                                     //When user is free we can't show the message directly to the user .
// //                                     : Padding(
// //                                         padding: const EdgeInsets.all(4.0),
// //                                         child: Stack(
// //                                           children: [
// //                                             ImageFiltered(
// //                                               imageFilter: ImageFilter.blur(
// //                                                   sigmaX: 3.2, sigmaY: 3.2),
// //                                               child: Text(
// //                                                 personalChat.message ??
// //                                                     '', // Correct null check
// //                                                 style: Theme.of(context)
// //                                                     .textTheme
// //                                                     .titleMedium
// //                                                     ?.copyWith(
// //                                                       color: Colors.black,
// //                                                       fontWeight:
// //                                                           FontWeight.normal,
// //                                                     ),
// //                                               ),
// //                                             ),
// //                                           ],
// //                                         ),
// //                                       )),
// //                                 DataCell(
// //                                   Text(
// //                                     createDateTimeStr,
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             );
// //                           },
// //                         ),
// //                       ),
// //                     )
// //                   : const SizedBox(),
// //               (requestsList.isNotEmpty &&
// //                       ((selectedMessageCategoryIndex == 4) ||
// //                           (selectedMessageCategoryIndex == 5)))
// //                   ? Expanded(
// //                       child: DataTable2(
// //                         columnSpacing: 4,
// //                         horizontalMargin: 4,
// //                         fixedLeftColumns: 1,
// //                         headingRowColor:
// //                             WidgetStateProperty.all(HexColor('EC5793')),
// //                         // minWidth: 600,
// //                         columns: [
// //                           DataColumn2(
// //                             label: Text(
// //                               (selectedMessageCategoryIndex == 5)
// //                                   ? AppLocalizations.of(context).from
// //                                   : AppLocalizations.of(context).to,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).acceptdecline,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.L,
// //                           ),
// //                           DataColumn2(
// //                             label: Text(
// //                               AppLocalizations.of(context).date,
// //                               textAlign: TextAlign.center,
// //                               style: Theme.of(context)
// //                                   .textTheme
// //                                   .titleMedium
// //                                   ?.copyWith(
// //                                     fontWeight: FontWeight.normal,
// //                                     color: Colors.black,
// //                                   ),
// //                             ),
// //                             size: ColumnSize.S,
// //                           ),
// //                         ],
// //                         rows: List<DataRow>.generate(
// //                           requestsList.length,
// //                           (index) {
// //                             RequestMessageDataModel crequest =
// //                                 requestsList[index];
// //                             debugPrint('Created Date ${crequest.datecreated}');
// //                             DateTime createDateTime =
// //                                 DateTime.fromMillisecondsSinceEpoch(
// //                               int.parse(crequest.datecreated!) * 1000,
// //                             );
// //                             debugPrint(
// //                                 'Created createDateTime $createDateTime');
// //                             String createDateTimeStr =
// //                                 DateFormat('dd-MM-yy').format(createDateTime);
// //                             return DataRow(
// //                               onSelectChanged: (result) {
// //                                 debugPrint(
// //                                     'We are in Request Message action before popup status ${crequest.status} selectedMessageTypeIndex $selectedMessageCategoryIndex ');
// //                                 (((crequest.status == '1')) &&
// //                                         (selectedMessageCategoryIndex == 5))
// //                                     ? showDialog(
// //                                         context: context,
// //                                         builder: (context) {
// //                                           return MessagePopUp(
// //                                             fullMessage: '',
// //                                             onAccept: () {
// //                                               debugPrint('Accept tapped');
// //                                               switch (
// //                                                   selectedMessageCategoryIndex) {
// //                                                 case 0:
// //                                                 case 1:
// //                                                   break;
// //                                                 case 2:
// //                                                 case 3:
// //                                                   break;
// //                                                 case 4:
// //                                                   requestAccept(
// //                                                     crequest.requestId!,
// //                                                     crequest.requestFrom!,
// //                                                     crequest.requestTo!,
// //                                                     crequest.requestType!,
// //                                                   );
// //                                                 case 5:
// //                                                   requestAccept(
// //                                                     crequest.requestId!,
// //                                                     crequest.requestTo!,
// //                                                     crequest.requestFrom!,
// //                                                     crequest.requestType!,
// //                                                   );
// //                                                   break;
// //                                                 default:
// //                                               }
// //                                             },
// //                                             onDecline: () {
// //                                               debugPrint('Decline tapped');
// //                                               switch (
// //                                                   selectedMessageCategoryIndex) {
// //                                                 case 0:
// //                                                 case 1:
// //                                                   break;
// //                                                 case 2:
// //                                                 case 3:
// //                                                   break;
// //                                                 case 4:
// //                                                   requestDecline(
// //                                                     crequest.requestId!,
// //                                                     crequest.requestTo!,
// //                                                     crequest.requestFrom!,
// //                                                     crequest.requestType!,
// //                                                   );
// //                                                 case 5:
// //                                                   requestDecline(
// //                                                     crequest.requestId!,
// //                                                     crequest.requestFrom!,
// //                                                     crequest.requestTo!,
// //                                                     crequest.requestType!,
// //                                                   );
// //                                                   break;
// //                                                 default:
// //                                               }
// //                                             },
// //                                           );
// //                                         })
// //                                     : null;
// //                               },
// //                               cells: [
// //                                 DataCell(
// //                                   Text(
// //                                     (selectedMessageCategoryIndex == 4)
// //                                         ? crequest.profileId ?? ''
// //                                         : crequest.profileId ?? '',
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                                 DataCell(
// //                                   Text(
// //                                     ((crequest.status ?? '') == '1')
// //                                         ? AppLocalizations.of(context)
// //                                             .yettorespond
// //                                         : ((crequest.status ?? '') == '2')
// //                                             ? AppLocalizations.of(context)
// //                                                 .accecpted
// //                                             : ((crequest.status ?? '') == '3')
// //                                                 ? AppLocalizations.of(context)
// //                                                     .declined
// //                                                 : '',
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                                 DataCell(
// //                                   Text(
// //                                     createDateTimeStr,
// //                                     textAlign: TextAlign.center,
// //                                     style: Theme.of(context)
// //                                         .textTheme
// //                                         .titleMedium
// //                                         ?.copyWith(
// //                                           fontWeight: FontWeight.normal,
// //                                           color: Colors.black,
// //                                         ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             );
// //                           },
// //                         ),
// //                       ),
// //                     )
// //                   : const SizedBox()
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
import 'package:pellipandiri/models/getmessagesresponsemodel.dart';
import 'package:pellipandiri/models/getpersonalmessagesresponsemodel.dart';
import 'package:pellipandiri/models/getrequestsresponsemodel.dart';
import 'package:pellipandiri/models/matchescountresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/memberchatwidget.dart';
import 'package:pellipandiri/views/popups/messagepopup.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class MyMessagesScreen extends StatefulWidget {
  final int messageSection;
  final String messageTitle;
  final String msgboxcategory;
  final int subCatIndex;
  const MyMessagesScreen({
    super.key,
    required this.messageSection,
    required this.messageTitle,
    required this.msgboxcategory,
    required this.subCatIndex,
  });
  @override
  State<MyMessagesScreen> createState() => _MyMessagesScreenState();
}

class _MyMessagesScreenState extends State<MyMessagesScreen>
    with TickerProviderStateMixin {
  List<ExpressInterestRequestModel> expressInterestRequestsList = [];
  String totalMessagesCount = '0';
  List<RequestMessageDataModel> requestsList = [];
  List<ChatMessageModel> personalizedChatMessages = [];

  String msgBoxType = 'outbox';
  int subCategoryIndex = 0;
  String subCategoryVal = 'accept';
  int selectedMessageCategoryIndex = 0;
  int selectedStatusTypeIndex = 0;
  String messageTitle = 'Express Interest Sent';

  final ApiService apiService = ApiService();
  final scaffoldKey = GlobalKey<ScaffoldState>();

  late AnimationController _tabAnimationController;
  late AnimationController _contentAnimationController;

  @override
  void initState() {
    super.initState();
    _tabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _contentAnimationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      selectUpdateMessageCategoryTypeIndex(
        widget.messageSection,
        widget.messageTitle,
        widget.msgboxcategory,
        widget.subCatIndex,
      );
    });
  }

  @override
  void dispose() {
    _tabAnimationController.dispose();
    _contentAnimationController.dispose();
    super.dispose();
  }

  void selectUpdateMessageCategoryTypeIndex(
    int index,
    String title,
    String msgboxcategory,
    int subIndex,
  ) {
    setState(() {
      msgBoxType = msgboxcategory;
      messageTitle = title;
      selectedMessageCategoryIndex = index;
    });
    _contentAnimationController.forward(from: 0.0);
    switch (selectedMessageCategoryIndex) {
      case 0:
      case 1:
        updateEIRequestStatusTypeIndex(subIndex);
        break;
      case 2:
      case 3:
        updateMessagesStatusTypeIndex(subIndex);
        break;
      case 4:
      case 5:
        updateSelectedRequestsTypeIndex(subIndex);
        break;
      default:
        break;
    }
  }

  void updateEIRequestStatusTypeIndex(int index) {
    switch (index) {
      case 0:
        subCategoryVal = 'accept';
        break;
      case 1:
        subCategoryVal = 'pending';
        break;
      case 2:
        subCategoryVal = 'decline';
        break;
      default:
        subCategoryVal = 'accept';
        break;
    }
    setState(() {
      expressInterestRequestsList = [];
      selectedStatusTypeIndex = index;
    });
    getExpressInterestMessagesFromAPI(
      paraminboxtype: subCategoryVal,
      paramsgBox: msgBoxType,
    );
  }

  void updateMessagesStatusTypeIndex(int index) {
    String messageStatus = 'new';
    switch (index) {
      case 0:
        messageStatus = 'new';
        break;
      case 1:
        messageStatus = 'read';
        break;
      case 2:
        messageStatus = 'reply';
        break;
      case 3:
        messageStatus = 'declined';
        break;
      default:
        messageStatus = 'new';
        break;
    }
    setState(() {
      expressInterestRequestsList = [];
      requestsList = [];
      selectedStatusTypeIndex = index;
    });
    getPersonalMessagesRequestsFromAPI(
      paraminboxtype: messageStatus,
      paramsgBox: msgBoxType,
    );
  }

  void updateSelectedRequestsTypeIndex(int index) {
    String requestType = 'FV';
    switch (index) {
      case 0:
        requestType = 'FV';
        break;
      case 1:
        requestType = 'PP';
        break;
      case 2:
        requestType = 'PHR';
        break;
      case 3:
        requestType = 'HR';
        break;
      default:
        requestType = 'FV';
        break;
    }
    setState(() {
      expressInterestRequestsList = [];
      requestsList = [];
      selectedStatusTypeIndex = index;
    });
    (selectedMessageCategoryIndex == 4)
        ? getRequestMessagesSentFromAPI(requestType: requestType)
        : getRequestMessagesRecievedFromAPI(requestType: requestType);
  }

  // ... existing API methods remain the same ...
  Future<void> getExpressInterestMessagesFromAPI({
    required String paramsgBox,
    required String paraminboxtype,
  }) async {
    var params = {
      "memberid": PPSingletonClass().loggedInUser?.registerId,
      "msgbox": paramsgBox,
      "inboxtype": paraminboxtype,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "te") ? "tel" : "en",
    };

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getmessagesexpressinterest,
        {"type": '', "Authkey": '', "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetMessagesResponseModel successResponse =
          GetMessagesResponseModel.fromJson(jsonDecode(responseBody));

      EasyLoading.dismiss();

      // Initialize safely
      expressInterestRequestsList = [];
      totalMessagesCount = '0';

      if (baseResponse.statusCode == 200 && successResponse.status == 1) {
        // Check if data is not empty
        if (successResponse.data != null && successResponse.data!.isNotEmpty) {
          expressInterestRequestsList = successResponse.data!.first.chat ?? [];
          totalMessagesCount = '${successResponse.data!.first.count ?? 0}';
        } else {
          // Empty data list
          expressInterestRequestsList = [];
          totalMessagesCount = '0';
        }

        if (mounted) setState(() {});
      } else {
        if (mounted) setState(() {});

        // Safely check errorDetails
        String errorMessage = "API Error";
        if (successResponse.errorDetails != null &&
            successResponse.errorDetails!.isNotEmpty) {
          errorMessage = successResponse.errorDetails!.first.errorDescription ??
              errorMessage;
        }
        // EasyLoading.showError(errorMessage);
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Unexpected error: $e");
    }
  }

  Future<void> expressInterestAccept(String messageId) async {
    EasyLoading.show();
    final params = {
      "msgid": messageId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.expressInterestAccept,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        getExpressInterestMessagesFromAPI(
          paramsgBox: msgBoxType,
          paraminboxtype: subCategoryVal,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> expressInterestDecline(String messageId) async {
    EasyLoading.show();
    final params = {
      "msgid": messageId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.expressInterestDecline,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        getExpressInterestMessagesFromAPI(
          paramsgBox: msgBoxType,
          paraminboxtype: subCategoryVal,
        );
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getRequestMessagesSentFromAPI({
    required String requestType,
  }) async {
    var params = {
      "from_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "request_type": requestType,
      "lang": ApiConstants.languageId,
    };

    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.outboxreqApp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetRequestsResponseModel successResponse =
          GetRequestsResponseModel.fromJson(jsonDecode(responseBody));
      expressInterestRequestsList = [];
      requestsList = [];
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        requestsList = successResponse.data ?? [];
        totalMessagesCount = '${successResponse.data?.length ?? 0}';
        if (mounted) setState(() {});
      } else {
        if (mounted) setState(() {});
        // EasyLoading.showError(
        //   successResponse.errorDetails?.first.errorDescription ?? "API Error",
        // );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getRequestMessagesRecievedFromAPI({
    required String requestType,
  }) async {
    var params = {
      "to_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "request_type": requestType,
      "lang": ApiConstants.languageId,
    };

    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.inboxreqApp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetRequestsResponseModel successResponse =
          GetRequestsResponseModel.fromJson(jsonDecode(responseBody));
      expressInterestRequestsList = [];
      requestsList = [];
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        requestsList = successResponse.data ?? [];
        totalMessagesCount = '${successResponse.data?.length ?? 0}';
        if (mounted) setState(() {});
      } else {
        if (mounted) setState(() {});
        // EasyLoading.showError(
        //   successResponse.errorDetails?.first.errorDescription ?? "API Error",
        // );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> requestAccept(
    String messageId,
    String reqid,
    String memberid,
    String reqtype,
  ) async {
    EasyLoading.show();
    final params = {
      "msgid": messageId,
      "reqid": reqid,
      "memberid": memberid,
      "reqtype": reqtype,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.requestacceptapp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        updateSelectedRequestsTypeIndex(0);
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> requestDecline(
    String messageId,
    String reqid,
    String memberid,
    String reqtype,
  ) async {
    EasyLoading.show();
    final params = {
      "msgid": messageId,
      "reqid": reqid,
      "memberid": memberid,
      "reqtype": reqtype,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.requestdeclineapp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        updateSelectedRequestsTypeIndex(0);
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getPersonalMessagesRequestsFromAPI({
    required String paramsgBox,
    required String paraminboxtype,
  }) async {
    var params = {
      "memberid": PPSingletonClass.instance.loggedInUser?.registerId,
      "msgbox": paramsgBox,
      "inboxtype": paraminboxtype,
      "lang": ApiConstants.languageId,
    };

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.getmessagesApp,
        {"type": '', "Authkey": '', "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPersonalChatMessagesResponseModel successResponse =
          GetPersonalChatMessagesResponseModel.fromJson(
              jsonDecode(responseBody));

      EasyLoading.dismiss();

      // Initialize safely
      expressInterestRequestsList = [];
      requestsList = [];
      personalizedChatMessages = [];
      totalMessagesCount = '0';

      if (baseResponse.statusCode == 200 && successResponse.status == 1) {
        // If data exists, assign it
        if (successResponse.data != null && successResponse.data!.isNotEmpty) {
          personalizedChatMessages = successResponse.data!;
          totalMessagesCount = '${successResponse.data!.length}';
        }

        if (mounted) setState(() {});
      } else {
        if (mounted) setState(() {});

        // Safely handle errorDetails
        String errorMessage = "API Error";
        if (successResponse.errorDetails != null &&
            successResponse.errorDetails!.isNotEmpty) {
          errorMessage = successResponse.errorDetails!.first.errorDescription ??
              errorMessage;
        }

        // EasyLoading.showError(errorMessage);
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Unexpected error: $e");
    }
  }

  Future<void> personalizedMessagesAccept(
      String senderId, String recieverId) async {
    EasyLoading.show();
    final params = {
      "sender_register_id": senderId,
      "receiver_register_id": recieverId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.acceptchatApi,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        updateMessagesStatusTypeIndex(0);
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> personalizedMessagesDecline(
      String senderid, String recieverId) async {
    EasyLoading.show();
    final params = {
      "sender_register_id": senderid,
      "receiver_register_id": recieverId,
      "chat_message_text": "block",
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.blockchatApi,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MatchesCountResponseModel successResponse =
          MatchesCountResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        updateMessagesStatusTypeIndex(0);
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getMembersProfileandGotoChat({
    required String profileId,
    required String registerId,
  }) async {
    var params = {
      "memprofile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "memregister_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": profileId,
      "register_id": registerId,
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.viewprofileContcount,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetMembersProfileResponseModel successResponse =
          GetMembersProfileResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        MembersInfoData? membersProfile = successResponse.data;
        if (int.parse(
                PPSingletonClass.instance.loggedInUser?.memberStatus ?? '0') >
            0) {
          scaffoldKey.currentState!.showBottomSheet(
            (context) => Container(
              padding: const EdgeInsets.all(12.0),
              height: MediaQuery.of(context).size.height * 0.8,
              child: MemberChatWidget(profileData: membersProfile!),
            ),
          );
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                HexColor('F5F5F5'),
                HexColor('FFFFFF'),
              ],
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: SizedBox(
                  height: 56.0,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    children: [
                      _buildModernTab(
                        title: AppLocalizations.of(context).expressinterestsent,
                        index: 0,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          0,
                          AppLocalizations.of(context).expressinterestsent,
                          'outbox',
                          0,
                        ),
                      ),
                      _buildModernTab(
                        title: AppLocalizations.of(context)
                            .expressinterestreceived,
                        index: 1,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          1,
                          AppLocalizations.of(context).expressinterestreceived,
                          'inbox',
                          0,
                        ),
                      ),
                      _buildModernTab(
                        title: AppLocalizations.of(context).messagessent,
                        index: 2,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          2,
                          AppLocalizations.of(context).messagessent,
                          'outbox',
                          0,
                        ),
                      ),
                      _buildModernTab(
                        title: AppLocalizations.of(context).messagesreceived,
                        index: 3,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          3,
                          AppLocalizations.of(context).messagesreceived,
                          'inbox',
                          0,
                        ),
                      ),
                      _buildModernTab(
                        title: AppLocalizations.of(context).requestsent,
                        index: 4,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          4,
                          AppLocalizations.of(context).requestsent,
                          'outbox',
                          0,
                        ),
                      ),
                      _buildModernTab(
                        title: AppLocalizations.of(context).requestreceived,
                        index: 5,
                        onTap: () => selectUpdateMessageCategoryTypeIndex(
                          5,
                          AppLocalizations.of(context).requestreceived,
                          'inbox',
                          0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: underLineText(context, messageTitle),
              ),
              const SizedBox(height: 12.0),
              ((selectedMessageCategoryIndex == 4) ||
                      (selectedMessageCategoryIndex == 5))
                  ? _buildSubCategoryTabs(
                      items: [
                        AppLocalizations.of(context).fullview,
                        AppLocalizations.of(context).photorequest,
                        AppLocalizations.of(context).phonenumber,
                        AppLocalizations.of(context).horoscope,
                      ],
                      onTap: updateSelectedRequestsTypeIndex,
                    )
                  : ((selectedMessageCategoryIndex == 2) ||
                          (selectedMessageCategoryIndex == 3))
                      ? _buildSubCategoryTabs(
                          items: [
                            AppLocalizations.of(context).yettorespond,
                            AppLocalizations.of(context).read,
                            AppLocalizations.of(context).replied,
                            AppLocalizations.of(context).declined,
                          ],
                          onTap: updateMessagesStatusTypeIndex,
                        )
                      : _buildSubCategoryTabs(
                          items: [
                            AppLocalizations.of(context).accepted,
                            AppLocalizations.of(context).yettorespond,
                            AppLocalizations.of(context).declined,
                          ],
                          onTap: updateEIRequestStatusTypeIndex,
                        ),
              const SizedBox(height: 16.0),
              Expanded(
                child: FadeTransition(
                  opacity: Tween<double>(begin: 0.0, end: 1.0)
                      .animate(_contentAnimationController),
                  child: _buildContentArea(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernTab({
    required String title,
    required int index,
    required VoidCallback onTap,
  }) {
    final isSelected = selectedMessageCategoryIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
                    colors: [
                      HexColor('EC5793'),
                      HexColor('E63E7E'),
                    ],
                  )
                : null,
            color: isSelected ? null : HexColor('F0F0F0'),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: HexColor('EC5793').withOpacity(0.3),
                      blurRadius: 8.0,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              title,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: isSelected ? Colors.white : HexColor('666666'),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubCategoryTabs({
    required List<String> items,
    required Function(int) onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: SizedBox(
        height: 48.0,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: items.length,
          itemBuilder: (context, index) {
            final isSelected = selectedStatusTypeIndex == index;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: GestureDetector(
                onTap: () => onTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14.0, vertical: 6.0),
                  decoration: BoxDecoration(
                    color: isSelected ? appThemeYellowBgColor : Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? appThemeYellowBgColor
                          : HexColor('E0E0E0'),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: appThemeYellowBgColor.withOpacity(0.2),
                              blurRadius: 6.0,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      items[index],
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isSelected
                                ? appThemeMerunColor
                                : HexColor('666666'),
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w500,
                          ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContentArea() {
    if (expressInterestRequestsList.isNotEmpty &&
        ((selectedMessageCategoryIndex == 0) ||
            (selectedMessageCategoryIndex == 1))) {
      return _buildExpressInterestCards();
    } else if (personalizedChatMessages.isNotEmpty &&
        ((selectedMessageCategoryIndex == 2) ||
            (selectedMessageCategoryIndex == 3))) {
      return _buildPersonalMessageCards();
    } else if (requestsList.isNotEmpty &&
        ((selectedMessageCategoryIndex == 4) ||
            (selectedMessageCategoryIndex == 5))) {
      return _buildRequestCards();
    } else {
      return _buildEmptyState();
    }
  }

  Widget _buildExpressInterestCards() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      itemCount: expressInterestRequestsList.length,
      itemBuilder: (context, index) {
        final item = expressInterestRequestsList[index];
        final createDateTime = DateTime.fromMillisecondsSinceEpoch(
          int.parse(item.datecreated ?? '0') * 1000,
        );
        final dateStr = DateFormat('dd MMM yyyy').format(createDateTime);

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GestureDetector(
            onTap: () {
              if (((item.isAccept == '0') && (item.isDecline == '0')) &&
                  (selectedMessageCategoryIndex == 1)) {
                showDialog(
                  context: context,
                  builder: (context) => MessagePopUp(
                    fullMessage: item.message ?? '',
                    onAccept: () => expressInterestAccept(item.messageId!),
                    onDecline: () => expressInterestDecline(item.messageId!),
                  ),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          (msgBoxType == 'inbox')
                              ? item.senderProfileId ?? ''
                              : item.receiverProfileId ?? '',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: appThemeMerunColor,
                                  ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: appThemeYellowBgColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          dateStr,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: appThemeYellowBgColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    item.message ?? '',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: HexColor('555555'),
                          height: 1.5,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPersonalMessageCards() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      itemCount: personalizedChatMessages.length,
      itemBuilder: (context, index) {
        final item = personalizedChatMessages[index];
        final createDateTime = DateTime.fromMillisecondsSinceEpoch(
          int.parse(item.datecreated ?? '0') * 1000,
        );
        final dateStr = DateFormat('dd MMM yyyy').format(createDateTime);

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GestureDetector(
            onTap: () {
              if (PPSingletonClass.instance.loggedInUser!.memberStatus == "0") {
                EasyLoading.showToast(
                  AppLocalizations.of(context)
                      .kindlyupgradeyourpackagetoviewsendthemessages,
                );
              } else {
                getMembersProfileandGotoChat(
                  profileId: (msgBoxType == 'inbox')
                      ? item.senderProfileId ?? ''
                      : item.receiverProfileId ?? '',
                  registerId: (msgBoxType == 'inbox')
                      ? item.senderRegisterId ?? ''
                      : item.receiverRegisterId ?? '',
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          (msgBoxType == 'inbox')
                              ? item.senderProfileId ?? ''
                              : item.receiverProfileId ?? '',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: appThemeMerunColor,
                                  ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: appThemeYellowBgColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          dateStr,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: appThemeYellowBgColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  int.parse((PPSingletonClass
                                  .instance.loggedInUser!.memberStatus ??
                              '0')) >=
                          1
                      ? Text(
                          item.message ?? '',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: HexColor('555555'),
                                    height: 1.5,
                                  ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                      : Container(
                          padding: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: HexColor('F5F5F5'),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: ImageFiltered(
                            imageFilter:
                                ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                            child: Text(
                              item.message ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: HexColor('CCCCCC'),
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRequestCards() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      itemCount: requestsList.length,
      itemBuilder: (context, index) {
        final item = requestsList[index];
        final createDateTime = DateTime.fromMillisecondsSinceEpoch(
          int.parse(item.datecreated ?? '0') * 1000,
        );
        final dateStr = DateFormat('dd MMM yyyy').format(createDateTime);
        final statusText = ((item.status ?? '') == '1')
            ? AppLocalizations.of(context).yettorespond
            : ((item.status ?? '') == '2')
                ? AppLocalizations.of(context).accecpted
                : ((item.status ?? '') == '3')
                    ? AppLocalizations.of(context).declined
                    : '';

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: GestureDetector(
            onTap: () {
              if (((item.status ?? '') == '1') &&
                  (selectedMessageCategoryIndex == 5)) {
                showDialog(
                  context: context,
                  builder: (context) => MessagePopUp(
                    fullMessage: '',
                    onAccept: () {
                      requestAccept(
                        item.requestId!,
                        item.requestTo!,
                        item.requestFrom!,
                        item.requestType!,
                      );
                    },
                    onDecline: () {
                      requestDecline(
                        item.requestId!,
                        item.requestFrom!,
                        item.requestTo!,
                        item.requestType!,
                      );
                    },
                  ),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.profileId ?? '',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: appThemeMerunColor,
                                  ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: _getStatusColor(item.status ?? '')
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Text(
                          statusText,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: _getStatusColor(item.status ?? ''),
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    dateStr,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: HexColor('999999'),
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80.0,
            height: 80.0,
            decoration: BoxDecoration(
              color: appThemeYellowBgColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(40.0),
            ),
            child: Icon(
              Icons.mail_outline,
              size: 40.0,
              color: appThemeYellowBgColor,
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            'No messages yet',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: HexColor('333333'),
                ),
          ),
          const SizedBox(height: 8.0),
          Text(
            'Check back later for new messages',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: HexColor('999999'),
                ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case '1':
        return HexColor('FF9800');
      case '2':
        return HexColor('4CAF50');
      case '3':
        return HexColor('F44336');
      default:
        return HexColor('999999');
    }
  }
}
