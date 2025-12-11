// ignore_for_file: use_build_context_synchronously

import 'package:age_calculator/age_calculator.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:flutter_pw_validator/flutter_pw_validator.dart';
import 'package:pellipandiri/views/sevenstepregistration/step2registrationform.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
// AppLocalizations.of(context).aboutus

class Step1RegistrationForm extends StatefulWidget {
  final String registrationId;
  final String profileId;
  final MyDropDownItemModel userGender;
  final String userReligionId;
  final String userCasteId;
  final String userDenominationID;
  final String userSubCasteId;
  final String userName;
  final String userMobile;
  final String userEmail;
  final String userDOB;
  //     religion: religion, // Free Registration
  final String amreligion;
  //     caste: caste, // Free Registration
  final String amcaste;
  const Step1RegistrationForm({
    super.key,
    required this.registrationId,
    required this.profileId,
    required this.userGender,
    required this.userReligionId,
    required this.userCasteId,
    required this.userSubCasteId,
    required this.userDenominationID,
    required this.userName,
    required this.userMobile,
    required this.userEmail,
    required this.userDOB,
    required this.amcaste,
    required this.amreligion,
  });

  @override
  State<Step1RegistrationForm> createState() => _Step1RegistrationFormState();
}

class _Step1RegistrationFormState extends State<Step1RegistrationForm> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Step1RegistrationForm');
    _updateGendersList('en'); // Initialize with default language
    selectedGender = gendersList.first; // Default to the first item
    currentLanguage = 'en';
    //{"register_id":"583012","profile_id":"EP281999"}
  }

  void _updateGendersList(String lang) {
    gendersList = [
      MyDropDownItemModel(
        'M',
        (lang == 'en') ? 'Male' : 'పురుషుడు',
      ),
      MyDropDownItemModel(
        'F',
        (lang == 'en') ? 'Female' : 'స్త్రీ',
      ),
    ];
    setState(() {
      selectedGender = gendersList.first;
    });
  }

  Future<void> updateStep1Information({
    required String registerId,
    required String name,
    required String registerby,
    required String gender,
    required String placeofbirth,
    required String dayOfBirth,
    required String monthOfBirth,
    required String yearOfBirth,
    required String hourOfBirth,
    required String age,
    required String minuteOfBirth,
    required String ampmOfBirth,
    required String complexion,
    required String height,
    required String heightValue,
    required String weight,
    required String maritalstatus,
    required String canspeak,
    required String mothertongue,
    required String bloodgroup,
    required String bodytype,
    required String healthInfo,
    required String physicalstatus,
    required String aboutPhysicalStatus,
    required String child,
    required String password,
    required String amage,
  }) async {
    var params = {
      "id": registerId,
      "name": name,
      "registerby": registerby,
      "gender": gender,
      "placeofbirth": placeofbirth,
      "day": dayOfBirth,
      "month": monthOfBirth,
      "year": yearOfBirth,
      "hour": hourOfBirth,
      "minute": minuteOfBirth,
      "second": ampmOfBirth,
      "complexion": complexion,
      "height": height,
      "weight": weight,
      "maritalstatus": maritalstatus,
      "canspeak": canspeak,
      "mothertongue": mothertongue,
      "bloodgroup": bloodgroup,
      "bodytype": bodytype,
      "health_info": healthInfo,
      "physicalstatus": physicalstatus,
      "about_physical_status": aboutPhysicalStatus,
      "child": child,
      "password": password,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateregistration,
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
        if (widget.registrationId == successResponse.data!.first.regId!) {
          // gotoNextPage(
          //   successResponse.data!.first.regId!,
          //   widget.profileId,
          // );
          gotoNextPage(
            successResponse.data!.first.regId!,
            widget.profileId,
            amcomplexion: selectedComplexion.label,
            amheight: heightValue,
            amage: amage,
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
    required String amcomplexion,
    required String amheight,
    required String amage,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step2RegistrationForm(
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
          amage: amage,
          amcaste: widget.amcaste,
          amcomplexion: amcomplexion,
          amheight: amheight,
          amreligion: widget.amreligion,
        ),
      ),
    );
  }

  final registrationForm = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  final dateOfBirthController = TextEditingController();

  final ageController = TextEditingController();

  final placeOfBirthController = TextEditingController();

  final timeOfBirthController = TextEditingController();

  final weightController = TextEditingController();
  //Type of Disability
  final typeOfDisability = TextEditingController();

  // Health Info
  final healthInfo = TextEditingController();

  List<String> selectedKnowLanguages = [];

  HeightModel? selectedHeight;

  bool hidePassword = true;

  MyDropDownItemModel selectedRegisteredBy = registerByList.first;

  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  String? currentLanguage; // Track the current language

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  List<String> noOfChildrenList =
      List<String>.generate(10, (counter) => "$counter");

  String selectedNoOfChildren = '0';

  //Complexion
  MyDropDownItemModel selectedComplexion = selfComplexionsList.first;

  //Blood Group
  MyDropDownItemModel selectedBloogGroup = bloodGroupsList.first;

  //Body Type
  MyDropDownItemModel selectedBodyType = selfBodyTypeList.first;

  //Physical Status*
  MyDropDownItemModel selectedPhysicalStatus = physicalStatusList.first;

  //Mother Tongue*
  LanguageModel? selectedMotherTongue;

  @override
  Widget build(BuildContext context) {
    // Detect the current language from AppLocalizations
    String newLang = AppLocalizations.of(context).localeName;

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      _updateGendersList(newLang);
      currentLanguage = newLang;
    }

    selectedGender = widget.userGender;
    nameController.text = widget.userName;
    dateOfBirthController.text = widget.userDOB;
    DateDuration? ageDuration;

    if (dateOfBirthController.text.length > 3) {
      DateTime birthday =
          DateFormat('dd-MMMM-' 'yyyy').parse(dateOfBirthController.text);

      // Find out your age as of today's date 2021-03-08
      ageDuration = AgeCalculator.age(birthday);
      debugPrint(
        'Your age is $ageDuration',
      );
      ageController.text =
          '${ageDuration.years} ${AppLocalizations.of(context).yrs}';
    }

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
        appBar: const PellipandiriRegistrationAppBar(currentStep: 1),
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
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: RichText(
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
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).basicinformation, context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).name,
                      controller: nameController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isReadOnly: true,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.password,
                      hintText: AppLocalizations.of(context).password,
                      controller: passwordController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      obscureText: hidePassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          debugPrint('Show Password');
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: hidePassword ? Colors.grey : Colors.red,
                        ),
                      ),
                    ),
                    Center(
                      child: FlutterPwValidator(
                        controller: passwordController,
                        minLength: 6,
                        uppercaseCharCount: 1,
                        lowercaseCharCount: 1,
                        numericCharCount: 1,
                        specialCharCount: 1,
                        successColor: HexColor('1DA526'),
                        width: MediaQuery.of(context).size.width * 0.8,
                        height: 136,
                        onSuccess: () {
                          debugPrint('onSuccess');
                        },
                        onFail: () {
                          debugPrint('onFail');
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 6.0,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.confirmpassword,
                      password: passwordController.text,
                      hintText: AppLocalizations.of(context).confirmpassword,
                      controller: confirmPasswordController,
                      enableBorder: enabeldBorder,
                      obscureText: true,
                      focusedBorder: focusedBorder,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.45,
                          height: 56,
                          child: DropDownOption(
                            selectedValue: selectedRegisteredBy,
                            titleLabel:
                                AppLocalizations.of(context).registeredby,
                            valuesList: registerByList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedRegisteredBy = newValue;
                              });
                            },
                          ),
                        ),
                        const SizedBox(
                          width: kDefaultPadding / 2,
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.45,
                          height: 56,
                          child: AbsorbPointer(
                            absorbing: true,
                            child: DropDownOption(
                                titleLabel:
                                    '${AppLocalizations.of(context).gender}*',
                                selectedValue: selectedGender,
                                valuesList: gendersList,
                                errorMessage:
                                    AppLocalizations.of(context).pleaseselect,
                                onChanged: (MyDropDownItemModel newValue) {
                                  setState(() {
                                    selectedGender = newValue;
                                  });
                                }),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    DropDownOption(
                        titleLabel:
                            '${AppLocalizations.of(context).maritalstatus}*',
                        selectedValue: selectedMaritalStatus,
                        valuesList: maritalStatusList,
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (MyDropDownItemModel newValue) {
                          selectedMaritalStatus = newValue;
                        }),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    (selectedMaritalStatus == maritalStatusList.first)
                        ? const SizedBox()
                        : StringsDropDownWidget(
                            selectedValue: selectedNoOfChildren,
                            titleLabel:
                                AppLocalizations.of(context).noofchildren,
                            valuesList: noOfChildrenList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (String? newValue) {
                              setState(() {
                                selectedNoOfChildren = newValue!;
                              });
                            },
                          ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.name,
                            hintText: AppLocalizations.of(context).dateofbirth,
                            controller: dateOfBirthController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isReadOnly: true,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText: AppLocalizations.of(context).age,
                            controller: ageController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isReadOnly: true,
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
                                '${AppLocalizations.of(context).placeofbirth}*',
                            controller: placeOfBirthController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                          ),
                        ),
                        Expanded(
                          child: PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            onTap: () async {
                              TimeOfDay? pickedTime = await showTimePicker(
                                initialTime: TimeOfDay.now(),
                                context: context,
                                initialEntryMode: TimePickerEntryMode.input,
                                builder: (BuildContext context, Widget? child) {
                                  return MediaQuery(
                                    data: MediaQuery.of(context)
                                        .copyWith(alwaysUse24HourFormat: true),
                                    child: child!,
                                  );
                                },
                              );
                              if (pickedTime != null) {
                                String raw = pickedTime.format(
                                    context); // Could be "16:11" OR "4:11 PM"
                                debugPrint("Selected Raw Time: $raw");

                                DateTime parsed;

                                if (raw.contains("AM") || raw.contains("PM")) {
                                  parsed = DateFormat("h:mm a")
                                      .parse(raw); // 12-hour input
                                } else {
                                  parsed = DateFormat("HH:mm")
                                      .parse(raw); // 24-hour input
                                }

                                String finalTime =
                                    DateFormat("hh:mm a").format(parsed);
                                debugPrint("Final Time: $finalTime");

                                setState(() {
                                  timeOfBirthController.text = finalTime;
                                });
                              } else {
                                debugPrint("Time is not selected");
                              }
                            },
                            isReadOnly: true,
                            hintText: AppLocalizations.of(context).timeofbirth,
                            controller: timeOfBirthController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    HeightDropDown(
                      onChanged: (HeightModel newValue) {
                        setState(() {
                          selectedHeight = newValue;
                        });
                      },
                      selectedOption: selectedHeight,
                      placeholdertext:
                          '${AppLocalizations.of(context).height}*',
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: '${AppLocalizations.of(context).weight}*',
                      controller: weightController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    //Complexion
                    //Blood Group
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: DropDownOption(
                            selectedValue: selectedComplexion,
                            titleLabel:
                                '${AppLocalizations.of(context).complexion}*',
                            valuesList: selfComplexionsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedComplexion = newValue;
                              });
                            },
                          ),
                        ),
                        const SizedBox(
                          width: kDefaultPadding / 2,
                        ),
                        Expanded(
                          child: DropDownOption(
                            selectedValue: selectedBloogGroup,
                            titleLabel:
                                '${AppLocalizations.of(context).bloodgroup}*',
                            valuesList: bloodGroupsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedBloogGroup = newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    //Body Type
                    //Physical Status*
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: DropDownOption(
                            selectedValue: selectedBodyType,
                            titleLabel:
                                '${AppLocalizations.of(context).bodytype}*',
                            valuesList: selfBodyTypeList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedBodyType = newValue;
                              });
                            },
                          ),
                        ),
                        const SizedBox(
                          width: kDefaultPadding / 2,
                        ),
                        Expanded(
                          child: DropDownOption(
                            selectedValue: selectedPhysicalStatus,
                            titleLabel:
                                '${'${AppLocalizations.of(context).physicalstatus}*'}*',
                            valuesList: physicalStatusList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedPhysicalStatus = newValue;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    //Type of Disability
                    // Health Info
                    (selectedPhysicalStatus == physicalStatusList.last)
                        ? PPFormTextfield(
                            type: PPFormTextFieldType.name,
                            hintText:
                                AppLocalizations.of(context).typeofdisabilty,
                            controller: typeOfDisability,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          )
                        : const SizedBox.shrink(),

                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      hintText: AppLocalizations.of(context).healthinfo,
                      controller: healthInfo,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                    //   children: [
                    //     SizedBox(
                    //       width: MediaQuery.of(context).size.width * 0.5,
                    //       child:
                    //           (selectedPhysicalStatus == physicalStatusList.last)
                    //               ? PPFormTextfield(
                    //                   type: PPFormTextFieldType.name,
                    //                   hintText: AppLocalizations.of(context)
                    //                       .typeofdisabilty,
                    //                   controller: typeOfDisability,
                    //                   enableBorder: enabeldBorder,
                    //                   focusedBorder: focusedBorder,
                    //                   isOptionalField: true,
                    //                 )
                    //               : const SizedBox(),
                    //     ),
                    //     SizedBox(
                    //       width: MediaQuery.of(context).size.width * 0.5,
                    //       child:
                    //       PPFormTextfield(
                    //         type: PPFormTextFieldType.name,
                    //         hintText: AppLocalizations.of(context).healthinfo,
                    //         controller: healthInfo,
                    //         enableBorder: enabeldBorder,
                    //         focusedBorder: focusedBorder,
                    //         isOptionalField: true,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    MotherTongueLanguagesDropdown(
                      hintText: '${AppLocalizations.of(context).mothertongue}*',
                      onChanged: (LanguageModel newValue) {
                        selectedMotherTongue = newValue;
                      },
                      selectedOption: selectedMotherTongue,
                    ),
                    // PPMultiSelectionDropdown(
                    //     titleLabel: AppLocalizations.of(context).languagesknown,
                    //     multiselectedValues: selectedKnowLanguages,
                    //     valuesList: mtLanguagesList,
                    //     onChanged: (optionsSelected) {
                    //       setState(() {
                    //         selectedKnowLanguages = optionsSelected;
                    //       });
                    //     }),
                    MultiSelectLanguagesDropDown(
                        titleLabel: AppLocalizations.of(context).languagesknown,
                        selectedValues: selectedKnowLanguages,
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (optionsSelected) {
                          debugPrint(
                              'MultiSelectLanguagesDropDown $optionsSelected');
                          selectedKnowLanguages = optionsSelected;
                        }),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    NextButton(
                      width: MediaQuery.of(context).size.width * 0.475,
                      titleText: AppLocalizations.of(context).next,
                      onClick: () {
                        debugPrint('Step 1 registration next tapped');
                        DateTime tempDate = DateFormat('dd-MMMM-' 'yyyy')
                            .parse(dateOfBirthController.text);
                        debugPrint(
                          'Date of birth controller ==> ${dateOfBirthController.text}',
                        );
                        debugPrint(
                          'tempDate ==> $tempDate day ${tempDate.day} month  ${tempDate.month} year ${tempDate.year}',
                        );
                        // gotoNextPage(widget.registrationId, widget.profileId);
                        if (registrationForm.currentState?.validate() ??
                            false) {
                          String hourOfBirth = '';
                          String minuteOfBirth = '';
                          String ampmOfBirth = '';
                          if (timeOfBirthController.text.isNotEmpty) {
                            DateTime birthTime = DateFormat('hh:mm aa')
                                .parse(timeOfBirthController.text);
                            debugPrint(
                              'birthTime ==> $birthTime hour ${birthTime.hour} minutes  ${birthTime.minute} seconds ${birthTime.second}',
                            );
                            hourOfBirth = birthTime.hour.toString();
                            minuteOfBirth = birthTime.minute.toString();
                            ampmOfBirth = (birthTime.hour >= 12) ? 'PM' : 'AM';
                            debugPrint(
                              'hourOfBirth ==> $hourOfBirth minuteOfBirth $minuteOfBirth ampmOfBirth  $ampmOfBirth',
                            );
                          }
                          updateStep1Information(
                            registerId: widget.registrationId,
                            name: nameController.text,
                            registerby: selectedRegisteredBy.value,
                            gender: selectedGender.value,
                            placeofbirth: placeOfBirthController.text,
                            dayOfBirth: tempDate.day.toString(),
                            monthOfBirth: tempDate.month.toString(),
                            yearOfBirth: tempDate.year.toString(),
                            hourOfBirth: hourOfBirth,
                            age: ageController.text,
                            amage: (ageDuration?.years ?? 0).toString(),
                            minuteOfBirth: minuteOfBirth,
                            ampmOfBirth: ampmOfBirth,
                            complexion: selectedComplexion.value,
                            height: selectedHeight?.heightid ?? '',
                            heightValue: selectedHeight?.height ?? '',
                            weight: weightController.text,
                            maritalstatus: selectedMaritalStatus.value,
                            canspeak: selectedKnowLanguages.join(','),
                            mothertongue: selectedMotherTongue?.langId ?? '',
                            bloodgroup: selectedBloogGroup.value,
                            bodytype: selectedBodyType.value,
                            healthInfo: healthInfo.text,
                            physicalstatus: selectedPhysicalStatus.value,
                            aboutPhysicalStatus: typeOfDisability.text,
                            child: selectedNoOfChildren,
                            password: generateMd5(
                              passwordController.text,
                            ),
                          );
                        }
                      },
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

  EdgeInsets responsivePadding(BuildContext context,
      {double topPercent = 0.01,
      double bottomPercent = 0.01,
      double leftPercent = 0.03,
      double rightPercent = 0.03}) {
    final size = MediaQuery.of(context).size;
    return EdgeInsets.only(
      top: size.height * topPercent,
      bottom: size.height * bottomPercent,
      left: size.width * leftPercent,
      right: size.width * rightPercent,
    );
  }
}
