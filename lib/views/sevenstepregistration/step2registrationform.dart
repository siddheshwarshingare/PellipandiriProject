import 'dart:math';

import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/step3registrationform.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';

class Step2RegistrationForm extends StatefulWidget {
  final String registrationId;
  final String profileId;
  final MyDropDownItemModel userGender;
  final String userReligionId;
  final String userCasteId;
  final String userSubCasteId;
  final String userName;
  final String userMobile;
  final String userEmail;
  final String userDOB;
  final String userDenominationID;
  //     age: age, // Free Registration
  final String amage;
  //     religion: religion, // Free Registration
  final String amreligion;
  //     caste: caste, // Free Registration
  final String amcaste;
  //     height: height, //Step 1
  final String amheight;
  //     complexion: complexion, //Step 1
  final String amcomplexion;
  const Step2RegistrationForm({
    super.key,
    required this.registrationId,
    required this.profileId,
    required this.userGender,
    required this.userReligionId,
    required this.userCasteId,
    required this.userSubCasteId,
    required this.userName,
    required this.userMobile,
    required this.userEmail,
    required this.userDOB,
    required this.userDenominationID,
    required this.amage,
    required this.amcaste,
    required this.amcomplexion,
    required this.amheight,
    required this.amreligion,
  });
  @override
  State<Step2RegistrationForm> createState() => _Step2RegistrationFormState();
}

