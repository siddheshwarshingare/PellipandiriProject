import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class NamastePopUp extends StatefulWidget {
  const NamastePopUp({super.key});

  @override
  State<NamastePopUp> createState() => _NamastePopUpState();
}

class _NamastePopUpState extends State<NamastePopUp> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final emailIdController = TextEditingController();
  final messageController = TextEditingController();

  final ApiService apiService = ApiService();
  Future<void> submitHelpRequest(
    String regId,
    String profileId,
    String name,
    String mobile,
    String emailId,
    String message,
  ) async {
    var params = {
      "reg_id": regId,
      "profile_id": profileId,
      "name": name,
      "mobile": mobile,
      "email": emailId,
      "message": message,
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.helpcallback,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      debugPrint('Response Body:\n$responseBody');

      final contentType = baseResponse.headers['content-type'];

      if (contentType != null && contentType.contains('application/json')) {
        final decoded = jsonDecode(responseBody);
        SuccessMessageResponseModel successResponse =
            SuccessMessageResponseModel.fromJson(decoded);

        EasyLoading.dismiss();

        if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
          debugPrint('Success Response');
          EasyLoading.showSuccess(successResponse.data?.first.success ?? '');
          closePage();
        } else {
          EasyLoading.showError(
            successResponse.errorDetails?.first.errorDescription ?? "API Error",
          );
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError("Invalid response format from server.");
        debugPrint(
            'Invalid server response: Expected JSON, got something else.');
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    } catch (error) {
      EasyLoading.dismiss();

      debugPrint("Unexpected error occurred: $error");
    }
  }

  void closePage() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: SizedBox(
        // height: 568.0,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(color: appThemeYellowBgColor),
                width: double.infinity,
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                      ),
                      child: Text(
                        AppLocalizations.of(context).helprequestcallback,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: appThemeMerunColor,
                                  // backgroundColor: appThemeYellowBgColor,
                                ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: CircleAvatar(
                        backgroundColor: appThemeYellowBgColor,
                        child: Icon(
                          Icons.close,
                          color: appThemeMerunColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).name,
                      controller: nameController,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      hintText: AppLocalizations.of(context).mobileno,
                      controller: mobileNumberController,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.email,
                      hintText: AppLocalizations.of(context).emailid,
                      controller: emailIdController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(
                      height: 104,
                      child: PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        hintText: AppLocalizations.of(context).yourtextmessage,
                        controller: messageController,
                        maxLines: null,
                        expands: true,
                      ),
                    ),
                    PPTextButton(
                        titleText: AppLocalizations.of(context).submit,
                        onClick: () {
                          debugPrint('Namaste Help form submitted');
                          if (_formKey.currentState!.validate()) {
                            // FocusScope.of(context).unfocus();
                            submitHelpRequest(
                              '',
                              '',
                              nameController.text,
                              mobileNumberController.text,
                              emailIdController.text,
                              messageController.text,
                            );
                          }
                        })
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Stack(
      //   clipBehavior: Clip.none,
      //   children: <Widget>[
      //     Positioned(
      //       right: -40.0,
      //       top: -40.0,
      //       child: InkResponse(
      //         onTap: () {
      //           Navigator.of(context).pop();
      //         },
      //         child: CircleAvatar(
      //           backgroundColor: appThemeYellowBgColor,
      //           child: Icon(
      //             Icons.close,
      //             color: appThemeMerunColor,
      //           ),
      //         ),
      //       ),
      //     ),
      //     Form(
      //       key: _formKey,
      //       child: Column(
      //         mainAxisSize: MainAxisSize.min,
      //         crossAxisAlignment: CrossAxisAlignment.stretch,
      //         children: <Widget>[
      //           Container(
      //             decoration: BoxDecoration(color: appThemeYellowBgColor),
      //             child: Text(
      //               'Help / Request Callback',
      //               textAlign: TextAlign.center,
      //               maxLines: 1,
      //               overflow: TextOverflow.ellipsis,
      //               style: Theme.of(context).textTheme.titleMedium?.copyWith(
      //                     color: appThemeMerunColor,
      //                     backgroundColor: appThemeYellowBgColor,
      //                   ),
      //             ),
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.all(8.0),
      //             child: TextFormField(),
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.all(8.0),
      //             child: TextFormField(),
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.all(8.0),
      //             child: ElevatedButton(
      //               child: const Text("Submitß"),
      //               onPressed: () {
      //                 if (_formKey.currentState!.validate()) {
      //                   _formKey.currentState!.save();
      //                 }
      //               },
      //             ),
      //           )
      //         ],
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
