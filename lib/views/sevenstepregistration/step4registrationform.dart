import 'dart:math';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfieldsnew.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/step5registrationform.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

String concatenateLabels(List<DropdownItem<dynamic>> items) {
  return items.map((item) => item.label).join(", ");
}

String generateAboutMeString({
  required String name,
  required MyDropDownItemModel gender,
  required String age,
  required String height,
  required String complexion,
  required String religion,
  required String caste,
  required String familyMembers,
  required String livingLocation,
  required String qualification,
  required String schoolOrCollege,
  required String employmentLocation,
  required String companyName,
  required String designation,
  required String hobbies,
}) {
  String genderString = gender == gendersList.last ? 'woman' : 'man';

  if (PPSingletonClass.instance.userLanguageCode == 'te') {
    String teluguString =
        "నా వయసు $age సంవత్సరాలు. $height పొడవు, $complexion చాయలో ఉంటాను. $religion మతంలోని $caste సామాజికవర్గానికి చెందినవాడిని.  ";
    teluguString +=
        "నా కుటుంబంలో $familyMembers మంది సభ్యులు (తల్లిదండ్రులు మరియు తోబుట్టువులు) ఉన్నారు. ";
    teluguString +=
        "ప్రస్తుతం $livingLocation నివాసం ఉంటున్నారు. $schoolOrCollege లోని $qualification పూర్తి చేశాను. ";
    teluguString +=
        "ప్రస్తుతం నేను $employmentLocation లోని $companyName లో $designation గా పని చేస్తున్నాను. ";
    teluguString +=
        "సెలవు రోజుల్లో కుటుంబ సభ్యులకు సమయం కేటాయిస్తా. సంస్కృతీ సంప్రదాయాలను గౌరవిస్తా.";

    return teluguString;
  } else {
    String profileString =
        "I'm $age years old $genderString with $height height & $complexion complexion who belongs to $caste community and $religion religion. ";
    profileString +=
        "My family consists of $familyMembers members (My Parents, brother's and sister's) who are residing at $livingLocation now. ";
    profileString +=
        "I have completed my $qualification from $schoolOrCollege. Currently, I'm working as $designation at $companyName, $employmentLocation. ";
    profileString +=
        "Hobbies include $hobbies. I likes to spend free time with family & friends. ";
    profileString +=
        "Despite of hobbies and interests, I'm always attached to family & cultural roots in every step of life.";

    return profileString;
  }
}

class Step4RegistrationForm extends StatefulWidget {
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
  //     familyMembers: familyMembers, //Step 3
  final String amfamilyMembers;
  //     livingLocation: livingLocation, //Step 3
  final String amlivingLocation;

  const Step4RegistrationForm({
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
    required this.amfamilyMembers,
    required this.amheight,
    required this.amlivingLocation,
    required this.amqualification,
    required this.amreligion,
    required this.amschoolOrCollege,
  });
  @override
  State<Step4RegistrationForm> createState() => _Step4RegistrationFormState();
}

