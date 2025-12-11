import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class LeaveMessageScreen extends StatefulWidget {
  const LeaveMessageScreen({super.key});

  @override
  State<LeaveMessageScreen> createState() => _LeaveMessageScreenState();
}

class _LeaveMessageScreenState extends State<LeaveMessageScreen> {
  final leaveMessageForm = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final mobileNumberController = TextEditingController();

  final emailController = TextEditingController();

  final profileIdController = TextEditingController();

  final issueDescriptionController = TextEditingController();

  MyDropDownItemModel selectedIssue = leavemessageIssuesList.first;

  final ApiService apiService = ApiService();

  void resetForm() {
    profileIdController.text = '';
    nameController.text = '';
    emailController.text = '';
    selectedIssue = leavemessageIssuesList.first;
    issueDescriptionController.text = '';
    mobileNumberController.text = '';
    leaveMessageForm.currentState?.reset();
  }

  Future<void> sendLeaveMessage(
    String profileId,
    String email,
    String issues,
    String description,
    String mobile,
    String otherbrief,
  ) async {
    var params = {
      "profile_id": profileId,
      "email": email,
      "issues": issues,
      "description": description,
      "mobile": mobile,
      "otherbrief": otherbrief,
      "lang": ApiConstants.languageId,
    };
    resetForm();
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.leavemessage,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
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
            'Thanks for contacting us, we will work on it.');
        closeView();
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
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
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

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriAppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: titleWithDecorationBottom(
                        context,
                        // AppLocalizations.of(context).leavemessage customersupport,
                        // 'Leave a Message / Customer Support',
                        '${AppLocalizations.of(context).leavemessage} / ${AppLocalizations.of(context).customersupport}'),
                  ),
                  const SizedBox(
                    height: kDefaultPadding,
                  ),
                  Form(
                    key: leaveMessageForm,
                    child: Column(
                      children: [
                        PPFormTextfield(
                          type: PPFormTextFieldType.name,
                          controller: nameController,
                          hintText: AppLocalizations.of(context).name,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.mobilenumber,
                          controller: mobileNumberController,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.email,
                          controller: emailController,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          keyboardType: TextInputType.emailAddress,
                          isOptionalField: true,
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          controller: profileIdController,
                          hintText: AppLocalizations.of(context).profileid,
                          isOptionalField: true,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                        ),
                        DropDownOption(
                          titleLabel: AppLocalizations.of(context).issue,
                          selectedValue: selectedIssue,
                          valuesList: leavemessageIssuesList,
                          errorMessage:
                              AppLocalizations.of(context).pleaseselect,
                          onChanged: (MyDropDownItemModel newValue) {
                            setState(() {
                              selectedIssue = newValue;
                            });
                          },
                        ),
                        PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          controller: issueDescriptionController,
                          hintText: AppLocalizations.of(context).description,
                          maxLines: 4,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                        ),
                        const SizedBox(
                          height: kDefaultPadding,
                        ),
                        PPCTextButton(
                            bgColor: appThemeMerunColor,
                            titleColor: appThemeYellowBgColor,
                            borderColor: appThemeMerunColor,
                            titleText: AppLocalizations.of(context).submit,
                            onClick: () {
                              debugPrint('Submit Leave a message tapped');
                              if ((leaveMessageForm.currentState?.validate() ??
                                  false)) {
                                var userProfileId = profileIdController.text;
                                var useremail = emailController.text;
                                var issueDesc = issueDescriptionController.text;
                                var mobileNo = mobileNumberController.text;
                                var username = nameController.text;
                                nameController.text = '';
                                mobileNumberController.text = '';
                                emailController.text = '';
                                profileIdController.text = '';
                                selectedIssue = leavemessageIssuesList.first;
                                issueDescriptionController.text = '';
                                leaveMessageForm.currentState?.reset();

                                sendLeaveMessage(
                                  userProfileId,
                                  useremail,
                                  selectedIssue.value,
                                  issueDesc,
                                  mobileNo,
                                  username,
                                );
                              }
                            }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
