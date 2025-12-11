import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class AddToFavPopup extends StatefulWidget {
  final String fromRegId;
  final String toRegId;

  const AddToFavPopup({
    super.key,
    required this.fromRegId,
    required this.toRegId,
  });

  @override
  State<AddToFavPopup> createState() => _AddToFavPopupState();
}

class _AddToFavPopupState extends State<AddToFavPopup> {
  final messageController = TextEditingController();

  Future<void> addFavProfile() async {
    var params = {
      "userid": widget.toRegId,
      "comment": messageController.text,
      "MEMBER_ID": widget.fromRegId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.postbookmark,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse =
          SaveRecordResponse2.fromJson(jsonDecode(responseBody));

      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        popView();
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

  void popView() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.93),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gradient Header with favourite icon
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xffff6f61), Color(0xffd63384)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.favorite_rounded,
                          size: 48, color: Colors.white),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context).addtofavourites,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Body
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 16),
                  child: Column(
                    children: [
                      // Comment Field
                      TextField(
                        controller: messageController,
                        maxLines: 4,
                        maxLength: 200,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context).comments,
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Color(0xffd63384), width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Confirmation Text
                      Text(
                        AppLocalizations.of(context)
                            .areyousuretofavoritethisprofile,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: 20),

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                AppLocalizations.of(context).no,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffd63384),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                elevation: 2,
                              ),
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                addFavProfile();
                              },
                              child: Text(
                                AppLocalizations.of(context).yes,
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BlockUserPopup extends StatefulWidget {
  final String fromRegId;
  final String toRegId;
  const BlockUserPopup({
    super.key,
    required this.fromRegId,
    required this.toRegId,
  });

  @override
  State<BlockUserPopup> createState() => _BlockUserPopupState();
}

class _BlockUserPopupState extends State<BlockUserPopup> {
  final messageController = TextEditingController();

  Future<void> blockUserProfile() async {
    var params = {
      "USERID": widget.toRegId,
      "COMMENT": messageController.text,
      "MEMBER_ID": widget.fromRegId,
      "PROFILE_STATUS": 'block',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    final apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.userblock,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse =
          SaveRecordResponse2.fromJson(jsonDecode(responseBody));

      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        Navigator.pop(context);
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
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.93),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gradient Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xffe5383b), Color(0xffa4161a)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.block_rounded,
                          size: 48, color: Colors.white),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context).blockprofile,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Body
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 16),
                  child: Column(
                    children: [
                      // Comment Field
                      TextField(
                        controller: messageController,
                        maxLines: 4,
                        maxLength: 200,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context).comments,
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Color(0xffa4161a), width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Confirmation Text
                      Text(
                        AppLocalizations.of(context)
                            .areyousuretoblockthisprofile,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: 20),

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                AppLocalizations.of(context).no,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffa4161a),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                elevation: 2,
                              ),
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                blockUserProfile();
                              },
                              child: Text(
                                AppLocalizations.of(context).yes,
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class IgnoreUserPopup extends StatefulWidget {
  final String fromRegId;
  final String toRegId;
  const IgnoreUserPopup({
    super.key,
    required this.fromRegId,
    required this.toRegId,
  });

  @override
  State<IgnoreUserPopup> createState() => _IgnoreUserPopupState();
}

class _IgnoreUserPopupState extends State<IgnoreUserPopup> {
  final messageController = TextEditingController();

  Future<void> ignoreUserProfile() async {
    var params = {
      "USERID": widget.toRegId,
      "COMMENT": messageController.text,
      "MEMBER_ID": widget.fromRegId,
      "PROFILE_STATUS": 'ignore',
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    final ApiService apiService = ApiService();

    try {
      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.userblock,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse =
          SaveRecordResponse2.fromJson(jsonDecode(responseBody));

      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        Navigator.pop(context);
      } else {
        EasyLoading.showError(
            successResponse.errorDetails?.first.errorDescription ??
                "API Error");
      }
    } catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent, // for custom decoration
      insetPadding: const EdgeInsets.all(20),
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.93),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gradient header with icon
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xffd6336c), Color(0xff800f2f)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.person_off_rounded,
                          size: 48, color: Colors.white),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context).ignoreprofile,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 16),
                  child: Column(
                    children: [
                      TextField(
                        controller: messageController,
                        maxLines: 4,
                        maxLength: 200,
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context).comments,
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Color(0xff800f2f), width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        AppLocalizations.of(context)
                            .areyousuretoignorethisprofile,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const SizedBox(height: 20),

                      // Buttons Row
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                AppLocalizations.of(context).no,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff800f2f),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                elevation: 2,
                              ),
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                ignoreUserProfile();
                              },
                              child: Text(
                                AppLocalizations.of(context).yes,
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BlockUserChatPopup extends StatefulWidget {
  final String receiverRegisterId;
  final String senderRegisterId;
  const BlockUserChatPopup({
    super.key,
    required this.receiverRegisterId,
    required this.senderRegisterId,
  });

  @override
  State<BlockUserChatPopup> createState() => _BlockUserChatPopupState();
}

class _BlockUserChatPopupState extends State<BlockUserChatPopup> {
  final messageController = TextEditingController();
  void blockButton() {
    ClipRRect(
      // Clip it cleanly.
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 276.0,
          width: 180.0,
          color: Colors.grey.withValues(alpha: .1),
          alignment: Alignment.center,
          child: PPleadingIconTextButton(
            titleText: AppLocalizations.of(context).unblock,
            onClick: () {
              debugPrint(
                'photo profile unlock tapped',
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
          ),
        ),
      ),
    );
  }

  Future<void> blockUserChat(String chatMessageText) async {
    EasyLoading.show();
    final params = {
      "receiver_register_id": widget.receiverRegisterId,
      "sender_register_id": widget.senderRegisterId,
      "chat_message_text": chatMessageText,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    final ApiService apiService = ApiService();

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.blockchatApi,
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
        debugPrint('Success Response for messages get 123654799987456321');
        blockButton();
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

  void popView() {
    Navigator.of(context).pop();
  }

  List<String> selectedOptions = [];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> userChatBlockReasonsList = [
      {
        "title": AppLocalizations.of(context).dintlikeprofile,
        "value": '1',
      },
      {
        "title": AppLocalizations.of(context).foundbettermatch,
        "value": '2',
      },
      {
        "title": AppLocalizations.of(context).missingcompatibility,
        "value": '3',
      },
      {
        "title": AppLocalizations.of(context).didntmatchhoroscope,
        "value": '4',
      },
      {
        "title": AppLocalizations.of(context).askingformoney,
        "value": '5',
      },
      {
        "title": AppLocalizations.of(context).usingbadlanguagemisbehaving,
        "value": '6',
      },
      {
        "title": AppLocalizations.of(context).doingmorecallsmessages,
        "value": '7',
      },
      {
        "title": AppLocalizations.of(context).others,
        "value": '8',
      },
    ];
    var focusedBorder = const OutlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromARGB(
          255,
          144,
          12,
          61,
        ),
      ),
    );

    var enabeldBorder = const OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        // height: MediaQuery.of(context).size.height * 0.9,
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              underLineTextWithCustomColor(
                context,
                AppLocalizations.of(context).blockreport,
                Colors.red,
                Colors.red,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: userChatBlockReasonsList.length,
                itemBuilder: (context, index) => CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  value: selectedOptions
                      .contains(userChatBlockReasonsList[index]["value"]),
                  onChanged: (value) {
                    if (selectedOptions
                        .contains(userChatBlockReasonsList[index]["value"])) {
                      selectedOptions
                          .remove(userChatBlockReasonsList[index]["value"]);
                    } else {
                      selectedOptions
                          .add(userChatBlockReasonsList[index]["value"]);
                    }
                    if (mounted) {
                      setState(() {});
                    }
                  },
                  title: Text(
                    userChatBlockReasonsList[index]["title"],
                    style: const TextStyle(color: Colors.black87),
                  ),
                ),
              ),
              (selectedOptions.contains(userChatBlockReasonsList.last['value']))
                  ? PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: messageController,
                      hintText: AppLocalizations.of(context).reason,
                      focusedBorder: focusedBorder,
                      enableBorder: enabeldBorder,
                    )
                  : const SizedBox.shrink(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Text(
                AppLocalizations.of(context).blockuserchatnote,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.red,
                    ),
              ),
              PPCTextButton(
                titleText: AppLocalizations.of(context).submit,
                onClick: () {
                  if (((selectedOptions.contains(
                              userChatBlockReasonsList.last['value'])) &&
                          messageController.text.isEmpty) ||
                      selectedOptions.isEmpty) {
                    EasyLoading.showError(AppLocalizations.of(context)
                        .plaseselectatleastonereasonforblocking);
                  } else {
                    blockUserChat(messageController.text);
                    Navigator.pop(context);
                  }
                },
                titleColor: Colors.white,
                borderColor: Colors.red,
                bgColor: Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
