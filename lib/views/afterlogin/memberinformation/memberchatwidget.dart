// // ignore_for_file: use_build_context_synchronously

// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:convert';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:pellipandiri/constants/appconstants.dart';
// import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
// import 'package:pellipandiri/models/getpersonalmessagesresponsemodel.dart';
// import 'package:pellipandiri/models/sendpersonalmessageresponsemodel.dart';
// import 'package:pellipandiri/models/successmessageresponsemodel.dart';
// import 'package:pellipandiri/services/appsingletonclass.dart';

// import 'package:pellipandiri/services/apierrors.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:http/http.dart';
// import 'package:pellipandiri/services/apiconstants.dart';
// import 'package:pellipandiri/services/apiservice.dart';
// import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
// import 'package:pellipandiri/views/popups/addtofavoritepopup.dart';
// import 'package:pellipandiri/views/popups/messagepopup.dart';

// import 'package:pellipandiri/l10n/app_localizations.dart';
// //AppLocalizations.of(context).yes,

// class MemberChatWidget extends StatefulWidget {
//   final MembersInfoData profileData;
//   const MemberChatWidget({
//     super.key,
//     required this.profileData,
//   });

//   @override
//   State<MemberChatWidget> createState() => _MemberChatWidgetState();
// }

// class _MemberChatWidgetState extends State<MemberChatWidget> {
//   Set<ChatMessageModel> personalChatMessages = {};

//   final _messageController = TextEditingController();

//   late Timer periodicTimer;

//   bool isUserBlockedByMe = false;
//   bool isImBlockedByUser = false;

//   @override
//   void initState() {
//     super.initState();
//     // _messageController.addListener(() {
//     //   debugPrint(
//     //       '********************${_messageController.text}'); // This will print the text as the user types
//     // });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       getChatMessagesFromAPI();
//     });
//   }

//   void startTimer() {
//     periodicTimer = Timer.periodic(
//       const Duration(seconds: 5),
//       (timer) {
//         getUnreadMessagesFromAPI();
//       },
//     );
//   }

//   @override
//   void dispose() {
//     periodicTimer.cancel();
//     super.dispose();
//   }

//   final ScrollController _scrollController = ScrollController();
//   final ApiService apiService = ApiService();

