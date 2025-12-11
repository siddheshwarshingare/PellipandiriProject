import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcaptcharesponsemodel.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:form_builder_file_picker/form_builder_file_picker.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).faqsfull,

class ReportGrievanceFormWidget extends StatefulWidget {
  const ReportGrievanceFormWidget({
    super.key,
  });

  @override
  State<ReportGrievanceFormWidget> createState() =>
      _ReportGrievanceFormWidgetState();
}

class _ReportGrievanceFormWidgetState extends State<ReportGrievanceFormWidget> {
  final reportGrievanceForm = GlobalKey<FormState>();

  final profileIdController = TextEditingController();

  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final mobileNumberController = TextEditingController();

  final urlController = TextEditingController();

  final fraudsterNameController = TextEditingController();

  final fraudsterEmailController = TextEditingController();

  final complaintController = TextEditingController();

  List<DropdownItem> selectedGrievanceIssues = [];

  final ApiService apiService = ApiService();

  Future<void> reportGrievance(
    String profileId,
    String name,
    String email,
    String mobileNumber,
    String linkOfThePage,
    String reason,
    String complaint,
  ) async {
    setState(() {
      reportGrievanceForm.currentState?.reset();
    });
    var params = {
      "grievanceprofileid": profileId,
      "grievancename": name,
      "grievanceemail": email,
      "grievancephone": mobileNumber,
      "grievanceurl": linkOfThePage,
      "grievancereason": reason,
      "grievancecomplaint": complaint,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.reportGrievance,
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
        reportGrievanceForm.currentState?.reset();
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
      key: reportGrievanceForm,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            keyboardType: TextInputType.emailAddress,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.mobilenumber,
            controller: mobileNumberController,
            hintText: AppLocalizations.of(context).mobileno,
            enableBorder: enabeldBorder,
            maxLength: 10,
            focusedBorder: focusedBorder,
            keyboardType: TextInputType.phone,
          ),
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: urlController,
            hintText: AppLocalizations.of(context).enterurlofthepage,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 10.0,
            ),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppLocalizations.of(context).grievancenote,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ],
              ),
            ),
          ),
          // DropDownOption(
          //   selectedValue: selectedIssue,
          //   titleLabel: AppLocalizations.of(context).reason,
          //   valuesList: grievanceIssuesList,
          //   errorMessage: AppLocalizations.of(context).pleaseselect,
          //   onChanged: (MyDropDownItemModel newValue) {
          //     setState(() {
          //       selectedIssue = newValue;
          //     });
          //   },
          // ),
          PPMultiSelectionDropdown(
            multiselectedValues: selectedGrievanceIssues,
            titleLabel: '${AppLocalizations.of(context).reason}*',
            valuesList: grievanceIssuesList,
            errorMessage: AppLocalizations.of(context).pleaseselect,
            onChanged: (List<DropdownItem> optionsSelected) {
              debugPrint(
                'Options selected are $optionsSelected ${optionsSelected.length}',
              );
              selectedGrievanceIssues = optionsSelected;
            },
          ),

          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: complaintController,
            hintText: AppLocalizations.of(context).complaintconcernindetail,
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
          FormBuilderFilePicker(
            name: AppLocalizations.of(context).attachments,
            previewImages: false,
            allowMultiple: false,
            onChanged: (value) {
              debugPrint('onChanged value is $value');
            },
            onFileLoading: (value) {
              debugPrint('onFileLoading value is $value');
            },
            // customTypeViewerBuilder: (children) => Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   children: children,
            // ),
            decoration: InputDecoration(
              enabledBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              labelText: AppLocalizations.of(context).attachdocumentproof,
              labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
            ),
            typeSelectors: [
              TypeSelector(
                type: FileType.any,
                selector: Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: appThemeYellowBgColor,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                        border: Border.all(
                          color: appThemeYellowBgColor,
                        ),
                      ),
                      child: Text(
                        AppLocalizations.of(context).choosefile,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
          Center(
            child: PPCTextButton(
                bgColor: appThemeMerunColor,
                titleColor: appThemeYellowBgColor,
                borderColor: appThemeMerunColor,
                titleText: AppLocalizations.of(context).submit,
                onClick: () {
                  debugPrint('Submit event registration tapped');
                  if (captchaController.text == captchaFromServer) {
                    if ((reportGrievanceForm.currentState?.validate() ??
                            false) &&
                        selectedGrievanceIssues.isNotEmpty) {
                      reportGrievance(
                        profileIdController.text,
                        nameController.text,
                        emailController.text,
                        mobileNumberController.text,
                        urlController.text,
                        selectedGrievanceIssues.map((e) => e.value).join(','),
                        complaintController.text,
                      );
                    }
                  } else {
                    EasyLoading.showError(
                      AppLocalizations.of(context).pleaseprovidevaliddata,
                    );
                  }
                }),
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 10.0,
            ),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: AppLocalizations.of(context).grievanceofficer,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          decoration: TextDecoration.underline,
                          fontWeight: FontWeight.bold,
                          decorationThickness: 2.0,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text:
                        '''\n${AppLocalizations.of(context).eenadupellipandiri}.net''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text: '''\n ${AppLocalizations.of(context).address} : ''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text:
                        '''${AppLocalizations.of(context).eenaduoffice}, ${AppLocalizations.of(context).ramojifilmcity}, ${AppLocalizations.of(context).anajpurvillage}, ${AppLocalizations.of(context).rangareddydist}, ${AppLocalizations.of(context).telangana}, - 501512''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text: '''\n ${AppLocalizations.of(context).email}: ''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text: '''reportgrievance@eenadupellipandiri.net''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                  TextSpan(
                    text:
                        ''' \n ${AppLocalizations.of(context).grievancebottomnote}''',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
        ],
      ),
    );
  }
}
