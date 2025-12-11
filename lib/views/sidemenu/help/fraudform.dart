import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcaptcharesponsemodel.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).faqsfull,

class ReportFraudFormWidget extends StatefulWidget {
  const ReportFraudFormWidget({
    super.key,
  });

  @override
  State<ReportFraudFormWidget> createState() => _ReportFraudFormWidgetState();
}

class _ReportFraudFormWidgetState extends State<ReportFraudFormWidget> {
  final reportFraudForm = GlobalKey<FormState>();

  final profileIdController = TextEditingController();

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final mobileNumberController = TextEditingController();

  final fraudsterProfileIDController = TextEditingController();

  final fraudsterNameController = TextEditingController();

  final fraudsterEmailController = TextEditingController();

  final fraudsterPhoneNoController = TextEditingController();

  final messageController = TextEditingController();

  final ApiService apiService = ApiService();

  Future<void> reportFraud(
    String email,
    String name,
    String profileId,
    String mobileNumber,
    String fraudProfileId,
    String fraudName,
    String fraudEmaildId,
    String fraudMobileNumber,
    String complaint,
    String attachedDocProof,
  ) async {
    setState(() {
      reportFraudForm.currentState?.reset();
    });
    var params = {
      "profile_id": profileId,
      "name": name,
      "email": email,
      "mobile": mobileNumber,
      "fraud_profile_id": fraudProfileId,
      "fraud_name": fraudName,
      "fraud_email": fraudEmaildId,
      "fraud_mobile": fraudMobileNumber,
      "complaint": complaint,
      "attached_document_proof": attachedDocProof,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.reportFraud,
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
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        debugPrint('Success Response');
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

  String captchaFromServer = '';

  final captchaController = TextEditingController();

  Future<void> getCaptcha() async {
    captchaController.text = '';
    var params = {
      "length": 8,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.getCapcha,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCaptchaResponseModel successResponse =
          GetCaptchaResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response ${successResponse.data?.first.captcha}');
        setState(() {
          captchaFromServer = successResponse.data?.first.captcha ?? '';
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
    debugPrint('Fraud Form');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCaptcha();
    });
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

    return Form(
      key: reportFraudForm,
      child: Column(
        children: [
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: profileIdController,
            hintText: AppLocalizations.of(context).profileid,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.name,
            controller: nameController,
            hintText: AppLocalizations.of(context).name,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.email,
            hintText: AppLocalizations.of(context).emailid,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.mobilenumber,
            controller: mobileNumberController,
            hintText: AppLocalizations.of(context).mobileno,
            maxLength: 10,
            keyboardType: TextInputType.phone,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: fraudsterProfileIDController,
            // hintText: 'Fraudster Profile Id',
            hintText: AppLocalizations.of(context).fraudsterprofileid,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            isOptionalField: true,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.name,
            controller: fraudsterNameController,
            hintText: AppLocalizations.of(context).name,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            isOptionalField: true,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.mobilenumber,
            controller: fraudsterPhoneNoController,
            hintText: AppLocalizations.of(context).mobileno,
            enableBorder: enabeldBorder,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            focusedBorder: focusedBorder,
            isOptionalField: true,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.email,
            controller: fraudsterEmailController,
            hintText: AppLocalizations.of(context).emailid,
            keyboardType: TextInputType.emailAddress,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            isOptionalField: true,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: messageController,
            hintText: AppLocalizations.of(context).message,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 200,
                  height: 48.0,
                  padding: const EdgeInsets.all(4.0),
                  decoration: BoxDecoration(
                    color: HexColor('C5B7A4'),
                    borderRadius: const BorderRadius.all(
                      Radius.circular(8.0),
                    ),
                    border: Border.all(
                      color: appThemeMerunColor,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      captchaFromServer,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: getCaptcha,
                  icon: Icon(
                    Icons.refresh,
                    color: appThemeMerunColor,
                    size: 32.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: captchaController,
            hintText: AppLocalizations.of(context).verifycaptcha,
            maxLines: 1,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            errorMessage: '',
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          // FormBuilderFilePicker(
          //   name: AppLocalizations.of(context).attachments,
          //   previewImages: false,
          //   allowMultiple: false,
          //   onChanged: (value) {
          //     debugPrint('onChanged value is $value');
          //   },
          //   onFileLoading: (value) {
          //     debugPrint('onFileLoading value is $value');
          //   },
          //   // customTypeViewerBuilder: (children) => Row(
          //   //   mainAxisAlignment: MainAxisAlignment.end,
          //   //   children: children,
          //   // ),
          //   decoration: InputDecoration(
          //     enabledBorder: enabeldBorder,
          //     focusedBorder: focusedBorder,
          //     //AppLocalizations.of(context).choosefile
          //     labelText: AppLocalizations.of(context).attachdocumentproof,
          //     labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
          //           fontWeight: FontWeight.normal,
          //           color: Colors.black,
          //         ),
          //   ),
          //   typeSelectors: [
          //     TypeSelector(
          //       type: FileType.any,
          //       selector: Row(
          //         children: <Widget>[
          //           Container(
          //             padding: const EdgeInsets.all(8.0),
          //             decoration: BoxDecoration(
          //               color: appThemeYellowBgColor,
          //               borderRadius: const BorderRadius.all(
          //                 Radius.circular(8.0),
          //               ),
          //               border: Border.all(
          //                 color: appThemeYellowBgColor,
          //               ),
          //             ),
          //             child: Text(
          //               AppLocalizations.of(context).choosefile,
          //               textAlign: TextAlign.center,
          //               style:
          //                   Theme.of(context).textTheme.titleMedium?.copyWith(
          //                         fontWeight: FontWeight.normal,
          //                         color: appThemeMerunColor,
          //                       ),
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //   ],
          // ),
          const SizedBox(
            height: kDefaultPadding,
          ),

          //Submit Button
          PPCTextButton(
              bgColor: appThemeMerunColor,
              titleColor: appThemeYellowBgColor,
              borderColor: appThemeMerunColor,
              titleText: AppLocalizations.of(context).submit,
              onClick: () {
                debugPrint('Submit event registration tapped');
                if (captchaController.text == captchaFromServer) {
                  if (reportFraudForm.currentState?.validate() ?? false) {
                    reportFraud(
                      emailController.text,
                      nameController.text,
                      profileIdController.text,
                      mobileNumberController.text,
                      fraudsterProfileIDController.text,
                      fraudsterNameController.text,
                      fraudsterEmailController.text,
                      fraudsterPhoneNoController.text,
                      messageController.text,
                      '',
                    );
                  }
                } else {
                  EasyLoading.showError(
                    AppLocalizations.of(context).pleaseprovidevaliddata,
                  );
                }
              }),
        ],
      ),
    );
  }
}