class _Step4RegistrationFormState extends State<Step4RegistrationForm> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Step4RegistrationForm');
    debugPrint(
      'userReligionId ${widget.userReligionId} userSubCasteId ${widget.userSubCasteId} userCasteId ${widget.userCasteId} userDenominationID ${widget.userDenominationID}',
    );
  }

  Future<void> updateSocioRegistration({
    required String regId,
    required String religion,
    required String denomination,
    required String subcaste,
    required String caste,
    required String star,
    required String raasi,
    required String gothram,
    required String diet,
    required String drink,
    required String smoke,
    required String interests,
    required String assets,
    required String pets,
    required String about,
  }) async {
    var params = {
      "id": regId,
      "religion": religion,
      "denomination": denomination,
      "subcaste": subcaste,
      "caste": caste,
      "star": star,
      "raasi": raasi,
      "gothram": gothram,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatesocioregistration,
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
          updateLifeRegistration(
            regId: widget.registrationId,
            diet: diet,
            drink: drink,
            smoke: smoke,
            interests: interests,
            assets: assets,
            pets: pets,
            about: about,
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

  Future<void> updateLifeRegistration({
    required String regId,
    required String diet,
    required String drink,
    required String smoke,
    required String interests,
    required String assets,
    required String pets,
    required String about,
  }) async {
    var params = {
      "id": widget.registrationId,
      "diet": diet,
      "drink": drink,
      "smoke": smoke,
      "interests": interests,
      "assets": assets,
      "pets": pets,
      "about": about,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updateliferegistration,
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
          gotoNextPage(successResponse.data!.first.regId!);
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

  void gotoNextPage(String regId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step5RegistrationForm(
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
        ),
      ),
    );
  }

  final registrationForm = GlobalKey<FormState>();

  final subCasteController = TextEditingController();

  final gothramorGotraController = TextEditingController();

  StarModel? selectedStar;

  RasiModel? selectedRasi;

  MyDropDownItemModel selectedFoodHabit = foodHabitsListStepFour.first;

  MyDropDownItemModel selectedSmoke = selfSmokeList.first;

  MyDropDownItemModel selectedDrink = selfDrinkList.first;

  List<DropdownItem> selectedHobbies = [];

  List<DropdownItem> selectedAssets = [];

  MyDropDownItemModel selectedInterestedOnPets = selfInterestOnPetsList.first;

  final aboutMeController = TextEditingController();

  int casteWidgetKey = Random().nextInt(100);

  int denominationSubsectWidgetKey = Random().nextInt(1000) + 100;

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

    aboutMeController.text = generateAboutMeString(
      name: widget.userName, // Free Registration
      gender: widget.userGender, // Free Registration
      age: widget.amage, // Free Registration
      religion: widget.amreligion, // Free Registration
      caste: widget.amcaste, // Free Registration
      height: widget.amheight, //Step 1
      complexion: widget.amcomplexion, //Step 1
      qualification: widget.amqualification, //Step 2
      schoolOrCollege: widget.amschoolOrCollege, //Step 2
      employmentLocation: widget.amemploymentLocation, //Step 2
      companyName: widget.amcompanyName, //Step 2
      designation: widget.amdesignation, //Step 2
      familyMembers: widget.amfamilyMembers, //Step 3
      livingLocation: widget.amlivingLocation, //Step 3
      hobbies: concatenateLabels(selectedHobbies), //Step 4
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriRegistrationAppBar(currentStep: 4),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: registrationForm,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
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
                        AppLocalizations.of(context).socioreligiousinformation,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    IgnorePointer(
                      ignoring: true,
                      child: Column(
                        children: [
                          ReligionsDropDownNew(
                            canweshowany: false,
                            onChanged: (newValue) {},
                            selectedOptionId: widget.userReligionId,
                          ),
                          const SizedBox(
                            height: kDefaultPadding,
                          ),
                          ((widget.userReligionId != '20') &&
                                  (widget.userReligionId.isNotEmpty))
                              ? CastesDropDownNew(
                                  canweshowany: false,
                                  key: Key(casteWidgetKey.toString()),
                                  onChanged: (newValue) {},
                                  religionId: widget.userReligionId,
                                  selectedCasteId: widget.userCasteId,
                                )
                              : const SizedBox(),
                          const SizedBox(
                            height: kDefaultPadding,
                          ),
                          ((widget.userReligionId == '2') ||
                                  (widget.userReligionId == '3'))
                              ? DenominationsDropDownNew(
                                  canweshowany: false,
                                  key: Key(
                                      denominationSubsectWidgetKey.toString()),
                                  onChanged: (newValue) {},
                                  religionId: widget.userReligionId,
                                  selectedSubCasteId: widget.userDenominationID,
                                )
                              : const SizedBox(),
                        ],
                      ),
                    ),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: AppLocalizations.of(context).subcaste,
                      controller: subCasteController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    StarsDropDown(
                      onChanged: (StarModel newValue) {
                        setState(() {
                          selectedStar = newValue;
                        });
                      },
                      selectedOption: selectedStar,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    RasisDropDown(
                      onChanged: (RasiModel newValue) {
                        setState(() {
                          selectedRasi = newValue;
                        });
                      },
                      selectedOption: selectedRasi,
                      hintText: AppLocalizations.of(context).raasizodiachint,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: AppLocalizations.of(context).gothramorgotra,
                      controller: gothramorGotraController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    formSectionTitle(
                        AppLocalizations.of(context).lifestyleinterests,
                        context),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    //Food Habits and Smoke
                    DropDownOption(
                      selectedValue: selectedFoodHabit,
                      titleLabel:
                          '${AppLocalizations.of(context).foodhabits} *',
                      valuesList: foodHabitsListStepFour,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedFoodHabit = newValue;
                        });
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    DropDownOption(
                      selectedValue: selectedSmoke,
                      titleLabel: AppLocalizations.of(context).smoke,
                      valuesList: selfSmokeList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedSmoke = newValue;
                        });
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding,
                    ),
                    DropDownOption(
                      selectedValue: selectedDrink,
                      titleLabel: AppLocalizations.of(context).drink,
                      valuesList: selfDrinkList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedDrink = newValue;
                        });
                      },
                    ),
                    PPMultiSelectionDropdown(
                      multiselectedValues: selectedHobbies,
                      titleLabel:
                          '${AppLocalizations.of(context).hobbiesorinterests}*',
                      valuesList: hobbiesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (List<DropdownItem> optionsSelected) {
                        debugPrint(
                          'Options selected are $optionsSelected ${optionsSelected.length}',
                        );
                        selectedHobbies = optionsSelected;
                      },
                    ),
                    //Drink and Hobbies/Interests*
                    // PPMultiSelectionDropdown(
                    //   multiselectedValues: selectedHobbies,
                    //   titleLabel:
                    //       '${AppLocalizations.of(context).hobbiesorinterests}*',
                    //   valuesList: selfHobbiesList,
                    //   errorMessage: AppLocalizations.of(context).pleaseselect,
                    //   onChanged: (List<DropdownItem> optionsSelected) {
                    //     debugPrint(
                    //       'Options selected are $optionsSelected ${optionsSelected.length}',
                    //     );
                    //     setState(() {
                    //       selectedHobbies = optionsSelected;
                    //     });
                    //   },
                    // ),

                    //Assets and Interest On Pets
                    PPMultiSelectionDropdown(
                      multiselectedValues: selectedAssets,
                      titleLabel: AppLocalizations.of(context).assets,
                      valuesList: selfAssetsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (List<DropdownItem> optionsSelected) {
                        debugPrint(
                          'Options selected are $optionsSelected ${optionsSelected.length}',
                        );

                        selectedAssets = optionsSelected;
                      },
                    ),
                    //Assets and Interest On Pets

                    DropDownOption(
                      selectedValue: selectedInterestedOnPets,
                      titleLabel: AppLocalizations.of(context).interestonpets,
                      valuesList: selfInterestOnPetsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedInterestedOnPets = newValue;
                        });
                      },
                    ),
                    const SizedBox(
                      height: kDefaultPadding / 2,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.95,
                      child: PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        hintText: AppLocalizations.of(context).aboutme,
                        maxLength: 1024,
                        maxLines: 8,
                        controller: aboutMeController,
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
                          width: MediaQuery.of(context).size.width * 0.475,
                          titleText: AppLocalizations.of(context).next,
                          onClick: () {
                            if (((registrationForm.currentState?.validate() ??
                                    false)) &&
                                (selectedHobbies.isNotEmpty)) {
                              debugPrint('Submit tapped in step 4');
                              updateSocioRegistration(
                                regId: widget.registrationId,
                                religion: widget.userReligionId,
                                denomination: widget.userDenominationID,
                                subcaste: subCasteController.text,
                                caste: widget.userCasteId,
                                star: selectedStar?.starId ?? '',
                                raasi: selectedRasi?.raasiId ?? '',
                                gothram: gothramorGotraController.text,
                                diet: selectedFoodHabit.value,
                                drink: selectedDrink.value,
                                smoke: selectedSmoke.value,
                                interests: selectedHobbies
                                    .map((e) => e.value)
                                    .join(','),
                                assets: selectedAssets
                                    .map((e) => e.value)
                                    .join(','),
                                pets: selectedInterestedOnPets.value,
                                about: aboutMeController.text,
                              );
                            } else {
                              if (selectedHobbies.isEmpty) {
                                EasyLoading.showError(
                                    AppLocalizations.of(context)
                                        .pleaseselecthobbiesinterests);
                              }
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