//   Future<void> updateChatAcceptance(bool isAccepted) async {
//     EasyLoading.show();
//     final params = {
//       "receiver_register_id": widget.profileData.basicInfo?.regid,
//       "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "lang": ApiConstants.languageId,
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     try {
//       Response baseResponse = await apiService.post(
//         isAccepted ? ApiConstants.acceptchatApi : ApiConstants.declinechatApi,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       SuccessMessageResponseModel successResponse =
//           SuccessMessageResponseModel.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response for messages get');
//         if (isAccepted) {
//           isAccepted ? startTimer() : periodicTimer.cancel();
//           if (mounted) {
//             setState(() {});
//           }
//         } else {
//           closeView();
//         }
//       } else {
//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   void closeView() {
//     periodicTimer.cancel();

//     Navigator.of(context).pop();
//   }

//   Future<void> getUnreadMessagesFromAPI() async {
//     if (isUserBlockedByMe || isImBlockedByUser) {
//       periodicTimer.cancel();
//       return;
//     }
//     // EasyLoading.show();
//     final params = {
//      // "receiver_register_id": widget.profileData.basicInfo?.regid,
//      // "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "receiver_id": widget.profileData.basicInfo?.regid,
//       "sender_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "lang": ApiConstants.languageId,
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     try {
//       Response baseResponse = await apiService.post(
//         ApiConstants.unreadchatApi,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       GetPersonalChatMessagesResponseModel successResponse =
//           GetPersonalChatMessagesResponseModel.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response for messages get');
//         List<ChatMessageModel> newMessages = successResponse.data ?? [];
//         if (newMessages.isNotEmpty) {
//           setState(() {
//             personalChatMessages = {...newMessages};
//           });
//           updateChatMessagesStatus();
//           checkForIsUserBlock();
//         }
//       } else {
//         if (mounted) {
//           setState(() {});
//         }

//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   Future<void> updateChatMessagesStatus() async {
//     // EasyLoading.show();
//     final params = {
//       "sender_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "lang": ApiConstants.languageId,
//       // "sender_id": "583055",
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     try {
//       Response baseResponse = await apiService.post(
//         ApiConstants.updatechatmessagestatusApi,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       SuccessMessageResponseModel successResponse =
//           SuccessMessageResponseModel.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response for messages get');
//       } else {
//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   Future<void> getChatMessagesFromAPI() async {
//     EasyLoading.show();
//     final params = {
//       "receiver_register_id": widget.profileData.basicInfo?.regid,
//       "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "lang": ApiConstants.languageId,
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     try {
//       Response baseResponse = await apiService.post(
//         ApiConstants.getmessagesApp,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       GetPersonalChatMessagesResponseModel successResponse =
//           GetPersonalChatMessagesResponseModel.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response for messages get');
//         List<ChatMessageModel> chatMessages = successResponse.data ?? [];
//         personalChatMessages.clear();
//         if (chatMessages.length == 1) {
//           personalChatMessages = {...chatMessages};
//           ChatMessageModel firstMessage = chatMessages.first;
//           if ((firstMessage.senderProfileId !=
//                   PPSingletonClass.instance.loggedInUser?.profileId) &&
//               (firstMessage.isAccept != '1') &&
//               (firstMessage.isDecline != '1')) {
//             showChatAcceptancePopup(firstMessage.senderProfileId ?? '');
//           } else {
//             startTimer();
//             checkForIsUserBlock();
//           }
//         } else {
//           personalChatMessages = {...chatMessages};
//           startTimer();
//           checkForIsUserBlock();
//         }
//       } else {
//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   Future<void> sendUserChatMessage() async {
//     debugPrint("Msg ==== ${_messageController.text}");
//     EasyLoading.show();
//     final params = {
//       "receiver_register_id": widget.profileData.basicInfo?.regid,
//       "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
//       "receiver_profile_id": widget.profileData.basicInfo?.profileid,
//       "sender_profile_id": PPSingletonClass.instance.loggedInUser?.profileId,
//       "chat_message_text": _messageController.text
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     try {
//       Response baseResponse = await apiService.post(
//         ApiConstants.sendchat,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       SendPersonalMessageResponseModel successResponse =
//           SendPersonalMessageResponseModel.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response for messages get');
//         _messageController.text = '';
//         List<ChatMessageModel> chatMessages = successResponse.chatdata ?? [];
//         personalChatMessages = {...chatMessages};
//         if (mounted) {
//           setState(() {});
//         }

//         getUnreadMessagesFromAPI();
//       } else {
//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   void showChatAcceptancePopup(String profileId) {
//     showDialog(
//         context: context,
//         builder: (context) {
//           return MessagePopUp(
//             fullMessage: '$profileId wants to chat with you',
//             onAccept: () {
//               debugPrint('Accept tapped');
//               updateChatAcceptance(true);
//             },
//             onDecline: () {
//               debugPrint('Decline tapped');
//               updateChatAcceptance(false);
//             },
//           );
//         });
//   }

//   void scrollToBottom() {
//     debugPrint('scrollToBottom');
//     _scrollController.animateTo(
//       _scrollController.position.maxScrollExtent,
//       curve: Curves.easeOut,
//       duration: const Duration(milliseconds: 300),
//     );
//   }

//   void checkForIsUserBlock() {
//     debugPrint('checkForIsUserBlock');
//     if (personalChatMessages.isNotEmpty) {
//       ChatMessageModel lastMessage = personalChatMessages.last;
//       if ((lastMessage.isAccept != '1') && (lastMessage.isDecline != '1')) {
//         isUserBlockedByMe = false;
//         isImBlockedByUser = false;
//         if (lastMessage.blockedby ==
//             PPSingletonClass.instance.loggedInUser?.registerId) {
//           isUserBlockedByMe = true;
//         }
//         if (lastMessage.blockedby == widget.profileData.basicInfo?.regid) {
//           isImBlockedByUser = true;
//         }
//         if (mounted) {
//           setState(() {});
//         }
//       } else {
//         debugPrint('Chat is not blocked by anyone');
//         scrollToBottom();
//       }
//     }
//   }

//   Future<void> unblockUserProfile() async {
//     debugPrint('unblockUserProfile');
//     var params = {
//       "USERID": widget.profileData.basicInfo?.regid,
//       "MEMBER_ID": PPSingletonClass.instance.loggedInUser?.registerId,
//       "PROFILE_STATUS": 'block',
//       "lang": ApiConstants.languageId,
//     };
//     final authKey = getHmacHashInBase64FromJSON(params);

//     final ApiService apiService = ApiService();

//     try {
//       EasyLoading.show();

//       Response baseResponse = await apiService.post(
//         ApiConstants.userunblock,
//         {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
//       );
//       String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

//       SaveRecordResponse2 successResponse = SaveRecordResponse2.fromJson(
//         jsonDecode(
//           responseBody,
//         ),
//       );
//       EasyLoading.dismiss();
//       if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
//         debugPrint('Success Response');
//         closeView();
//         EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
//       } else {
//         EasyLoading.showError(
//           successResponse.errorDetails?.first.errorDescription ?? "API Error",
//         );
//       }
//     } on AppException catch (error) {
//       EasyLoading.dismiss();
//       EasyLoading.showError(
//         error.toString(),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return (isUserBlockedByMe || isImBlockedByUser)
//         ? SizedBox(
//             height: MediaQuery.of(context).size.height * 0.3,
//             child: Container(
//                 margin: const EdgeInsets.all(8),
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: HexColor('FFF8E4'),
//                   shape: BoxShape.rectangle,
//                   borderRadius: const BorderRadius.all(
//                     Radius.circular(8),
//                   ),
//                 ),
//                 child: isUserBlockedByMe
//                     ? Row(
//                         children: [
//                           PPCTextButton(
//                             titleText: AppLocalizations.of(context).unblock,
//                             onClick: () {
//                               debugPrint('unblock user for chat');
//                               unblockUserProfile();
//                             },
//                             titleColor: Colors.white,
//                             borderColor: HexColor('5AB478'),
//                             bgColor: HexColor('5AB478'),
//                           ),
//                           Expanded(
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               color: HexColor('DB4040'),
//                               child: Text(
//                                 '${AppLocalizations.of(context).youhaveblocked} ${personalChatMessages.last.senderProfileId} ${AppLocalizations.of(context).withthereason} "${personalChatMessages.last.blocktext}"',
//                                 style: Theme.of(context)
//                                     .textTheme
//                                     .titleMedium
//                                     ?.copyWith(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     : isImBlockedByUser
//                         ? Row(
//                             children: [
//                               Expanded(
//                                 child: Container(
//                                   padding: const EdgeInsets.all(8),
//                                   color: HexColor('DB4040'),
//                                   child: Text(
//                                     '${AppLocalizations.of(context).youhavebeenblockedby} ${personalChatMessages.last.senderProfileId} ${AppLocalizations.of(context).withthereason} "${personalChatMessages.last.blocktext}"',
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .titleMedium
//                                         ?.copyWith(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           )
//                         : SizedBox.fromSize()),
//           )
//         : Container(
//             margin: const EdgeInsets.all(8),
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: HexColor('FFF8E4'),
//               shape: BoxShape.rectangle,
//               borderRadius: const BorderRadius.all(
//                 Radius.circular(8),
//               ),
//             ),
//             child: Column(
//               children: <Widget>[
//                 Container(
//                   height: 88,
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: appThemeMerunColor,
//                     shape: BoxShape.rectangle,
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(8),
//                       topRight: Radius.circular(8),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       CircleAvatar(
//                         radius: 24.0,
//                         backgroundImage: NetworkImage(
//                           widget.profileData.photoPath?.first.path ?? '',
//                           // 'https://media.istockphoto.com/id/1438623716/photo/black-woman-with-laptop-reading-typing-and-working-for-online-digital-newspaper-marketing-or.jpg?s=1024x1024&w=is&k=20&c=6m0KSRzxDE5yHpLqfbWrStAU1N0JI1_RSZejMJDWsus='
//                           // headers: {"referer": ApiConstants.referVal},
//                         ),
//                       ),
//                       Expanded(
//                         child: Column(
//                           children: [
//                             Text(
//                               widget.profileData.basicInfo?.profileid ?? '',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .titleMedium
//                                   ?.copyWith(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                             ),
//                             Text(
//                               widget.profileData.educationInfo?.designation ??
//                                   '',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .titleMedium
//                                   ?.copyWith(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                             ),
//                             Text(
//                               widget.profileData.locationInfo?.cityName ?? '',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .titleMedium
//                                   ?.copyWith(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           debugPrint('More Tapped show blocking reasong popup');
//                           showDialog(
//                             context: context,
//                             builder: (context) {
//                               return BlockUserChatPopup(
//                                 senderRegisterId: PPSingletonClass
//                                         .instance.loggedInUser?.registerId ??
//                                     '',
//                                 receiverRegisterId:
//                                     widget.profileData.basicInfo?.regid ?? '',
//                               );
//                             },
//                           );
//                         },
//                         icon: const Icon(
//                           Icons.more_vert,
//                           size: 32.0,
//                           color: Colors.white,
//                         ),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           debugPrint('Close button tapped');
//                           closeView();
//                         },
//                         icon: const Icon(
//                           Icons.close,
//                           size: 32.0,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 8.0,
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: personalChatMessages.length,
//                     controller: _scrollController,
//                     reverse: false,
//                     shrinkWrap: true,
//                     padding: const EdgeInsets.only(top: 10, bottom: 10),
//                     itemBuilder: (context, index) {
//                       return Container(
//                         padding: const EdgeInsets.only(
//                             left: 14, right: 14, top: 10, bottom: 10),
//                         child: Align(
//                           alignment: (personalChatMessages
//                                       .elementAt(index)
//                                       .senderRegisterId ==
//                                   (widget.profileData.basicInfo?.regid)
//                               ? Alignment.topLeft
//                               : Alignment.topRight),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               color: (personalChatMessages
//                                           .elementAt(index)
//                                           .senderRegisterId ==
//                                       (widget.profileData.basicInfo?.regid)
//                                   ? HexColor('FFF7AF')
//                                   : HexColor('A4E4AB')),
//                             ),
//                             padding: const EdgeInsets.all(16),
//                             child: Text(
//                               personalChatMessages.elementAt(index).message ??
//                                   '',
//                               style: Theme.of(context)
//                                   .textTheme
//                                   .titleMedium
//                                   ?.copyWith(
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.normal,
//                                   ),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 Stack(
//                   children: <Widget>[
//                     Align(
//                       alignment: Alignment.bottomLeft,
//                       child: Container(
//                         padding: const EdgeInsets.only(
//                             left: 10, bottom: 10, top: 10),
//                         height: 60,
//                         width: double.infinity,
//                         color: Colors.white,
//                         child: Row(
//                           children: <Widget>[
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             Expanded(
//                               child: TextField(
//                                 inputFormatters: [
//                                   FilteringTextInputFormatter.allow(
//                                       RegExp("[a-zA-Z ]")),
//                                 ],
//                                 keyboardType: TextInputType.name,
//                                 onTap: () {
//                                   debugPrint('Message controller tapped');
//                                 },
//                                 controller: _messageController,
//                                 decoration: InputDecoration(
//                                   hintText:
//                                       "${AppLocalizations.of(context).writemessage}...",
//                                   hintStyle:
//                                       const TextStyle(color: Colors.black54),
//                                   border: InputBorder.none,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             FloatingActionButton(
//                               onPressed: () {
//                                 String enteredTextIs = _messageController.text;
//                                 debugPrint(
//                                     'Send Message Tapped $enteredTextIs');
//                                 if (enteredTextIs.isNotEmpty) {
//                                   FocusScope.of(context).unfocus();
//                                   sendUserChatMessage();
//                                 }
//                               },
//                               backgroundColor: appThemeMerunColor,
//                               elevation: 0,
//                               child: const Icon(
//                                 Icons.send,
//                                 color: Colors.white,
//                                 size: 18,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//   }
// }

// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getmemberprofileresponsemodel.dart';
import 'package:pellipandiri/models/getpersonalmessagesresponsemodel.dart';
import 'package:pellipandiri/models/sendpersonalmessageresponsemodel.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/views/popups/addtofavoritepopup.dart';
import 'package:pellipandiri/views/popups/messagepopup.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class MemberChatWidget extends StatefulWidget {
  final MembersInfoData profileData;
  const MemberChatWidget({
    super.key,
    required this.profileData,
  });

  @override
  State<MemberChatWidget> createState() => _MemberChatWidgetState();
}

class _MemberChatWidgetState extends State<MemberChatWidget> {
  List<ChatMessageModel> personalChatMessages = [];
  // Add this to your State class
  final List<String> predefinedMessages = [
    "Hi, There!",
    "I have Gone Through Your Profile and I liked It.",
    "Interested to Know More about you. Let's get in Touch",
    "I wish to start a conversation with you",
  ];
  // final Set<int> selectedMessages = {}; // To track which checkboxes are checked

  final messageController = TextEditingController();
  bool showQuickMessages = false; // state variable

  late Timer periodicTimer;
  int? selectedMessageIndex;

  bool isUserBlockedByMe = false;
  bool isImBlockedByUser = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getChatMessagesFromAPI();
    });
  }

  void startTimer() {
    periodicTimer = Timer.periodic(
      const Duration(seconds: 5),
      (timer) {
        getUnreadMessagesFromAPI();
      },
    );
  }

  @override
  void dispose() {
    periodicTimer.cancel();
    super.dispose();
  }

  final ScrollController _scrollController = ScrollController();
  final ApiService apiService = ApiService();

  Future<void> updateChatAcceptance(bool isAccepted) async {
    EasyLoading.show();
    final params = {
      "receiver_register_id": widget.profileData.basicInfo?.regid,
      "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        isAccepted ? ApiConstants.acceptchatApi : ApiConstants.declinechatApi,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        if (isAccepted) {
          isAccepted ? startTimer() : periodicTimer.cancel();
          if (mounted) {
            setState(() {});
          }
        } else {
          closeView();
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

  void closeView() {
    periodicTimer.cancel();

    Navigator.of(context).pop();
  }

  Future<void> getUnreadMessagesFromAPI() async {
    if (isUserBlockedByMe || isImBlockedByUser) {
      periodicTimer.cancel();
      return;
    }
    // EasyLoading.show();
    final params = {
      // "receiver_register_id": widget.profileData.basicInfo?.regid,
      // "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "sender_id": widget.profileData.basicInfo?.regid,
      "receiver_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.unreadchatApi,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPersonalChatMessagesResponseModel successResponse =
          GetPersonalChatMessagesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        List<ChatMessageModel> newMessages = successResponse.data ?? [];
        if (newMessages.isNotEmpty) {
          setState(() {
            personalChatMessages.addAll(newMessages);
          });
          updateChatMessagesStatus();
          checkForIsUserBlock();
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

  Future<void> updateChatMessagesStatus() async {
    // EasyLoading.show();
    final params = {
      "sender_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
      // "sender_id": "583055",
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatechatmessagestatusApi,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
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

  Future<void> getChatMessagesFromAPI() async {
    EasyLoading.show();
    final params = {
      "receiver_register_id": widget.profileData.basicInfo?.regid,
      "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getmessagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      GetPersonalChatMessagesResponseModel successResponse =
          GetPersonalChatMessagesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        List<ChatMessageModel> chatMessages = successResponse.data ?? [];
        personalChatMessages.clear();
        if (chatMessages.length == 1) {
          personalChatMessages.addAll(chatMessages);
          ChatMessageModel firstMessage = chatMessages.first;
          if ((firstMessage.senderProfileId !=
                  PPSingletonClass.instance.loggedInUser?.profileId) &&
              (firstMessage.isAccept != '1') &&
              (firstMessage.isDecline != '1')) {
            showChatAcceptancePopup(firstMessage.senderProfileId ?? '');
          } else {
            startTimer();
            checkForIsUserBlock();
          }
        } else {
          personalChatMessages = chatMessages;
          startTimer();
          checkForIsUserBlock();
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

  Future<void> sendUserChatMessage(String chatMessage) async {
    EasyLoading.show();
    final params = {
      "receiver_register_id": widget.profileData.basicInfo?.regid,
      "sender_register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "receiver_profile_id": widget.profileData.basicInfo?.profileid,
      "sender_profile_id": PPSingletonClass.instance.loggedInUser?.profileId,
      "chat_message_text": chatMessage
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.sendchat,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      SendPersonalMessageResponseModel successResponse =
          SendPersonalMessageResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response for messages get');
        messageController.text = '';
        List<ChatMessageModel> chatMessages = successResponse.chatdata ?? [];
        personalChatMessages.addAll(chatMessages);
        if (mounted) {
          setState(() {});
        }

        getUnreadMessagesFromAPI();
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

  void showChatAcceptancePopup(String profileId) {
    showDialog(
        context: context,
        builder: (context) {
          return MessagePopUp(
            fullMessage: '$profileId wants to chat with you',
            onAccept: () {
              debugPrint('Accept tapped');
              updateChatAcceptance(true);
            },
            onDecline: () {
              debugPrint('Decline tapped');
              updateChatAcceptance(false);
            },
          );
        });
  }

  void scrollToBottom() {
    debugPrint('scrollToBottom');
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 300),
    );
  }

  void checkForIsUserBlock() {
    debugPrint('checkForIsUserBlock');
    if (personalChatMessages.isNotEmpty) {
      ChatMessageModel lastMessage = personalChatMessages.last;
      if ((lastMessage.isFlag == '1') && (lastMessage.isFlag == '1')) {
        isUserBlockedByMe = false;
        isImBlockedByUser = false;
        if (lastMessage.blockedby ==
            PPSingletonClass.instance.loggedInUser?.registerId) {
          isUserBlockedByMe = true;
        }
        if (lastMessage.blockedby == widget.profileData.basicInfo?.regid) {
          isImBlockedByUser = true;
        }
        if (mounted) {
          setState(() {});
        }
      } else {
        debugPrint('Chat is not blocked by anyone');
        scrollToBottom();
      }
    }
  }

  Future<void> unblockUserProfile() async {
    debugPrint('unblockUserProfile');
    var params = {
      "USERID": widget.profileData.basicInfo?.regid,
      "MEMBER_ID": PPSingletonClass.instance.loggedInUser?.registerId,
      "PROFILE_STATUS": 'block',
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
        closeView();
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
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
  Widget build(BuildContext context) {
    return (isUserBlockedByMe || isImBlockedByUser)
        ? Container(
            height: MediaQuery.of(context).size.height * 0.3,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red.shade50, Colors.red.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: isUserBlockedByMe
                ? Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.block, size: 48, color: Colors.red.shade600),
                        const SizedBox(height: 16),
                        Text(
                          personalChatMessages.isNotEmpty
                              ? '${AppLocalizations.of(context).youhaveblocked} ${personalChatMessages.last.senderProfileId}'
                              : AppLocalizations.of(context).youhaveblocked,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.red.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          personalChatMessages.isNotEmpty
                              ? '${AppLocalizations.of(context).withthereason} "${personalChatMessages.last.blocktext}"'
                              : AppLocalizations.of(context).withthereason,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.red.shade600,
                                  ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () {
                            debugPrint('unblock user for chat');
                            unblockUserProfile();
                          },
                          icon:
                              const Icon(Icons.lock_open, color: Colors.white),
                          label: Text(
                            AppLocalizations.of(context).unblock,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade600,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          size: 48,
                          color: Colors.red.shade600,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '${AppLocalizations.of(context).youhavebeenblockedby} ${personalChatMessages.last.senderProfileId}',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.red.shade800,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${AppLocalizations.of(context).withthereason} "${personalChatMessages.last.blocktext}"',
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.red.shade600,
                                  ),
                        ),
                      ],
                    ),
                  ),
          )
        : Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        appThemeMerunColor,
                        appThemeMerunColor.withOpacity(0.8)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 28.0,
                          backgroundImage: NetworkImage(
                            widget.profileData.photoPath?.first.path ?? '',
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.profileData.basicInfo?.profileid ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.profileData.educationInfo?.designation ??
                                  '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            Text(
                              widget.profileData.locationInfo?.cityName ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () {
                            debugPrint(
                                'More Tapped show blocking reasong popup');
                            showDialog(
                              context: context,
                              builder: (context) {
                                return BlockUserChatPopup(
                                  senderRegisterId: PPSingletonClass
                                          .instance.loggedInUser?.registerId ??
                                      '',
                                  receiverRegisterId:
                                      widget.profileData.basicInfo?.regid ?? '',
                                );
                              },
                            );
                          },
                          icon: const Icon(
                            Icons.more_vert,
                            size: 24.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () {
                            debugPrint('Close button tapped');
                            closeView();
                          },
                          icon: const Icon(
                            Icons.close,
                            size: 24.0,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.grey.shade50, Colors.white],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: ListView.builder(
                      itemCount: personalChatMessages.length,
                      controller: _scrollController,
                      reverse: false,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      itemBuilder: (context, index) {
                        bool isMyMessage =
                            personalChatMessages[index].senderRegisterId !=
                                widget.profileData.basicInfo?.regid;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: isMyMessage
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.start,
                            children: [
                              if (!isMyMessage) ...[
                                CircleAvatar(
                                  radius: 16,
                                  backgroundImage: NetworkImage(
                                    widget.profileData.photoPath?.first.path ??
                                        '',
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                              Flexible(
                                child: Container(
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        MediaQuery.of(context).size.width * 0.7,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: isMyMessage
                                          ? [
                                              appThemeMerunColor,
                                              appThemeMerunColor
                                                  .withOpacity(0.8)
                                            ]
                                          : [
                                              Colors.grey.shade100,
                                              Colors.grey.shade200
                                            ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(20),
                                      topRight: const Radius.circular(20),
                                      bottomLeft:
                                          Radius.circular(isMyMessage ? 20 : 4),
                                      bottomRight:
                                          Radius.circular(isMyMessage ? 4 : 20),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 12),
                                  child: Text(
                                    personalChatMessages[index].message ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: isMyMessage
                                              ? Colors.white
                                              : Colors.black87,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ),
                              if (isMyMessage) ...[
                                const SizedBox(width: 8),
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: appThemeMerunColor,
                                  child: Text(
                                    PPSingletonClass.instance.loggedInUser?.name
                                            ?.substring(0, 1)
                                            .toUpperCase() ??
                                        'U',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: TextField(
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp("[a-zA-Z ]")),
                            ],
                            keyboardType: TextInputType.name,
                            onTap: () {
                              debugPrint('Message controller tapped');
                            },
                            controller: messageController,
                            decoration: InputDecoration(
                              hintText:
                                  "${AppLocalizations.of(context).writemessage}...",
                              hintStyle: TextStyle(color: Colors.grey.shade600),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                            ),
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              appThemeMerunColor,
                              appThemeMerunColor.withOpacity(0.8)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: appThemeMerunColor.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            String enteredTextIs = messageController.text;
                            debugPrint('Send Message Tapped $enteredTextIs');
                            if (enteredTextIs.isNotEmpty) {
                              FocusScope.of(context).unfocus();
                              sendUserChatMessage(enteredTextIs);
                            }
                          },
                          icon: const Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 12,
                ),
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with toggle
                      InkWell(
                        onTap: () {
                          setState(() {
                            showQuickMessages = !showQuickMessages;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(Icons.message, color: Colors.teal),
                              Text(
                                "Quick Messages",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                              ),
                              AnimatedRotation(
                                turns: showQuickMessages ? 0.5 : 0,
                                duration: const Duration(milliseconds: 300),
                                child: const Icon(Icons.keyboard_arrow_down,
                                    color: Colors.black54, size: 26),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Expandable Section with animation
                      AnimatedCrossFade(
                        duration: const Duration(milliseconds: 300),
                        firstChild: const SizedBox.shrink(),
                        secondChild: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          child: Column(
                            children: [
                              // Make predefined messages scrollable
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxHeight: 200, // adjust as per your UI
                                ),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: predefinedMessages.length,
                                  itemBuilder: (context, index) {
                                    final text = predefinedMessages[index];
                                    return Card(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      elevation: 1.5,
                                      child: RadioListTile<int>(
                                        dense: true,
                                        value: index,
                                        groupValue: selectedMessageIndex,
                                        onChanged: (val) {
                                          setState(() {
                                            selectedMessageIndex = val;
                                          });
                                        },
                                        title: Text(
                                          text,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                        controlAffinity:
                                            ListTileControlAffinity.leading,
                                        activeColor: appThemeMerunColor,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              if (selectedMessageIndex != null)
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      String message = predefinedMessages[
                                          selectedMessageIndex!];

                                      debugPrint(
                                          "Sending predefined message: $message");
                                      sendUserChatMessage(message);

                                      setState(() {
                                        selectedMessageIndex =
                                            null; // reset selection
                                      });
                                    },
                                    icon: const Icon(Icons.send, size: 18),
                                    label: const Text("Send Selected"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: appThemeMerunColor,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 18, vertical: 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      elevation: 3,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        crossFadeState: showQuickMessages
                            ? CrossFadeState.showSecond
                            : CrossFadeState.showFirst,
                      )
                    ],
                  ),
                )
              ],
            ),
          );
  }
}
