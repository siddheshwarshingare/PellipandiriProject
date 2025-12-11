import 'dart:math';

import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/afterlogin/profile/citymultiselection.dart';
import 'package:pellipandiri/views/afterlogin/profile/countrymultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/educationmultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/statemultiselctiondropdwon.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/sevenstepregistration/step4registrationform.dart';
import 'package:pellipandiri/views/sevenstepregistration/step7registrationform.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

//AppLocalizations.of(context).state,
String generatePartnerString({
  required String gender,
  required String minAge,
  required String maxAge,
  required String minMaxHeight,
  required String complexion,
  required String caste,
  required String religion,
  required String designation,
  required String livingCity,
  required String hobbies,
}) {
  if (PPSingletonClass.instance.userLanguageCode == 'te') {
    String singularStr =
        gender == gendersList.first ? 'జీవిత భాగస్వామి' : 'వరుడు';
    String teluguString =
        "నాకు కాబోయే $singularStr కనీసం $minMaxHeight ఉండాలి, $complexion ఛాయ ఉండాలి, వయసు $minAge నుండి $maxAge ఏళ్లకు మించకూడదు. $religion మతం $caste సామాజిక వర్గానికి చెందినవారై ఉండాలి. ";
    teluguString += (gender == gendersList.first)
        ? " $designation వృత్తి నిర్వహిస్తుండాలి. పెళ్లి తర్వాత $livingCity మారాల్సి ఉంటుంది.  కుటుంబ సభ్యులతో కలిసిపోయే తత్వం కలిగి ఉండాలి."
        : "వృత్తిరీత్యా $designationగా పనిచేస్తుండాలి. నా ఇష్టాలకు, అభిప్రాయాలకు గౌరవం ఇవ్వాలి. పెళ్లి తర్వాత కెరీర్‌లో ముందుకెళ్లేందుకు అండగా నిలవాలి. నన్ను ప్రేమగా ఆప్యాయంగా చూసుకోవాలి. కుటుంబ పరిస్థితులను అర్థం చేసుకుని నడుచుకోవాలి.";
    return teluguString;
  } else {
    String profileString = (gender == "Male")
        ? "I'm looking for $minMaxHeight height, $complexion Complexion Women with the age of $minAge to $maxAge years old . She must be from $caste community and $religion religion. She  should be a $designation professional women and willing to relocate to $livingCity location after marriage. She can persue her interests  by fulfilling family responsibilities. She should be open to live with my  and my extended family relations. She should be fun filled and cheerful with the hobbies of $hobbies"
        : "I'm looking for $minMaxHeight height,  $complexion Complexion Men with the age of $minAge to $maxAge years old . He must be from $caste community and $religion religion. He  should be a $designation professional man and willing to encourage my interests after marriage.  He must be caring , loving and understandable partner by the ability of fulfilling family responsibilities. He should be fun filled and  cheerful with the hobbies of $hobbies.";
    return profileString;
  }
}

class Step6RegistrationForm extends StatefulWidget {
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
  const Step6RegistrationForm({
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
  });
  @override
  State<Step6RegistrationForm> createState() => _Step6RegistrationFormState();
}

