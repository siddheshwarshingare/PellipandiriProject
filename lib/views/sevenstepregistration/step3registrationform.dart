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
import 'package:pellipandiri/views/sevenstepregistration/step4registrationform.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
// AppLocalizations.of(context).aboutus

class Step3RegistrationForm extends StatefulWidget {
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
  //     qualification: qualification, //Step 2
  final String amqualification;
  //     schoolOrCollege: schoolOrCollege, //Step 2
  final String amschoolOrCollege;
  //     employmentLocation: employmentLocation, //Step 2
  final String amemploymentLocation;
  //     companyName: companyName, //Step 2
  final String amcompanyName;
  //     designation: designation, //Step 2
  final String amdesignation;
  const Step3RegistrationForm({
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
    required this.amcompanyName,
    required this.amcomplexion,
    required this.amdesignation,
    required this.amemploymentLocation,
    required this.amheight,
    required this.amqualification,
    required this.amreligion,
    required this.amschoolOrCollege,
  });
  @override
  State<Step3RegistrationForm> createState() => _Step3RegistrationFormState();
}

class _Step3RegistrationFormState extends State<Step3RegistrationForm> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Step3RegistrationForm');
  }

  Future<void> updateStep3Information({
    required String regId,
    required String family,
    required String father,
    required String mother,
    required String fatherOccupationId,
    required String motherOccupationId,
    required String familymembers,
    required String familyType,
    required String familyincome,
    required String familyhome,
    required String familyliving,
    required String brothersMarried,
    required String brothersUnmarried,
    required String sistersMarried,
    required String sistersUnmarried,
    required String currencyId,
  }) async {
    var params = {
      "id": regId,
      "family_details": family,
      "father": father,
      "mother": mother,
      // "id": regId,
      // "family_details": family,
      // "father": father,
      // "mother": mother,
      "father_occupation_id": fatherOccupationId,
      // "father_occupation_id": fatherOccupationId,
      "mother_occupation_id": motherOccupationId,
      // "mother_occupation_id": motherOccupationId,
      "family_members": familymembers,
      // "family_members": familymembers,
      "family_type": familyType,
      // "family_type": familyType,
      "familyincome": familyincome,
      // "familyincome": familyincome,
      "family_incometype": currencyId,
      // "familyhome": familyhome,
      "familyhome": familyhome,
      // "familyliving": familyliving,
      "familyliving": familyliving,
      // "brothers_married": brothersMarried,
      "brothers_married": brothersMarried,
      // "brothers_unmarried": brothersUnmarried,
      "brothers_unmarried": brothersUnmarried,
      // "sisters_married": sistersMarried,
      "sisters_married": sistersMarried,
      // "sisters_unmarried": sistersUnmarried,
      "sisters_unmarried": sistersUnmarried,
      // "lang": ApiConstants.languageId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateotherreg,
        {
          "type": ApiConstants.clientType,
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
        gotoNextPage(
          familymembers,
          familyliving,
        );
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
    String amfamilyMembers,
    String amlivingLocation,
  ) {
    debugPrint(
      'userReligionId ${widget.userReligionId} userSubCasteId ${widget.userSubCasteId} userCasteId ${widget.userCasteId} userDenominationID ${widget.userDenominationID}',
    );
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Step4RegistrationForm(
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
          amcompanyName: widget.amcompanyName,
          amcomplexion: widget.amcomplexion,
          amdesignation: widget.amdesignation,
          amemploymentLocation: widget.amemploymentLocation,
          amfamilyMembers: amfamilyMembers,
          amheight: widget.amheight,
          amlivingLocation: amlivingLocation,
          amqualification: widget.amqualification,
          amreligion: widget.amreligion,
          amschoolOrCollege: widget.amschoolOrCollege,
        ),
      ),
    );
  }

  final registrationForm = GlobalKey<FormState>();

  MyDropDownItemModel selectedFamilyType = selfFamilyTypeList.first;

  final noOfFamilyMembersController = TextEditingController();

  final fatherNameController = TextEditingController();

  OccupationModel? selectedFatherOccupation;

  IncomeTypeModel? selectedfamilyIncome;
  MyDropDownItemModel selectedCurrency = currencyList.first;

  int incomewidgetKey = Random().nextInt(100);

  final motherNameController = TextEditingController();

  OccupationModel? selectedMotherOccupation;

  final homeTownController = TextEditingController();

  final familyCurrentlyLivingController = TextEditingController();

  final fewWordsAboutFamilyController = TextEditingController();

  List<String> counsinsList =
      List<String>.generate(10, (counter) => "$counter");

  String selectedBrothersUnmarried = '0';

  String selectedBrothersMarried = '0';

  String selectedSistersUnmarried = '0';

  String selectedSistersMarried = '0';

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
        appBar: const PellipandiriRegistrationAppBar(currentStep: 3),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: registrationForm,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,),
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
                        AppLocalizations.of(context).familydetails, context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: DropDownOption(
                            selectedValue: selectedFamilyType,
                            titleLabel:
                                '${AppLocalizations.of(context).familytype}*',
                            valuesList: selfFamilyTypeList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedFamilyType = newValue;
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                '${AppLocalizations.of(context).numberoffamilymembers} *',
                            controller: noOfFamilyMembersController,
                            keyboardType: TextInputType.number,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                      ],
                    ),
                //             String selectedCurrency = 'INR';
                    // String selectedCurrencyID = '1';
                    // CurrencyDropDown(
                    //   onChanged: (String selectedCurreny, String currencyId) {
                    //     // incomefilt = newValue.incomeTypeId ?? '';
                    //     setState(() {
                    //       selectedCurrency = selectedCurreny;
                    //       selectedCurrencyID = currencyId;
                    //       incomewidgetKey += 1;
                    //       selectedfamilyIncome = null;
                    //     });
                    //   },
                    //   selectedOption: selectedCurrency,
                    //   hintText: AppLocalizations.of(context).currency,
                    // ),
                      const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    DropDownOption(
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel currencyId) {
                        // incomefilt = newValue.incomeTypeId ?? '';
                        setState(() {
                          selectedCurrency = currencyId;
                          incomewidgetKey += 1;
                          selectedfamilyIncome = null;
                        });
                      },
                      valuesList: currencyList,
                      selectedValue: selectedCurrency,
                      titleLabel: AppLocalizations.of(context).currency,
                    ),
                      const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    IncomeTypesDropDown(
                      canweshowany: false,
                      incomeType: selectedCurrency.value,
                      key: Key(incomewidgetKey.toString()),
                      hintText: AppLocalizations.of(context).familyincome,
                      onChanged: (IncomeTypeModel newValue) {
                        setState(() {
                          selectedfamilyIncome = newValue;
                        });
                      },
                      selectedOption: selectedfamilyIncome,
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
                                '${AppLocalizations.of(context).father} ${AppLocalizations.of(context).name}',
                            controller: fatherNameController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8,bottom: 8),
                            child: OccupationsDropDown(
                                canweshowany: false,
                                hintText:
                                    '${AppLocalizations.of(context).father} ${AppLocalizations.of(context).occupation}',
                                onChanged: (OccupationModel newVlaue) {
                                  selectedFatherOccupation = newVlaue;
                                },
                                selectedOption: selectedFatherOccupation),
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
                                '${AppLocalizations.of(context).mother} ${AppLocalizations.of(context).name}',
                            controller: motherNameController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8,bottom: 8),
                            child: OccupationsDropDown(
                                canweshowany: false,
                                hintText:
                                    '${AppLocalizations.of(context).mother} ${AppLocalizations.of(context).occupation}',
                                onChanged: (OccupationModel newVlaue) {
                                  selectedMotherOccupation = newVlaue;
                                },
                                selectedOption: selectedMotherOccupation),
                          ),
                        ),
                      ],
                    ),
                    
                    Center(
                      child: Text(
                        AppLocalizations.of(context).brothers,
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ),  const SizedBox(
                     height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: StringsDropDownWidget(
                            selectedValue: selectedBrothersUnmarried,
                            titleLabel: AppLocalizations.of(context).unmarried,
                            valuesList: counsinsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedBrothersUnmarried = newValue!;
                              });
                            },
                          ),
                        ),
                           const SizedBox(
                     width: kDefaultPadding / 2,
                    ),
                        Expanded(
                          child: StringsDropDownWidget(
                            selectedValue: selectedBrothersMarried,
                            titleLabel: AppLocalizations.of(context).married,
                            valuesList: counsinsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedBrothersMarried = newValue!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    
                    Center(
                      child: Text(
                        AppLocalizations.of(context).sisters,
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ),
                       const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: StringsDropDownWidget(
                            selectedValue: selectedSistersUnmarried,
                            titleLabel: AppLocalizations.of(context).unmarried,
                            valuesList: counsinsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedSistersUnmarried = newValue!;
                              });
                            },
                          ),
                        ),
                           const SizedBox(
                      width: kDefaultPadding / 2,
                    ),
                        Expanded(
                          child: StringsDropDownWidget(
                            selectedValue: selectedSistersMarried,
                            titleLabel: AppLocalizations.of(context).married,
                            valuesList: counsinsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedSistersMarried = newValue!;
                              });
                            },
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
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText:
                                '${AppLocalizations.of(context).familycurrentliving} *',
                            controller: familyCurrentlyLivingController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText: AppLocalizations.of(context).familyhometown,
                            controller: homeTownController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        hintText:
                            AppLocalizations.of(context).fewwordsaboutyourfamily,
                        maxLength: 256,
                        maxLines: 8,
                        controller: fewWordsAboutFamilyController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                        isOptionalField: true,
                      ),
                    ),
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
                          titleText: AppLocalizations.of(context).next,
                          width: MediaQuery.of(context).size.width * 0.475,
                          onClick: () {
                            // gotoNextPage();
                            if (registrationForm.currentState?.validate() ??
                                false) {
                              updateStep3Information(
                                regId: widget.registrationId,
                                family: fewWordsAboutFamilyController.text,
                                father: fatherNameController.text,
                                mother: motherNameController.text,
                                fatherOccupationId:
                                    selectedFatherOccupation!.occupationId!,
                                motherOccupationId:
                                    selectedMotherOccupation!.occupationId!,
                                familymembers: noOfFamilyMembersController.text,
                                familyType: selectedFamilyType.value,
                                familyincome: selectedfamilyIncome!.incomeId!,
                                familyhome: homeTownController.text,
                                familyliving:
                                    familyCurrentlyLivingController.text,
                                brothersMarried: selectedBrothersMarried,
                                brothersUnmarried: selectedBrothersUnmarried,
                                sistersMarried: selectedSistersMarried,
                                sistersUnmarried: selectedSistersUnmarried,
                                currencyId: selectedCurrency.value,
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