class _Step2RegistrationFormState extends State<Step2RegistrationForm> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Step2RegistrationForm');
  }

  Future<void> updateStep2Information({
    required String regId,
    required String education,
    required String qualification,
    // "specialization": " cs",
    required String specialization,
    // "college": " srt",
    required String college,
    // "university": " jntu",
    required String university,
    // "study": " nl",
    required String study,
    // "year": " 2021",
    required String year,
    // "designation": " Working",
    required String designation,
    // "experience": " 3",
    required String experience,
    // "edu_company": " India",
    required String eduCompany,
    // "occupation": " 12",
    required String occupation,
    // "location": " warangal",
    required String location,
    // "occudetails": " Working",
    required String occudetails,
    // "annualno": " 1",
    required String annualno,
    // "income": " 3"
    required String income,
  }) async {
    var params = {
      "id": regId,
      "education": education,
      "qualification": qualification,
      "specialization": specialization,
      "college": college,
      "university": university,
      "study": study,
      "year": year,
      "designation": designation,
      "experience": experience,
      "edu_company": eduCompany,
      "occupation": occupation,
      "location": location,
      "occudetails": occudetails,
      "annualno": annualno,
      "income": income,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateeducationreg,
        {
          "type": '',
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UpdateRegistrationResponseModel successResponse =
          UpdateRegistrationResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (widget.registrationId == successResponse.data!.first.regId!) {
          // gotoNextPage(
          //   successResponse.data!.first.regId!,
          //   widget.profileId,
          // );
          gotoNextPage(
            successResponse.data!.first.regId!,
            widget.profileId,
            amcompanyName: eduCompany,
            amdesignation: occudetails,
            amemploymentLocation: location,
            amqualification: qualification,
            amschoolOrCollege: college,
          );
        } else {
          EasyLoading.showError(
            "Something went wrong registration ids mismatch ${successResponse.data!.first.regId!} ${widget.registrationId}",
          );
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

  void gotoNextPage(
    String regId,
    String profileId, {
    required String amcompanyName,
    required String amdesignation,
    required String amemploymentLocation,
    required String amqualification,
    required String amschoolOrCollege,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step3RegistrationForm(
          registrationId: widget.registrationId,
          profileId: widget.profileId,
          userCasteId: widget.userCasteId,
          userGender: widget.userGender,
          userReligionId: widget.userReligionId,
          userSubCasteId: widget.userSubCasteId,
          userName: widget.userName,
          userEmail: widget.userEmail,
          userMobile: widget.userMobile,
          userDOB: widget.userDOB,
          userDenominationID: widget.userDenominationID,
          amage: widget.amage,
          amcaste: widget.amcaste,
          amcompanyName: amcompanyName,
          amcomplexion: widget.amcomplexion,
          amdesignation: amdesignation,
          amemploymentLocation: amemploymentLocation,
          amheight: widget.amheight,
          amqualification: amqualification,
          amreligion: widget.amreligion,
          amschoolOrCollege: amschoolOrCollege,
        ),
      ),
    );
  }

  final registrationForm = GlobalKey<FormState>();

  String selectedEducation = '';

  // String selectedYearOfPassing = DateTime.now().year.toString();

  // List<String> yearOfPassingList = List<String>.generate(
  //     45, (int index) => (2023 - index).toString(),
  //     growable: true);

  final yearOfPassingController = TextEditingController();

  final qualificationController = TextEditingController();

  final specializationController = TextEditingController();

  final schoolOrCollegeController = TextEditingController();

  final boardOrUniverSityController = TextEditingController();

  final placeOfStudyController = TextEditingController();

  MyDropDownItemModel selectedEmployementStatus = employementStatusList.first;

  WorkingEmployeeModel? selectedDesignation;

  final companyNameController = TextEditingController();

  final totalWorkExpController = TextEditingController();

  final employmentLocationController = TextEditingController();

  IncomeTypeModel? selectedAnnualIncome;

  MyDropDownItemModel selectedCurrency = currencyList.first;

  int incomewidgetKey = Random().nextInt(100);

  int designationWidgetKey = Random().nextInt(10000) + 1000;

  @override
  Widget build(BuildContext context) {
    var focusedBorder = const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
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
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
      borderSide: BorderSide(
        color: Colors.grey,
      ),
    );
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriRegistrationAppBar(currentStep: 2),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: registrationForm,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: AppLocalizations.of(context)
                                .trytofillallthedetailsitwillevaluteyourprofile,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.grey,
                                ),
                          ),
                        ],
                      ),
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).education, context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    EducationsDropDown(
                      canweshowany: false,
                      onChanged: (String newValue) {
                        setState(() {
                          selectedEducation = newValue;
                        });
                      },
                      selectedOptionId: selectedEducation,
                      placeholdertext: AppLocalizations.of(context).education,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: AppLocalizations.of(context).qualification,
                      controller: qualificationController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                AppLocalizations.of(context).specialization,
                            controller: specializationController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                '${AppLocalizations.of(context).schoolorcollege}*',
                            controller: schoolOrCollegeController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                AppLocalizations.of(context).boardoruniversity,
                            controller: boardOrUniverSityController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                '${AppLocalizations.of(context).placeofstudy} *',
                            controller: placeOfStudyController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                      ],
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: AppLocalizations.of(context).yearofpassing,
                      controller: yearOfPassingController,
                      keyboardType: TextInputType.number,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).employmentdetails,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    DropDownOption(
                      selectedValue: selectedEmployementStatus,
                      titleLabel:
                          AppLocalizations.of(context).employeementstatus,
                      valuesList: employementStatusList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        selectedEmployementStatus = newValue;
                        designationWidgetKey += 1;
                        selectedDesignation = null;
                        if (mounted) {
                          setState(() {});
                        }
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    WorkingEmployeeDropDown(
                      canweshowany: false,
                      key: Key(designationWidgetKey.toString()),
                      employementStatus: selectedEmployementStatus.value,
                      hintText: '${AppLocalizations.of(context).designation}*',
                      onChanged: (WorkingEmployeeModel newValue) {
                        setState(() {
                          selectedDesignation = newValue;
                        });
                      },
                      selectedOption: selectedDesignation,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    (selectedEmployementStatus == employementStatusList.first)
                        ? Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Expanded(
                                    child: PPFormTextfield(
                                      type: PPFormTextFieldType.custom,
                                      hintText:
                                          '${AppLocalizations.of(context).companyname}*',
                                      controller: companyNameController,
                                      enableBorder: enabeldBorder,
                                      focusedBorder: focusedBorder,
                                      isOptionalField:
                                          (selectedEmployementStatus ==
                                              employementStatusList.last),
                                    ),
                                  ),
                                  Expanded(
                                    child: PPFormTextfield(
                                      type: PPFormTextFieldType.custom,
                                      hintText:
                                          '${AppLocalizations.of(context).totalworkexperience}(${AppLocalizations.of(context).yrs})',
                                      controller: totalWorkExpController,
                                      enableBorder: enabeldBorder,
                                      focusedBorder: focusedBorder,
                                      keyboardType: TextInputType.number,
                                      isOptionalField:
                                          (selectedEmployementStatus ==
                                              employementStatusList.last),
                                    ),
                                  ),
                                ],
                              ),
                              PPFormTextfield(
                                type: PPFormTextFieldType.custom,
                                hintText:
                                    '${AppLocalizations.of(context).employmentlocation}*',
                                controller: employmentLocationController,
                                enableBorder: enabeldBorder,
                                focusedBorder: focusedBorder,
                                isOptionalField: (selectedEmployementStatus ==
                                    employementStatusList.last),
                              ),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              DropDownOption(
                                errorMessage:
                                    AppLocalizations.of(context).pleaseselect,
                                onChanged: (MyDropDownItemModel currencyId) {
                                  // incomefilt = newValue.incomeTypeId ?? '';
                                  setState(() {
                                    selectedCurrency = currencyId;
                                    incomewidgetKey += 1;
                                    selectedAnnualIncome = null;
                                  });
                                },
                                valuesList: currencyList,
                                selectedValue: selectedCurrency,
                                titleLabel:
                                    AppLocalizations.of(context).currency,
                              ),
                              const SizedBox(
                                height: kDefaultPadding / 2,
                              ),
                              IncomeTypesDropDown(
                                canweshowany: false,
                                incomeType: selectedCurrency.value,
                                key: Key(incomewidgetKey.toString()),
                                hintText:
                                    '${AppLocalizations.of(context).annualincome}*',
                                onChanged: (IncomeTypeModel newValue) {
                                  setState(() {
                                    selectedAnnualIncome = newValue;
                                  });
                                },
                                selectedOption: selectedAnnualIncome,
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        PreviousButton(
                          width: MediaQuery.of(context).size.width * 0.475,
                          titleText: AppLocalizations.of(context).previous,
                          onClick: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        NextButton(
                          width: MediaQuery.of(context).size.width * 0.475,
                          titleText: AppLocalizations.of(context).next,
                          onClick: () {
                            // gotoNextPage(
                            //   widget.registrationId,
                            //   widget.profileId,
                            // );

                            if ((registrationForm.currentState?.validate() ??
                                false)) {
                              debugPrint(
                                  'selectedEmployementStatus $selectedEmployementStatus selectedDesignation $selectedDesignation selectedAnnualIncome $selectedAnnualIncome');
                              if ((selectedEmployementStatus ==
                                  employementStatusList.first)) {
                                if ((selectedDesignation == null) &&
                                    (selectedAnnualIncome == null)) {
                                  EasyLoading.showError(
                                    AppLocalizations.of(context)
                                        .pleasefillrequiredfields,
                                  );
                                  return;
                                }
                              }
                              updateStep2Information(
                                regId: widget.registrationId,
                                education: selectedEducation,
                                qualification: qualificationController.text,
                                specialization: specializationController.text,
                                college: schoolOrCollegeController.text,
                                university: boardOrUniverSityController.text,
                                study: placeOfStudyController.text,
                                year: yearOfPassingController.text,
                                designation:
                                    selectedDesignation?.occupationId ?? '',
                                experience: totalWorkExpController.text,
                                eduCompany: companyNameController.text,
                                occupation:
                                    selectedDesignation?.occupationId ?? '',
                                location: employmentLocationController.text,
                                occudetails:
                                    selectedDesignation?.occupation ?? '',
                                annualno: selectedCurrency.value,
                                income: selectedAnnualIncome?.income ?? '',
                              );
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