class _Step6RegistrationFormState extends State<Step6RegistrationForm> {
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Step6RegistrationForm');
  }

  Future<void> updateStepInformation0({
    // "id": "582756",
    required String regId,
    // "profile": "EP281833",
    required String profile,
    // "pminage": "21",
    required String pminage,
    // "pmaxage": "35",
    required String pmaxage,
    // "pminheight": "1",
    required String pminheight,
    // "pmaxheight": "17",
    required String pmaxheight,
    // "pminweight": "",
    required String pminweight,
    // "pmaxweight": "",
    required String pmaxweight,
    // "pcomplexion": "Very Fair",
    required String pcomplexion,
    // "pabout": "",
    required String pabout,
    // "preligion": "1",
    required String preligion,
    // "pcaste": "390",
    required String pcaste,
    // "pmarital": "1",
    required String pdenominationsubsect,
    required String psubcaste,
    required String pmarital,
    // "peducation": "5",
    required String peducation,
    // "poccupation": "13",
    required String poccupation,
    // "preg_no": "1",
    required String pregNo,
    // "pincome": "16",
    required String pincome,
    // "plocation": "1",
    required String plocation,
    // "pcitizen": "1",
    required String pcitizen,
    // "pstate": "2",
    required String pstate,
    // "pcity": "13",
    required String pcity,
    // "pdiet": "1",
    required String pdiet,
    // "psmoke": "",
    required String psmoke,
    // "pdrink": "",
    required String pdrink,
    // "phy_marry_status": "",
    required String phyMarryStatus,
    // "reg_partner_hobbies": "1",
    required String regPartnerHobbies,
    // "reg_partner_assets": "1",
    required String regPartnerAssets,
    // "reg_partner_pets": "",
    required String regPartnerPets,
    // "partner_family_type": "Joint Family"
    required String partnerFamilyType,
  }) async {
    var params = {
      "id": regId,
      "profile": profile,
      "pminage": pminage,
      "pmaxage": pmaxage,
      "pminheight": pminheight,
      "pmaxheight": pmaxheight,
      "pminweight": pminweight,
      "pmaxweight": pmaxweight,
      "pcomplexion": pcomplexion,
      "pabout": pabout,
      "preligion": preligion,
      "pcaste": pcaste,
      "pmarital": pmarital,
      "peducation": peducation,
      "poccupation": poccupation,
      "preg_no": pregNo,
      "pincome": pincome,
      "plocation": plocation,
      "pcitizen": pcitizen,
      "pstate": pstate,
      "pcity": pcity,
      "pdiet": pdiet,
      "psmoke": psmoke,
      "pdrink": pdrink,
      "phy_marry_status": phyMarryStatus,
      "reg_partner_hobbies": regPartnerHobbies,
      "reg_partner_assets": regPartnerAssets,
      "reg_partner_pets": regPartnerPets,
      "partner_family_type": partnerFamilyType,
      "denomination": pdenominationsubsect,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatepartnerreg,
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
          gotoNextPage();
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

  void gotoNextPage() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Step7RegistrationForm(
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

  int eligibleMinAge = 18;

  MyDropDownItemModel selectedGender = gendersList.first;

  String selectedMinAge = '18';

  String selectedMaxAge = '28';

  HeightModel? selectedMinHeight;

  HeightModel? selectedMaxHeight;
  List<DropdownItem> maritalStatusValueMultiple = [];
  List<String> selectEducation = [];

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  MyDropDownItemModel selectedComplexion = complexionsList.last;

  String selectedEducation = '';

  MyDropDownItemModel selectedEmployment = employementStatusList.first;

  MyDropDownItemModel selectedCurrency = currencyList.first;

  int incomewidgetKey = Random().nextInt(100);

  CountryModel? selectedCitizenship;
  // StateModel? selectedState;
  // CityModel? selectedCity;
  List<String> selectedCityIds = [];

  // CountryModel? selectedLivingCountry;
  List<String> selectedCountryIds = [];
  List<String> selectedStateIds = [];
  MyDropDownItemModel selectedFamilyType = familyTypeList.last;

  WorkingEmployeeModel? selectedDesignation;

  IncomeTypeModel? selectedAnnualIncome;

  bool areYouWillingtoMarryFromOtherCasteOrReligion = false;

  MyDropDownItemModel selectedFoodHabit = foodHabitsList.first;

  MyDropDownItemModel selectedSmoke = smokeList.first;

  MyDropDownItemModel selectedDrink = drinkList.first;

  List<DropdownItem> selectedHobbies = [hobbiesList.last];

  List<DropdownItem> selectedAssets = [];

  MyDropDownItemModel selectedInterestedOnPets = interestOnPetsList.last;

  final aboutMeController = TextEditingController();

  final subcasteController = TextEditingController();

  String selectedReligionId = '';
  // String selectedCasteId = '';
  List<String> selectedCasteIds = [];
  String selectedDenominationSubsectId = '';

  String selectedReligionName = '';
  String selectedCasteName = '';
  String selectedDenominationSubsectCasteName = '';

  int stateidgetKey = Random().nextInt(100);
  int cityWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final bool isSmallScreen = screenSize.width < 600;
    final double formPadding = isSmallScreen ? 12.0 : 24.0;

    var focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(isSmallScreen ? 16.0 : 20.0),
      borderSide: const BorderSide(
        color: Color.fromARGB(255, 144, 12, 61),
      ),
    );

    var enabeldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(isSmallScreen ? 16.0 : 20.0),
      borderSide: const BorderSide(
        color: Colors.grey,
      ),
    );

    eligibleMinAge = (selectedGender == gendersList.first) ? 21 : 18;

    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());

    selectedMinAge = agesList.first;

    aboutMeController.text = generatePartnerString(
      gender: widget.userGender.value == "Female" ? "Male" : "Female",
      minAge: selectedMinAge,
      maxAge: selectedMaxAge,
      minMaxHeight: selectedMinHeight?.height ?? '',
      complexion: selectedComplexion.label,
      caste: selectedCasteName,
      religion: selectedReligionName,
      designation: selectedDesignation?.occupation ?? '',
      livingCity: selectedCountryIds.isNotEmpty ? selectedCountryIds.first : '',
      hobbies: concatenateLabels(selectedHobbies),
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriRegistrationAppBar(currentStep: 6),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth;
              final contentWidth = maxWidth > 600 ? 600.0 : maxWidth;
              print(" widget.userGender ${widget.userGender}");
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Center(
                  child: Form(
                    key: registrationForm,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: kDefaultPadding),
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
                          // Photo & Documents Upload Section

                          formSectionTitle(
                              AppLocalizations.of(context).partnerpreferences,
                              context),

                          // Age section
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              '${AppLocalizations.of(context).age}*',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),

                          // Min & Max Age

                          Row(
                            children: [
                              Expanded(
                                child: StringsDropDownWidget(
                                  selectedValue: selectedMinAge,
                                  titleLabel: AppLocalizations.of(context).min,
                                  valuesList: agesList,
                                  errorMessage:
                                      AppLocalizations.of(context).pleaseselect,
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedMinAge = newValue!;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: kDefaultPadding / 2),
                              Expanded(
                                child: StringsDropDownWidget(
                                  selectedValue: selectedMaxAge,
                                  titleLabel: AppLocalizations.of(context).max,
                                  valuesList: agesList,
                                  errorMessage:
                                      AppLocalizations.of(context).pleaseselect,
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedMaxAge = newValue!;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: kDefaultPadding / 2),
                          // Height Dropdowns
                          HeightDropDown(
                            placeholdertext:
                                '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height}*',
                            onChanged: (HeightModel newValue) {
                              setState(() {
                                selectedMinHeight = newValue;
                              });
                            },
                            selectedOption: selectedMinHeight,
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          HeightDropDown(
                            placeholdertext:
                                '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height}*',
                            onChanged: (HeightModel newValue) {
                              setState(() {
                                selectedMaxHeight = newValue;
                              });
                            },
                            selectedOption: selectedMaxHeight,
                          ),

                          // Marital Status
                          PPMultiSelectionDropdown(
                            multiselectedValues: maritalStatusValueMultiple,
                            titleLabel:
                                '${AppLocalizations.of(context).maritalstatus}*',
                            valuesList: assetsListt,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (List<DropdownItem> optionsSelected) {
                              debugPrint(
                                'Options selected are $optionsSelected ${optionsSelected.length}',
                              );
                              maritalStatusValueMultiple = optionsSelected;
                            },
                          ),

                          // Complexion
                          DropDownOption(
                            selectedValue: selectedComplexion,
                            titleLabel:
                                '${AppLocalizations.of(context).complexion} *',
                            valuesList: complexionsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedComplexion = newValue;
                              });
                            },
                          ),

                          // Education
                          EducationsMultiSelectionDropDown(
                            onChanged: (List<String> selectedIds) {
                              setState(() {
                                selectEducation = selectedIds;
                              });
                            },
                            selectedEducationIds: selectEducation,
                            placeholdertext:
                                AppLocalizations.of(context).education,
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Employment
                          WorkingEmployeeDropDown(
                            canweshowany: true,
                            employementStatus:
                                employementStatusList.first.value,
                            hintText:
                                '${AppLocalizations.of(context).employmentdetails}*',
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
                          // Currency
                          DropDownOption(
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel currencyId) {
                              setState(() {
                                selectedCurrency = currencyId;
                                incomewidgetKey += 1;
                                selectedAnnualIncome = null;
                              });
                            },
                            valuesList: currencyList,
                            selectedValue: selectedCurrency,
                            titleLabel: AppLocalizations.of(context).currency,
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Income
                          IncomeTypesDropDown(
                            canweshowany: true,
                            incomeType: selectedCurrency.value,
                            key: Key(incomewidgetKey.toString()),
                            hintText:
                                '${AppLocalizations.of(context).annualincome} *',
                            onChanged: (IncomeTypeModel newValue) {
                              setState(() {
                                selectedAnnualIncome = newValue;
                              });
                            },
                            selectedOption: selectedAnnualIncome,
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Citizenship
                          CountryDropDown(
                            canweshowany: true,
                            selectedCountry: selectedCitizenship,
                            hintText:
                                '${AppLocalizations.of(context).citizenship}*',
                            onChanged: (CountryModel newValue) {
                              setState(() {
                                selectedCitizenship = newValue;
                              });
                            },
                          ),

                          // Country Living In
                          CountryMultiSelectionDropDown(
                            canweshowany: true,
                            placeholderText:
                                '${AppLocalizations.of(context).countrylivingin} *',
                            selectedCountryIds: selectedCountryIds,
                            onChanged: (List<String> newValues) {
                              setState(() {
                                // If the country selection has changed, clear the state and city selections
                                if (selectedCountryIds != newValues) {
                                  selectedStateIds =
                                      []; // Reset state selection
                                  selectedCityIds = []; // Reset city selection
                                }
                                selectedCountryIds = newValues;
                                stateidgetKey += 1;
                              });
                            },
                          ),

                          // State Selection
                          ((selectedCountryIds.isNotEmpty &&
                                          !selectedCountryIds
                                              .any((id) => id != '1')) ||
                                      selectedCountryIds.contains('999')) &&
                                  selectedCountryIds.contains('1')
                              ? StateMultiSelectionDropDown(
                                  canweshowany: true,
                                  placeholderText:
                                      '${AppLocalizations.of(context).state} *',
                                  selectedStateIds: selectedStateIds,
                                  onChanged:
                                      (List<String> newSelectedStateIds) {
                                    setState(() {
                                      // If the state selection has changed, clear the city selection
                                      if (selectedStateIds !=
                                          newSelectedStateIds) {
                                        selectedCityIds =
                                            []; // Reset city selection
                                      }
                                      selectedStateIds = newSelectedStateIds;
                                      cityWidgetKey += 1;
                                    });
                                  },
                                  countryId: selectedCountryIds.isNotEmpty
                                      ? selectedCountryIds.first
                                      : '1',
                                )
                              : const SizedBox(),

                          // City Selection
                          ((selectedStateIds.isNotEmpty &&
                                      selectedStateIds.every(
                                          (id) => id == '3193' || id == '2')) &&
                                  !selectedCountryIds.any((id) => id != '1'))
                              ? CityMultiSelectionDropDown(
                                  canweshowany: true,
                                  placeholderText:
                                      AppLocalizations.of(context).city,
                                  selectedCityIds: selectedCityIds,
                                  onChanged: (List<String> newValues) {
                                    setState(() {
                                      selectedCityIds = newValues;
                                    });
                                  },
                                  stateIds: selectedStateIds,
                                )
                              : const SizedBox(),

                          // Religion Selection
                          ReligionMultiSelectionWidget(onSelection: (religionId,
                              casteId,
                              subCasteId,
                              religionName,
                              casteName,
                              subCastename,
                              seleCasteIdss) {
                            selectedCasteIds = seleCasteIdss ?? [];
                            selectedReligionId = religionId;
                            selectedDenominationSubsectId = subCasteId;
                            debugPrint(
                              'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteIds selectedSubCasteId $selectedDenominationSubsectId',
                            );
                            selectedCasteName = casteName;
                            selectedReligionName = religionName;
                            selectedDenominationSubsectCasteName = subCastename;
                            if (mounted) {
                              setState(() {});
                            }
                          }),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Family Type
                          DropDownOption(
                            selectedValue: selectedFamilyType,
                            titleLabel:
                                '${AppLocalizations.of(context).familytype}*',
                            valuesList: familyTypeList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedFamilyType = newValue;
                              });
                            },
                          ),

                          const SizedBox(height: kDefaultPadding / 2),

                          // Willing to marry from other caste/religion
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                AppLocalizations.of(context)
                                    .willingtomarryothercasteandreligion,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                              Checkbox(
                                value:
                                    areYouWillingtoMarryFromOtherCasteOrReligion,
                                activeColor: Colors.green,
                                onChanged: (newValue) {
                                  areYouWillingtoMarryFromOtherCasteOrReligion =
                                      newValue ?? false;
                                  setState(() {
                                    debugPrint(
                                      'areYouWillingtoMarryFromOtherCasteOrReligion newValue is ==> $areYouWillingtoMarryFromOtherCasteOrReligion',
                                    );
                                  });
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: kDefaultPadding / 2),
                          formSubSectionTitle(
                              AppLocalizations.of(context).lifestyleinterests,
                              context),
                          const SizedBox(height: kDefaultPadding / 2),

                          // Food Habits
                          DropDownOption(
                            selectedValue: selectedFoodHabit,
                            titleLabel:
                                '${AppLocalizations.of(context).foodhabits} *',
                            valuesList: foodHabitsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedFoodHabit = newValue;
                              });
                            },
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Smoking
                          DropDownOption(
                            selectedValue: selectedSmoke,
                            titleLabel: AppLocalizations.of(context).smoke,
                            valuesList: smokeList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedSmoke = newValue;
                              });
                            },
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // Drinking
                          DropDownOption(
                            selectedValue: selectedDrink,
                            titleLabel: AppLocalizations.of(context).drink,
                            valuesList: drinkList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedDrink = newValue;
                              });
                            },
                          ),

                          // Hobbies
                          PPMultiSelectionDropdown(
                            multiselectedValues: selectedHobbies,
                            titleLabel:
                                '${AppLocalizations.of(context).hobbiesorinterests}*',
                            valuesList: hobbiesList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (List<DropdownItem> optionsSelected) {
                              debugPrint(
                                'Options selected are $optionsSelected ${optionsSelected.length}',
                              );
                              selectedHobbies = optionsSelected;
                            },
                          ),

                          // Assets
                          PPMultiSelectionDropdown(
                            multiselectedValues: selectedAssets,
                            titleLabel:
                                '${AppLocalizations.of(context).assets}*',
                            valuesList: selfAssetsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (List<DropdownItem> optionsSelected) {
                              debugPrint(
                                'Options selected are $optionsSelected ${optionsSelected.length}',
                              );
                              selectedAssets = optionsSelected;
                            },
                          ),

                          // Pets
                          DropDownOption(
                            selectedValue: selectedInterestedOnPets,
                            titleLabel:
                                AppLocalizations.of(context).interestonpets,
                            valuesList: interestOnPetsList,
                            errorMessage:
                                AppLocalizations.of(context).pleaseselect,
                            onChanged: (MyDropDownItemModel newValue) {
                              setState(() {
                                selectedInterestedOnPets = newValue;
                              });
                            },
                          ),
                          const SizedBox(
                            height: kDefaultPadding / 2,
                          ),
                          // About Partner
                          PPFormTextfield(
                            type: PPFormTextFieldType.custom,
                            hintText: AppLocalizations.of(context)
                                .aboutpreferredpartner,
                            maxLength: 1024,
                            maxLines: 8,
                            controller: aboutMeController,
                            enableBorder: enabeldBorder,
                            focusedBorder: focusedBorder,
                            isOptionalField: true,
                          ),

                          const SizedBox(height: kDefaultPadding),

                          // Navigation buttons

                          Row(
                            children: [
                              Expanded(
                                child: PreviousButton(
                                  width: contentWidth * 0.475,
                                  titleText:
                                      AppLocalizations.of(context).previous,
                                  onClick: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ),
                              Expanded(
                                child: NextButton(
                                  width: contentWidth * 0.475,
                                  titleText: AppLocalizations.of(context).next,
                                  onClick: () {
                                    if (registrationForm.currentState
                                            ?.validate() ??
                                        false) {
                                      // Validate required selections
                                      List<String> missingFields = [];

                                      // Check required fields
                                      if (selectedMinHeight == null ||
                                          selectedMaxHeight == null) {
                                        missingFields.add(
                                            AppLocalizations.of(context)
                                                .height);
                                      }

                                      if (selectedCountryIds.isEmpty) {
                                        missingFields.add(
                                            AppLocalizations.of(context)
                                                .countrylivingin);
                                      }

                                      if (maritalStatusValueMultiple.isEmpty) {
                                        missingFields.add(
                                            AppLocalizations.of(context)
                                                .maritalstatus);
                                      }

                                      if (selectedReligionId.isEmpty) {
                                        missingFields.add(
                                            AppLocalizations.of(context)
                                                .religion);
                                      }

                                      if (selectedHobbies.isEmpty) {
                                        missingFields.add(
                                            AppLocalizations.of(context)
                                                .hobbiesorinterests);
                                      }

                                      // If any required fields are missing, show an error
                                      if (missingFields.isNotEmpty) {
                                        EasyLoading.showError(
                                            "${AppLocalizations.of(context).pleaseselect} ${missingFields.join(', ')}");
                                        return;
                                      }

                                      // Proceed with form submission
                                      String casteIdsString =
                                          selectedCasteIds.join(',');
                                      String educationId =
                                          selectEducation.join(',');
                                      String cityIds =
                                          selectedCityIds.join(',');
                                      String stateId =
                                          selectedStateIds.join(',');
                                      updateStepInformation0(
                                        regId: widget.registrationId,
                                        profile: widget.profileId,
                                        pminage: selectedMinAge,
                                        pmaxage: selectedMaxAge,
                                        pminheight:
                                            selectedMinHeight?.heightid ?? '',
                                        pmaxheight:
                                            selectedMaxHeight?.heightid ?? '',
                                        pminweight: '',
                                        pmaxweight: '',
                                        pcomplexion: selectedComplexion.value,
                                        pabout: aboutMeController.text,
                                        preligion: selectedReligionId,
                                        pcaste: casteIdsString,
                                        pdenominationsubsect:
                                            selectedDenominationSubsectId,
                                        psubcaste: subcasteController.text,
                                        pmarital: maritalStatusValueMultiple
                                            .map((e) => e.value)
                                            .join(','),
                                        peducation: educationId,
                                        poccupation:
                                            selectedDesignation?.occupationId ??
                                                '',
                                        pregNo: selectedCurrency.value,
                                        pincome:
                                            selectedAnnualIncome?.incomeId ??
                                                '',
                                        plocation: selectedCountryIds.isNotEmpty
                                            ? selectedCountryIds.first
                                            : '1',
                                        pcitizen:
                                            selectedCitizenship?.countryId ??
                                                '',
                                        pstate: stateId,
                                        pcity: cityIds,
                                        pdiet: selectedFoodHabit.value,
                                        psmoke: selectedSmoke.value,
                                        pdrink: selectedDrink.value,
                                        phyMarryStatus:
                                            selectedMaritalStatus.value,
                                        regPartnerHobbies: selectedHobbies
                                            .map((e) => e.value)
                                            .join(','),
                                        regPartnerAssets: selectedAssets
                                            .map((e) => e.value)
                                            .join(','),
                                        regPartnerPets:
                                            selectedInterestedOnPets.value,
                                        partnerFamilyType:
                                            selectedFamilyType.value,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: kDefaultPadding),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
