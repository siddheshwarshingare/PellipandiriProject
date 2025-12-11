// ignore_for_file: use_build_context_synchronously

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/searchprofilesresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfieldsnew.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/afterlogin/profile/castemultiselction.dart';
import 'package:pellipandiri/views/afterlogin/profile/citymultiselection.dart';
import 'package:pellipandiri/views/afterlogin/profile/countrymultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/denominationmultiselection.dart';
import 'package:pellipandiri/views/afterlogin/profile/educationmultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/statemultiselctiondropdwon.dart';
import 'package:pellipandiri/views/afterlogin/searchprofiles/alsearchresultsscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

void gotoALSearchResultsScreen(
    BuildContext context, List<SearchProfileModel> profileList) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (BuildContext context) => ALSearchResultsScreen(
        profileList: profileList,
      ),
    ),
  );
}

class SearchByProfileIdWidget extends StatefulWidget {
  const SearchByProfileIdWidget({super.key});

  @override
  State<SearchByProfileIdWidget> createState() =>
      _SearchByProfileIdWidgetState();
}

class _SearchByProfileIdWidgetState extends State<SearchByProfileIdWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String profileId,
  ) async {
    var params = {
      "pid": profileId,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.searchByProfile,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  TextEditingController searchTextController = TextEditingController();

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

    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          PPFormTextfield(
            type: PPFormTextFieldType.custom,
            controller: searchTextController,
            hintText: AppLocalizations.of(context).profileid,
            enableBorder: enabeldBorder,
            focusedBorder: focusedBorder,
            errorMessage: AppLocalizations.of(context).pleaseprovidevaliddata,
          ),
          const SizedBox(
            height: kDefaultPadding,
          ),
          PPleadingIconTextButton(
            titleText: AppLocalizations.of(context).search,
            onClick: () {
              debugPrint('Search tapped');
              if (searchTextController.text.isNotEmpty) {
                searchProfile(searchTextController.text);
              }
            },
            titleColor: appThemeYellowBgColor,
            borderColor: appThemeMerunColor,
            bgColor: appThemeMerunColor,
            buttonIcon: Icon(
              Icons.account_circle,
              color: appThemeYellowBgColor,
              size: 24.0,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchByRaasiAndStarWidget extends StatefulWidget {
  const SearchByRaasiAndStarWidget({super.key});

  @override
  State<SearchByRaasiAndStarWidget> createState() =>
      _SearchByRaasiAndStarWidgetState();
}

class _SearchByRaasiAndStarWidgetState
    extends State<SearchByRaasiAndStarWidget> {
  List<SearchProfileModel> profilesList = [];
  List<DropdownItem> maritalStatusValueMultiple = [];
  String selectedReligionId = '';
  // String selectedCasteId = '';
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String star,
    String raasi,
    String community,
    String caste,
    String starmarital,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "star": star,
        "raasi": raasi,
        "community": community,
        "caste": caste,
        "starmarital": starmarital,
        "denomination2": (community == '2') ? denomination : '',
        "denomination": (community == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.starrasisearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  String? currentLanguage; // Track the current language

  String selectedCasteId = '';

  String selectedReligionName = '';
  String selectedCasteName = '';
  String selectedDenominationSubsectCasteName = '';

  final subcasteController = TextEditingController();

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  StarModel? selectedStar;
  RasiModel? selectedRaasi;

  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  @override
  void initState() {
    super.initState();
    _updateGendersList('en'); // Initialize with default language
    selectedGender = gendersList.first; // Default to the first item
    currentLanguage = 'en';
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

  @override
  Widget build(BuildContext context) {
// Detect the current language from AppLocalizations
    String newLang = AppLocalizations.of(context).localeName;

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      _updateGendersList(newLang);
      currentLanguage = newLang;
    }

    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).lookingfor,
              //     selectedValue: selectedGender,
              //     valuesList: gendersList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedGender = newValue;
              //       if (mounted) {
              //         setState(() {});
              //       }
              //     }),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.47,
                      child: StringsDropDownWidget(
                        selectedValue: selectedMinAge,
                        titleLabel: AppLocalizations.of(context).minage,
                        valuesList: agesList,
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedMinAge = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: kDefaultPadding / 2,
                  ),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.47,
                      child: StringsDropDownWidget(
                        selectedValue: selectedMaxAge,
                        titleLabel: AppLocalizations.of(context).maxage,
                        valuesList: agesList,
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedMaxAge = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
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
                height: kDefaultPadding / 2,
              ),
              RasisDropDown(
                onChanged: (RasiModel newValue) {
                  setState(() {
                    selectedRaasi = newValue;
                  });
                },
                selectedOption: selectedRaasi,
                hintText: AppLocalizations.of(context).raasizodiachint,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),

              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ReligionSelectionWidget(onSelection: (
              //   religionId,
              //   casteId,
              //   subCasteId,
              //   religionName,
              //   casteName,
              //   subCastename,
              // ) {
              //   selectedCasteId = casteId;
              //   selectedReligionId = religionId;
              //   selectedDenominationSubsectId = subCasteId;
              //   debugPrint(
              //     'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedDenominationSubsectId',
              //   );
              //   if (mounted) {
              //     setState(() {});
              //   }
              // }),
              // String selectedDenominationSubsectId = '';
              // final subcasteController = TextEditingController();
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              // DropDownOption(
              //   titleLabel: AppLocalizations.of(context).maritalstatus,
              //   selectedValue: selectedMaritalStatus,
              //   valuesList: maritalStatusList,
              //   errorMessage: AppLocalizations.of(context).pleaseselect,
              //   onChanged: (MyDropDownItemModel newValue) {
              //     setState(() {
              //       selectedMaritalStatus = newValue;
              //     });
              //   },
              // ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    debugPrint('Search tapped');
                    // if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      // selectedGender.value,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      selectedStar?.starId ?? "",
                      selectedRaasi?.raasiId ?? "",
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    // }
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchByProfessionWidget extends StatefulWidget {
  const SearchByProfessionWidget({super.key});

  @override
  State<SearchByProfessionWidget> createState() =>
      _SearchByProfessionWidgetState();
}

class _SearchByProfessionWidgetState extends State<SearchByProfessionWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String qualification,
    String occupation,
    String community,
    String caste,
    String starmarital,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "qualification": qualification,
        "occupation": occupation,
        "community": community,
        "caste": caste,
        "profmarital": starmarital,
        "denomination2": (community == '2') ? denomination : '',
        "denomination": (community == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 1000,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.professionsearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();
  List<DropdownItem> maritalStatusValueMultiple = [];

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  MyDropDownItemModel selectedGender = gendersList.first;

  String selectedReligionId = '';
  List<String> selectEducation = [];

  // String selectedCasteId = '';
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  OccupationModel? selectedOccupation;

  List<String> selectedDesignationIds = [];

  String selectedEducationId = '';
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: kDefaultPadding / 2,
              ),
              // EducationsDropDown(
              //   onChanged: (String newValue) {
              //     setState(() {
              //       selectedEducationId = newValue;
              //     });
              //   },
              //   selectedOptionId: selectedEducationId,
              //   placeholdertext: AppLocalizations.of(context).education,
              // ),
              EducationsMultiSelectionDropDown(
                onChanged: (List<String> selectedIds) {
                  setState(() {
                    selectEducation = selectedIds;
                  });
                  debugPrint('SELECT EDUCATION------>>>>$selectEducation');
                },
                selectedEducationIds: selectEducation,
                placeholdertext: AppLocalizations.of(context).education,
              ),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),
              // OccupationsDropDown(
              //   canweshowany: true,
              //   onChanged: (OccupationModel newValue) {
              //     setState(() {
              //       selectedOccupation = newValue;
              //     });
              //   },
              //   selectedOption: selectedOccupation,
              //   hintText: AppLocalizations.of(context).occupation,
              // ),

              OccupationsMultiSelectDropDown(
                canweshowany: true,
                selectedOptionIds: selectedDesignationIds, // List<String>
                hintText: AppLocalizations.of(context).occupation,
                onChanged: (List<String> newValues) {
                  setState(() {
                    selectedDesignationIds = newValues;
                  });
                },
              ),

              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ((selectedReligionId == '2') || (selectedReligionId == '3'))
              //     ? DenominationsDropDownNew(
              //         key: Key(subCasteWidgetKey.toString()),
              //         onChanged: (newValue) {
              //           setState(() {
              //             selectedDenominationSubsectId = newValue;
              //           });
              //         },
              //         religionId: selectedReligionId,
              //         selectedSubCasteId: selectedDenominationSubsectId,
              //       )
              //     : const SizedBox(),
              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).maritalstatus,
              //     selectedValue: selectedMaritalStatus,
              //     valuesList: maritalStatusList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       setState(() {
              //         selectedMaritalStatus = newValue;
              //       });
              //     }),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    String educationId = selectEducation.join(',');
                    String designation = selectedDesignationIds.join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    debugPrint('Search tapped');
                    // 01/10/24 chaged as per website // if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      //selectedGender.value,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      educationId,
                      designation,
                      // selectedOccupation?.occupationId ?? "",
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    // }
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchByStateCityWidget extends StatefulWidget {
  const SearchByStateCityWidget({super.key});

  @override
  State<SearchByStateCityWidget> createState() =>
      _SearchByStateCityWidgetState();
}

class _SearchByStateCityWidgetState extends State<SearchByStateCityWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String country,
    String state,
    String city,
    String community,
    String caste,
    String starmarital,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "country": country,
        "state": state,
        "city": city,
        "religion": community,
        "caste": caste,
        "citymarital": starmarital,
        "denomination2": (community == '2') ? denomination : '',
        "denomination": (community == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.citysearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  MyDropDownItemModel selectedGender = gendersList.first;

  String selectedReligionId = '';
  List<String> selectedCasteIds = [];
  List<DropdownItem> maritalStatusValueMultiple = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;
  List<String> selectedCountryIds = [];
  List<String> selectedStateIds = [];

  // String selectedStateId = '';
  // String selectedCityId = '';
  List<String> selectedCityIds = [];
  StateModel? selectedState;
  CountryModel? selectedCountry;
  CityModel? selectedCity;
  int stateWidgetKey = Random().nextInt(1000) + 200;
  int citiesWidgetKey = Random().nextInt(1000) + 300;

  int stateidgetKey = Random().nextInt(100);
  int cityWidgetKey = Random().nextInt(1000) + 100;
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).lookingfor,
              //     selectedValue: selectedGender,
              //     valuesList: gendersList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedGender = newValue;
              //       if (mounted) {
              //         setState(() {});
              //       }
              //     }),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              // CountryDropDown(
              //   canweshowany: true,
              //   selectedCountry: selectedCountry,
              //   onChanged: (CountryModel newValue) {
              //     setState(() {
              //       selectedCountry = newValue;
              //       selectedState = null;
              //       stateidgetKey += 1;
              //     });
              //   },
              //   hintText: AppLocalizations.of(context).country,
              // ),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),
              // (((selectedCountry != null) ||
              //             (selectedCountry?.countryId != '999')) &&
              //         (selectedCountry?.countryId == '1'))
              //     ? StateDropDown(
              //         canweshowany: true,
              //         key: Key(stateidgetKey.toString()),
              //         selectedState: selectedState,
              //         onChanged: (StateModel newValue) {
              //           setState(() {
              //             selectedState = newValue;
              //             selectedCity = null;
              //             cityWidgetKey += 1;
              //           });
              //         },
              //         countryId: selectedCountry!.countryId!,
              //         hintText: AppLocalizations.of(context).state,
              //       )
              //     : const SizedBox(),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),
              // ((selectedState != null) &&
              //         (((selectedState?.stateId == '3193') ||
              //             (selectedState?.stateId == '2'))) &&
              //         (selectedCountry?.countryId == '1'))
              //     ? CitiesDropDown(
              //         canweshowany: true,
              //         key: Key(cityWidgetKey.toString()),
              //         onChanged: (CityModel newValue) {
              //           setState(() {
              //             selectedCity = newValue;
              //           });
              //         },
              //         stateId: selectedState!.stateId!,
              //         hinttext: AppLocalizations.of(context).city,
              //       )
              //     : const SizedBox(),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),
              CountryMultiSelectionDropDown(
                canweshowany: true,
                placeholderText:
                    '${AppLocalizations.of(context).countrylivingin} *',
                selectedCountryIds:
                    selectedCountryIds, // List to hold selected country IDs
                onChanged: (List<String> newValues) {
                  setState(() {
                    selectedCountryIds =
                        newValues; // Update the list of selected country IDs
                    stateWidgetKey += 1; // Trigger widget rebuild if necessary
                  });
                  debugPrint('selected CountryIds  $selectedCountryIds');
                },
              ),

              // ? StateDropDownNew(
              //     canweshowany: true,
              //     hintText: '${AppLocalizations.of(context).state} *',
              //     key: Key(stateWidgetKey.toString()),
              //     selectedStateId: selectedStateId,
              //     onChanged: (String newValue) {
              //       setState(() {
              //         selectedStateId = newValue;
              //         citiesWidgetKey += 1;
              //       });
              //     },
              //     countryId: selectedCountryIds.first,
              //   )
              ((selectedCountryIds.isNotEmpty &&
                              !selectedCountryIds.any((id) => id != '1')) ||
                          selectedCountryIds.contains('999')) &&
                      selectedCountryIds.contains('1')
                  ? StateMultiSelectionDropDown(
                      canweshowany: true,
                      placeholderText:
                          '${AppLocalizations.of(context).state} *',
                      key: Key(stateWidgetKey.toString()),
                      selectedStateIds:
                          selectedStateIds, // List of selected state IDs
                      onChanged: (List<String> newSelectedStateIds) {
                        setState(() {
                          selectedStateIds = newSelectedStateIds;
                          citiesWidgetKey += 1; // Trigger the update for cities
                        });
                        debugPrint('selected StateIds  $selectedStateIds');
                      },
                      countryId: selectedCountryIds
                          .first, // Pass the selected country ID here
                    )
                  : const SizedBox(),
              //as per praveen's request
              ((selectedStateIds.isNotEmpty &&
                          selectedStateIds
                              .every((id) => id == '3193' || id == '2')) &&
                      !selectedCountryIds.any((id) => id != '1'))
                  // selectedCountryIds == '1')
                  ? CityMultiSelectionDropDown(
                      canweshowany: true,
                      placeholderText: AppLocalizations.of(context).city,
                      key: Key(citiesWidgetKey.toString()),
                      selectedCityIds:
                          selectedCityIds, // This should be a list of selected city IDs
                      onChanged: (List<String> newValues) {
                        setState(() {
                          selectedCityIds =
                              newValues; // Update the selected city IDs
                        });
                        debugPrint('selected CityIds  $selectedCityIds');
                      },
                      stateIds:
                          selectedStateIds, // Pass the first selected state ID
                    )

                  // CitiesDropDownNew(
                  //     canweshowany: true,
                  //     placeholdertext: AppLocalizations.of(context).city,
                  //     key: Key(citiesWidgetKey.toString()),
                  //     selectedCityId: selectedCityId,
                  //     onChanged: (String newValue) {
                  //       setState(() {
                  //         selectedCityId = newValue;
                  //       });
                  //     },
                  //     stateId: selectedStateIds.first)
                  : const SizedBox.shrink(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),

              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ReligionSelectionWidget(onSelection: (
              //   religionId,
              //   casteId,
              //   subCasteId,
              //   religionName,
              //   casteName,
              //   subCastename,
              // ) {
              //   selectedCasteId = casteId;
              //   selectedReligionId = religionId;
              //   selectedSubCasteId = subCasteId;
              //   debugPrint(
              //     'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
              //   );
              //   if (mounted) {
              //     setState(() {});
              //   }
              // }),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),
              SizedBox(
                height: kDefaultPadding,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String stateId = selectedStateIds.join(',');
                    String cityIds = selectedCityIds.join(',');
                    String livingId = selectedCountryIds.join(',');
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    debugPrint('Search tapped');
                    // if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      //selectedGender.value,
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      livingId,
                      stateId,
                      cityIds,
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    // }
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Annual Income

class SearchByAnnualIncomeWidget extends StatefulWidget {
  const SearchByAnnualIncomeWidget({super.key});

  @override
  State<SearchByAnnualIncomeWidget> createState() =>
      _SearchByAnnualIncomeWidgetState();
}

class _SearchByAnnualIncomeWidgetState
    extends State<SearchByAnnualIncomeWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String incomeType,
    String income,
    String community,
    String caste,
    String starmarital,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "income_type": incomeType,
        "income": income == "999" ? "" : income,
        "community": community,
        "caste": caste,
        "annualmarital": starmarital,
        "denomination2": (community == '2') ? denomination : '',
        "denomination": (community == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.incomesearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  MyDropDownItemModel selectedGender = gendersList.first;
  List<DropdownItem> maritalStatusValueMultiple = [];

  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  IncomeTypeModel? selectedIncome;
  MyDropDownItemModel selectedCurrency = currencyList.first;
  int incomewidgetKey = Random().nextInt(100);

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;

    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).lookingfor,
              //     selectedValue: selectedGender,
              //     valuesList: gendersList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedGender = newValue;
              //       if (mounted) {
              //         setState(() {});
              //       }
              //     }),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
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
              //       selectedIncome = null;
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
                    incomewidgetKey = 1;
                    selectedIncome = null;
                  });
                  debugPrint(
                      "Currency id========+++++++++++++++++${currencyId.value}");
                },
                valuesList: currencyList,
                selectedValue: selectedCurrency,
                titleLabel: AppLocalizations.of(context).currency,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              IncomeTypesDropDown(
                canweshowany: true,
                incomeType: selectedCurrency.value,
                key: Key(incomewidgetKey.toString()),
                onChanged: (IncomeTypeModel newValue) {
                  setState(() {
                    selectedIncome = newValue;
                  });
                },
                selectedOption: selectedIncome,
                hintText: AppLocalizations.of(context).income,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              // ReligionSelectionWidget(onSelection: (
              //   religionId,
              //   casteId,
              //   subCasteId,
              //   religionName,
              //   casteName,
              //   subCastename,
              // ) {
              //   selectedCasteId = casteId;
              //   selectedReligionId = religionId;
              //   selectedSubCasteId = subCasteId;
              //   debugPrint(
              //     'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
              //   );
              //   if (mounted) {
              //     setState(() {});
              //   }
              // }),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ((selectedReligionId == '2') || (selectedReligionId == '3'))
              //     ? DenominationsDropDownNew(
              //         key: Key(subCasteWidgetKey.toString()),
              //         onChanged: (newValue) {
              //           setState(() {
              //             selectedDenominationSubsectId = newValue;
              //           });
              //         },
              //         religionId: selectedReligionId,
              //         selectedSubCasteId: selectedDenominationSubsectId,
              //       )
              //     : const SizedBox(),
              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    debugPrint('Search tapped');
                    // if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? 'F'
                          : 'M',
                      //selectedGender.value,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      selectedCurrency.value,
                      selectedIncome?.incomeId ?? "",
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    //}
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Education
class SearchByEducationWidget extends StatefulWidget {
  const SearchByEducationWidget({super.key});

  @override
  State<SearchByEducationWidget> createState() =>
      _SearchByEducationWidgetState();
}

class _SearchByEducationWidgetState extends State<SearchByEducationWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String education,
    String religion,
    String caste,
    String maritalstatus,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "education": education,
        "religion": religion,
        "caste": caste,
        "edumarital": maritalstatus,
        "denomination2": (religion == '2') ? denomination : '',
        "denomination": (religion == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.edusearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;
  List<String> selectEducation = [];
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];
  List<DropdownItem> maritalStatusValueMultiple = [];

  MyDropDownItemModel selectedGender = gendersList.first;
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;
  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  String selectedEducationId = '';

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).lookingfor,
              //     selectedValue: selectedGender,
              //     valuesList: gendersList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedGender = newValue;
              //       if (mounted) {
              //         setState(() {});
              //       }
              //     }),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              // EducationsDropDown(
              //   onChanged: (String newValue) {
              //     setState(() {
              //       selectedEducationId = newValue;
              //     });
              //   },
              //   selectedOptionId: selectedEducationId,
              //   placeholdertext: AppLocalizations.of(context).education,
              // ),
              EducationsMultiSelectionDropDown(
                onChanged: (List<String> selectedIds) {
                  setState(() {
                    selectEducation = selectedIds;
                  });
                  debugPrint('SELECT EDUCATION------>>>>$selectEducation');
                },
                selectedEducationIds: selectEducation,
                placeholdertext: AppLocalizations.of(context).education,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              // ReligionSelectionWidget(onSelection: (
              //   religionId,
              //   casteId,
              //   subCasteId,
              //   religionName,
              //   casteName,
              //   subCastename,
              // ) {
              //   selectedCasteId = casteId;
              //   selectedReligionId = religionId;
              //   selectedSubCasteId = subCasteId;
              //   debugPrint(
              //     'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
              //   );
              //   if (mounted) {
              //     setState(() {});
              //   }
              // }),
              // const SizedBox(
              //   height: kDefaultPadding / 2,
              // ),

              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).maritalstatus,
              //     selectedValue: selectedMaritalStatus,
              //     valuesList: maritalStatusList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedMaritalStatus = newValue;
              //     }),
              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ((selectedReligionId == '2') || (selectedReligionId == '3'))
              //     ? DenominationsDropDownNew(
              //         key: Key(subCasteWidgetKey.toString()),
              //         onChanged: (newValue) {
              //           setState(() {
              //             selectedDenominationSubsectId = newValue;
              //           });
              //         },
              //         religionId: selectedReligionId,
              //         selectedSubCasteId: selectedDenominationSubsectId,
              //       )
              //     : const SizedBox(),
              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    String educationId = selectEducation.join(',');
                    debugPrint('Search tapped');
                    //if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      //loggedInGender,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      educationId,
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    // }
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Community
class SearchByCommunityWidget extends StatefulWidget {
  const SearchByCommunityWidget({super.key});

  @override
  State<SearchByCommunityWidget> createState() =>
      _SearchByCommunityWidgetState();
}

class _SearchByCommunityWidgetState extends State<SearchByCommunityWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String minAge,
    String maxAge,
    String religion,
    String caste,
    String maritalstatus,
    String denomination,
  ) async {
    // {"type":"hi","Authkey":"","params":{"vals":{"gender":"M","minage":"22","maxage":"48","denomination2":"","denomination":"","community":"1","caste":"11","commarital":"1"},"flag":1,"start":0,"limit":1000,"lang":"tel"  }}
    var params = {
      "vals": {
        "gender": gender,
        "minage": minAge,
        "maxage": maxAge,
        "community": religion,
        "caste": caste,
        "commarital": maritalstatus,
        "denomination2": (religion == '2') ? denomination : '',
        "denomination": (religion == '3') ? denomination : '',
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.castesearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();
  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  MyDropDownItemModel selectedGender = gendersList.first;
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];
  List<DropdownItem> maritalStatusValueMultiple = [];
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';

  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;

  EducationModel? selectedEducation;

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DropDownOption(
              //     titleLabel: AppLocalizations.of(context).lookingfor,
              //     selectedValue: selectedGender,
              //     valuesList: gendersList,
              //     errorMessage: AppLocalizations.of(context).pleaseselect,
              //     onChanged: (MyDropDownItemModel newValue) {
              //       selectedGender = newValue;
              //       if (mounted) {
              //         setState(() {});
              //       }
              //     }),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              SizedBox(
                height: kDefaultPadding / 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      //titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds =
                              newSelectedCasteIds; // Or handle as a single value if needed
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds:
                          selectedCasteIds, // Ensure this is a List<String>
                      canweshowany: true,
                    )
                  : const SizedBox(),
              // ((selectedReligionId == '2') || (selectedReligionId == '3'))
              //     ? DenominationsDropDownNew(
              //         key: Key(subCasteWidgetKey.toString()),
              //         onChanged: (newValue) {
              //           setState(() {
              //             selectedDenominationSubsectId = newValue;
              //           });
              //         },
              //         religionId: selectedReligionId,
              //         selectedSubCasteId: selectedDenominationSubsectId,
              //       )
              //     : const SizedBox(),
              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds:
                          selectedDenominationSubsectId, // Use the single variable
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId =
                              newValues; // Update the single variable
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  // setState(() {
                  //   selectedHobbiest = optionsSelected;
                  // });
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) =>
                            item.value.toString()) // if DropdownItem has `id`
                        .join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    debugPrint('Search tapped');
                    // if (quickSearchForm.currentState!.validate()) {
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      // selectedGender.value,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      maritalStatusString,
                      denominationString,
                    );
                    //SS }
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Advance Search
class SearchByAdvanceSearchWidget extends StatefulWidget {
  const SearchByAdvanceSearchWidget({super.key});

  @override
  State<SearchByAdvanceSearchWidget> createState() =>
      _SearchByAdvanceSearchWidgetState();
}

class _SearchByAdvanceSearchWidgetState
    extends State<SearchByAdvanceSearchWidget> {
  List<SearchProfileModel> profilesList = [];

  final ApiService apiService = ApiService();

  Future<void> searchProfile(
    String gender,
    String registerby,
    String minAge,
    String maxAge,
    String minHeight,
    String maxHeight,
    String bodyType,
    String complextion,
    String physicalstatus,
    String religion,
    String caste,
    String mothertongue,
    String familyValues,
    String maritalstatus,
    String manglik,
    String diet,
    String smoke,
    String drink,
    String occupation,
    String qualification,
    String residence,
    String state,
    String city,
    String residencystatus,
    String denomination,
  ) async {
    var params = {
      "vals": {
        "gender": gender,
        "registerby": "",
        "minage": minAge,
        "maxage": maxAge,
        "marital_status": maritalstatus.isEmpty ? [] : maritalstatus.split(','),
        "body_type": bodyType.isEmpty ? [] : bodyType.split(','),
        "minheight": minHeight,
        "maxheight": maxHeight,
        "complextion": [''],
        "physical_status": physicalstatus,
        "community": [religion],
        "caste1": [caste],
        "denomination2": (religion == '2') ? [denomination] : '',
        "denomination": (religion == '3') ? [denomination] : '',
        "mohtertongue": [mothertongue],
        "family_values": familyValues.isEmpty ? "" : familyValues.split(','),
        "manglik": manglik,
        "diet": diet,
        "smoke": smoke,
        "drink": drink.isEmpty ? [] : drink.split(','),
        "occupation": occupation,
        "qualification": qualification,
        "residence": [residence],
        "state1": [state],
        "city1": [city],
        "residencystatus": [residencystatus]
      },
      "flag": 1,
      "start": 0,
      "limit": 500,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.advsearch,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SearchProfilesResponseModel successResponse =
          SearchProfilesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        profilesList = successResponse.data ?? [];
        profilesList.isNotEmpty
            ? gotoALSearchResultsScreen(context, profilesList)
            : EasyLoading.showError(
                AppLocalizations.of(context).norecordsfound,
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

  final quickSearchForm = GlobalKey<FormState>();

  String selectedMinAge = '18';

  String selectedMaxAge = '35';
  int eligibleMinAge = 18;

  int offset = 0;
  int limitPerPage = 5;

  MyDropDownItemModel selectedGender = gendersList.first;

  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';
  List<String> selectedCasteIds = [];
  List<String> selectedDenominationSubsectId = [];
  List<DropdownItem> maritalStatusValueMultiple = [];
  List<DropdownItem> selectedFoodHabits = [];
  List<DropdownItem> foodHabitsItems = [];

  // <CHANGE> Added for multiple selection
  List<DropdownItem> selectedBodyTypes = [];
  List<DropdownItem> bodyTypeItems = [];
  List<DropdownItem> selectedDrinkOptions = [];
  List<DropdownItem> drinkItems = [];
  List<DropdownItem> selectedFamilyTypes = [];
  List<DropdownItem> familyTypeItems = [];

  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  late MyDropDownItemModel selectedMaritalStatus;
  List<MyDropDownItemModel> maritalStatusList = [];

  HeightModel? selectedMinHeight;

  HeightModel? selectedMaxHeight;

  OccupationModel? selectionOccupation;
  List<String> selectedCityIds = [];
  List<String> selectedDesignationIds = [];
  List<String> selectedStateIds = [];
  List<String> selectedCountryIds = [];

  MyDropDownItemModel selectedRegisteredBy = registerByList.first;

  //Complexion
  MyDropDownItemModel selectedComplexion = complexionsList.first;

  //Body Type
  late MyDropDownItemModel selectedBodyType;
  List<MyDropDownItemModel> bodyTypeList = [];

  //Physical Status*
  late MyDropDownItemModel selectedPhysicalStatus;
  List<MyDropDownItemModel> physicalStatusList = [];

  //Mother Tongue*
  LanguageModel? selectedMotherTongue;

  late MyDropDownItemModel selectedFamilyType;
  List<MyDropDownItemModel> familyTypeList = [];

  late MyDropDownItemModel selectedFoodHabit;
  List<MyDropDownItemModel> foodHabitsList = [];

  late MyDropDownItemModel selectedSmoke;
  List<MyDropDownItemModel> smokeList = [];

  late MyDropDownItemModel selectedDrink;
  List<MyDropDownItemModel> drinkList = [];

  CountryModel? selectedCountry;
  StateModel? selectedState;
  CityModel? selectedCity;

  late MyDropDownItemModel selectedResidentStatus;
  List<MyDropDownItemModel> residentStatusList = [];
  List<String> selectEducation = [];
  int citiesWidgetKey = Random().nextInt(1000) + 300;
  int stateWidgetKey = Random().nextInt(1000) + 200;

  late MyDropDownItemModel selectedDoshamType;
  List<MyDropDownItemModel> doshaValues = [];
  String? currentLanguage;

  @override
  void initState() {
    super.initState();
    debugPrint('Search By Advance Search Widget Screen');
    _updateDosamlang('en');
    selectedDoshamType = doshaValues.first;
    bodytypeList('en');
    selectedBodyType = bodyTypeList.first;
    updateFamilyList('en');
    selectedFamilyType = familyTypeList.first;
    updatephysicalbodylist('en');
    selectedPhysicalStatus = physicalStatusList.first;
    updateMaritalStatusList('en');
    selectedMaritalStatus = maritalStatusList.first;
    updatefoodhabitlist('en');
    selectedFoodHabit = foodHabitsList.first;
    updatesmokelist('en');
    selectedSmoke = smokeList.first;
    updatedrinklist('en');
    selectedDrink = drinkList.first;
    updatedresidentstatuslist('en');
    selectedResidentStatus = residentStatusList.first;
    currentLanguage = 'en';
  }

  void _updateDosamlang(String lang) {
    doshaValues = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        '0',
        (lang == 'en') ? 'No' : 'లేదు',
      ),
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'Yes' : 'అవును',
      ),
    ];
  }

  void bodytypeList(String lang) {
    bodyTypeList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        'slim',
        (lang == 'en') ? 'Slim' : 'నాజూకు',
      ),
      MyDropDownItemModel(
        'average',
        (lang == 'en') ? 'Average' : 'సాధారణం',
      ),
      MyDropDownItemModel(
        'athletic',
        (lang == 'en') ? 'Athletic' : 'అథ్లెటిక్‌',
      ),
      MyDropDownItemModel(
        'heavy',
        (lang == 'en') ? 'Heavy' : 'లావు',
      ),
    ];
    // <CHANGE> Added conversion to DropdownItem for multi-selection
    bodyTypeItems = bodyTypeList
        .map((item) => DropdownItem(
              label: item.label,
              value: item.value,
            ))
        .toList();
    setState(() {
      selectedBodyType = bodyTypeList.first;
    });
  }

  void updateFamilyList(String lang) {
    familyTypeList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        'Nuclear Family',
        (lang == 'en') ? 'Nuclear Family' : 'చిన్న కుటుంబం',
      ),
      MyDropDownItemModel(
        'Joint Family',
        (lang == 'en') ? 'Joint Family' : 'ఉమ్మడి కుటుంబం',
      ),
    ];
    // <CHANGE> Added conversion to DropdownItem for multi-selection
    familyTypeItems = familyTypeList
        .map((item) => DropdownItem(
              label: item.label,
              value: item.value,
            ))
        .toList();
    setState(() {
      selectedFamilyType = familyTypeList.first;
    });
  }

  void updatephysicalbodylist(String lang) {
    physicalStatusList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        'N',
        (lang == 'en') ? 'Normal' : 'సాధారణం',
      ),
      MyDropDownItemModel(
        'D',
        (lang == 'en') ? 'Differently Abled' : 'అంగవైకల్యం',
      ),
    ];
    setState(() {
      selectedPhysicalStatus = physicalStatusList.first;
    });
  }

  void updateMaritalStatusList(String lang) {
    maritalStatusList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        '1',
        (PPSingletonClass.instance.userLanguageCode == 'en')
            ? 'Unmarried'
            : 'వివాహం కాలేదు',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'Widow/Widower' : 'వితంతువు/ భార్యను కోల్పోయిన వారు',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'Divorcee' : 'విడాకులు అయ్యాయి (డైవర్సీ)',
      ),
      MyDropDownItemModel(
        '4',
        (lang == 'en') ? 'Awaiting Divorcee' : 'విడాకుల కోసం ఎదురుచూస్తున్నాను',
      ),
    ];

    setState(() {
      selectedMaritalStatus = maritalStatusList.first;
    });
  }

  void updatefoodhabitlist(String lang) {
    foodHabitsList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'Vegitarian' : 'శాకాహారం',
      ),
      MyDropDownItemModel(
        '6',
        (lang == 'en') ? 'Vegan' : 'వీగన్',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'Eggetarian' : 'ఎగ్‌టేరియన్',
      ),
      MyDropDownItemModel(
        '5',
        (lang == 'en') ? 'Non-Vegitarian' : 'మాంసాహారి',
      ),
      MyDropDownItemModel(
        '4',
        (lang == 'en')
            ? 'Occasionally Non-Vegitarian'
            : 'మాంసాహారం (అప్పుడప్పుడు)',
      ),
    ];
    foodHabitsItems = foodHabitsList
        .map((item) => DropdownItem(
              label: item.label,
              value: item.value,
            ))
        .toList();
  }

  void updatesmokelist(String lang) {
    smokeList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'No' : 'అలవాటు లేదు',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'Yes' : 'అలవాటు వుంది',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'Occasionally' : 'అప్పుడప్పుడు',
      ),
    ];
    setState(() {
      selectedSmoke = smokeList.first;
    });
  }

  void updatedrinklist(String lang) {
    drinkList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'No' : 'అలవాటు లేదు',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'Yes' : 'అలవాటు వుంది',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'Occasionally' : 'అప్పుడప్పుడు',
      ),
    ];
    // <CHANGE> Added conversion to DropdownItem for multi-selection
    drinkItems = drinkList
        .map((item) => DropdownItem(
              label: item.label,
              value: item.value,
            ))
        .toList();
    setState(() {
      selectedDrink = drinkList.first;
    });
  }

  void updatedresidentstatuslist(String lang) {
    residentStatusList = [
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
      ),
      MyDropDownItemModel(
        'C',
        (lang == 'en') ? 'Citizen' : 'పౌరుడు',
      ),
      MyDropDownItemModel(
        'P',
        (lang == 'en') ? 'Permanent Resident' : 'శాశ్వత నివాసి',
      ),
      MyDropDownItemModel(
        'W',
        (lang == 'en') ? 'Work Permit' : 'వర్క్‌ పర్మిట్‌',
      ),
      MyDropDownItemModel(
        'S',
        (lang == 'en') ? 'Student Visa' : 'విద్యార్థి వీసా',
      ),
      MyDropDownItemModel(
        'T',
        (lang == 'en') ? 'Temporary Visa' : 'తాత్కాలిక వీసా',
      ),
    ];

    setState(() {
      selectedResidentStatus = residentStatusList.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;

    if (newLang != currentLanguage) {
      _updateDosamlang(newLang);
      bodytypeList(newLang);
      updateFamilyList(newLang);
      updatephysicalbodylist(newLang);
      updateMaritalStatusList(newLang);
      updatefoodhabitlist(newLang);
      updatesmokelist(newLang);
      updatedrinklist(newLang);
      updatedresidentstatuslist(newLang);

      currentLanguage = newLang;
    }

    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());
    debugPrint('Ages List $agesList');

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Form(
          key: quickSearchForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              underLineText(
                  context, AppLocalizations.of(context).basicinformation),
              GenderDropdownFormField(
                loggedInGender:
                    PPSingletonClass.instance.loggedInUser!.gender == 'M'
                        ? 'M'
                        : "F",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: Text(
                  AppLocalizations.of(context).age,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMinAge,
                      titleLabel: AppLocalizations.of(context).minage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMinAge = newValue!;
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.47,
                    child: StringsDropDownWidget(
                      selectedValue: selectedMaxAge,
                      titleLabel: AppLocalizations.of(context).maxage,
                      valuesList: agesList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMaxAge = newValue!;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              HeightDropDown(
                placeholdertext:
                    '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height} ',
                onChanged: (HeightModel newValue) {
                  setState(() {
                    selectedMinHeight = newValue;
                  });
                },
                selectedOption: selectedMinHeight,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              HeightDropDown(
                placeholdertext:
                    '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height} ',
                onChanged: (HeightModel newValue) {
                  setState(() {
                    selectedMaxHeight = newValue;
                  });
                },
                selectedOption: selectedMaxHeight,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              // <CHANGE> Replaced single selection with multi-selection for Body Type
              PPMultiSelectionDropdown(
                multiselectedValues: selectedBodyTypes,
                titleLabel: '${AppLocalizations.of(context).bodytype} *',
                valuesList: bodyTypeItems,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Body types selected are $optionsSelected ${optionsSelected.length}',
                  );
                  selectedBodyTypes = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              DropDownOption(
                selectedValue: selectedPhysicalStatus,
                titleLabel: AppLocalizations.of(context).physicalstatus,
                valuesList: physicalStatusList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedPhysicalStatus = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: maritalStatusValueMultiple,
                titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                valuesList: assetsListt,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  maritalStatusValueMultiple = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              underLineText(context,
                  AppLocalizations.of(context).socioreligiousbackground),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              ReligionsDropDownNew(
                onChanged: (newValue) {
                  setState(() {
                    selectedReligionId = newValue;
                    selectedCasteIds = [];
                    selectedDenominationSubsectId = [];
                    casteWidgetKey += 1;
                    subCasteWidgetKey += 1;
                  });
                },
                selectedOptionId: selectedReligionId,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              ((selectedReligionId != '20') && (selectedReligionId.isNotEmpty))
                  ? CastesMultiSelectionDropDown(
                      key: Key(casteWidgetKey.toString()),
                      onChanged: (List<String> newSelectedCasteIds) {
                        setState(() {
                          selectedCasteIds = newSelectedCasteIds;
                          selectedDenominationSubsectId = [];
                          subCasteWidgetKey += 1;
                        });
                        debugPrint('SELECTED CASTES: $selectedCasteIds');
                      },
                      religionId: selectedReligionId,
                      selectedCasteIds: selectedCasteIds,
                      canweshowany: true,
                    )
                  : const SizedBox(),
              ((selectedReligionId == '2') || (selectedReligionId == '3'))
                  ? DenominationsMultiSelectionDropDown(
                      selectedDenominationIds: selectedDenominationSubsectId,
                      key: Key(subCasteWidgetKey.toString()),
                      onChanged: (newValues) {
                        setState(() {
                          selectedDenominationSubsectId = newValues;
                        });
                        debugPrint(
                            'Selected Denomination/subsect $selectedDenominationSubsectId');
                      },
                      religionId: selectedReligionId,
                      canweshowany: true,
                    )
                  : const SizedBox(),

              MotherTongueLanguagesDropdown(
                onChanged: (LanguageModel newValue) {
                  selectedMotherTongue = newValue;
                },
                selectedOption: selectedMotherTongue,
                hintText: AppLocalizations.of(context).mothertongue,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: selectedFamilyTypes,
                titleLabel: '${AppLocalizations.of(context).familytype} *',
                valuesList: familyTypeItems,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Family types selected are $optionsSelected ${optionsSelected.length}',
                  );
                  selectedFamilyTypes = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              DropDownOption(
                selectedValue: selectedDoshamType,
                titleLabel: AppLocalizations.of(context).manglikmangalkujadosha,
                valuesList: doshaValues,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedDoshamType = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              underLineText(context, AppLocalizations.of(context).lifestyle),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: selectedFoodHabits,
                titleLabel: '${AppLocalizations.of(context).foodhabits} *',
                valuesList: foodHabitsItems,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Food habits selected are $optionsSelected ${optionsSelected.length}',
                  );
                  selectedFoodHabits = optionsSelected;

                  if (optionsSelected.isNotEmpty) {
                    String firstValue = optionsSelected.first.value;
                    selectedFoodHabit = foodHabitsList.firstWhere(
                      (item) => item.value == firstValue,
                      orElse: () => foodHabitsList.first,
                    );
                  }
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              DropDownOption(
                selectedValue: selectedSmoke,
                titleLabel: AppLocalizations.of(context).smoke,
                valuesList: smokeList,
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
              // <CHANGE> Replaced single selection with multi-selection for Drink
              PPMultiSelectionDropdown(
                multiselectedValues: selectedDrinkOptions,
                titleLabel: '${AppLocalizations.of(context).drink} *',
                valuesList: drinkItems,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Drink options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  selectedDrinkOptions = optionsSelected;

                  if (optionsSelected.isNotEmpty) {
                    String firstValue = optionsSelected.first.value;
                    selectedDrink = drinkList.firstWhere(
                      (item) => item.value == firstValue,
                      orElse: () => drinkList.first,
                    );
                  }
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              EducationsMultiSelectionDropDown(
                onChanged: (List<String> selectedIds) {
                  setState(() {
                    selectEducation = selectedIds;
                  });
                  debugPrint('SELECT EDUCATION------>>>>$selectEducation');
                },
                selectedEducationIds: selectEducation,
                placeholdertext: AppLocalizations.of(context).education,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              OccupationsMultiSelectDropDown(
                canweshowany: true,
                selectedOptionIds: selectedDesignationIds,
                hintText: AppLocalizations.of(context).occupation,
                onChanged: (List<String> newValues) {
                  setState(() {
                    selectedDesignationIds = newValues;
                  });
                },
              ),

              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              underLineText(context, AppLocalizations.of(context).location),

              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              DropDownOption(
                selectedValue: selectedResidentStatus,
                titleLabel: '${AppLocalizations.of(context).residentstatus} ',
                valuesList: residentStatusList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedResidentStatus = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              CountryMultiSelectionDropDown(
                canweshowany: true,
                placeholderText:
                    '${AppLocalizations.of(context).countrylivingin} *',
                selectedCountryIds: selectedCountryIds,
                onChanged: (List<String> newValues) {
                  setState(() {
                    selectedCountryIds = newValues;
                    stateWidgetKey += 1;
                  });
                  debugPrint('selected CountryIds  $selectedCountryIds');
                },
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              ((selectedCountryIds.isNotEmpty &&
                              !selectedCountryIds.any((id) => id != '1')) ||
                          selectedCountryIds.contains('999')) &&
                      selectedCountryIds.contains('1')
                  ? StateMultiSelectionDropDown(
                      canweshowany: true,
                      placeholderText:
                          '${AppLocalizations.of(context).state} *',
                      key: Key(stateWidgetKey.toString()),
                      selectedStateIds: selectedStateIds,
                      onChanged: (List<String> newSelectedStateIds) {
                        setState(() {
                          selectedStateIds = newSelectedStateIds;
                          citiesWidgetKey += 1;
                        });
                        debugPrint('selected StateIds  $selectedStateIds');
                      },
                      countryId: selectedCountryIds.first,
                    )
                  : const SizedBox(),
              ((selectedStateIds.isNotEmpty &&
                          selectedStateIds
                              .every((id) => id == '3193' || id == '2')) &&
                      !selectedCountryIds.any((id) => id != '1'))
                  ? CityMultiSelectionDropDown(
                      canweshowany: true,
                      placeholderText: AppLocalizations.of(context).city,
                      key: Key(citiesWidgetKey.toString()),
                      selectedCityIds: selectedCityIds,
                      onChanged: (List<String> newValues) {
                        setState(() {
                          selectedCityIds = newValues;
                        });
                        debugPrint('selected CityIds  $selectedCityIds');
                      },
                      stateIds: selectedStateIds,
                    )
                  : const SizedBox.shrink(),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              Center(
                child: PPleadingIconTextButton(
                  titleText: AppLocalizations.of(context).search,
                  onClick: () {
                    // <CHANGE> Updated to handle multiple selections
                    String maritalStatusString = maritalStatusValueMultiple
                        .map((item) => item.value.toString())
                        .join(',');
                    String bodyTypeString = selectedBodyTypes
                        .map((item) => item.value.toString())
                        .join(',');
                    String drinkString = selectedDrinkOptions
                        .map((item) => item.value.toString())
                        .join(',');
                    String familyTypeString = selectedFamilyTypes
                        .map((item) => item.value.toString())
                        .join(',');
                    String denominationString =
                        selectedDenominationSubsectId.join(',');
                    String designation = selectedDesignationIds.join(',');
                    String stateId = selectedStateIds.join(',');
                    String educationId = selectEducation.join(',');
                    String cityIds = selectedCityIds.join(',');
                    String countryId = selectedCountryIds.join(',');
                    debugPrint('Search tapped');
                    searchProfile(
                      PPSingletonClass.instance.loggedInUser!.gender == 'M'
                          ? "F"
                          : 'M',
                      selectedRegisteredBy.value,
                      selectedMinAge.toString(),
                      selectedMaxAge.toString(),
                      selectedMinHeight?.heightid ?? "",
                      selectedMaxHeight?.heightid ?? "",
                      bodyTypeString,
                      selectedComplexion.value,
                      selectedPhysicalStatus.value,
                      selectedReligionId,
                      selectedCasteIds.join(','),
                      selectedMotherTongue?.langId ?? "",
                      familyTypeString,
                      maritalStatusString,
                      selectedDoshamType.value,
                      selectedFoodHabits.isNotEmpty
                          ? selectedFoodHabits.map((e) => e.value).join(',')
                          : selectedFoodHabit.value,
                      selectedSmoke.value,
                      drinkString,
                      designation ?? '',
                      educationId,
                      countryId,
                      stateId,
                      cityIds,
                      selectedResidentStatus.value,
                      denominationString,
                    );
                  },
                  titleColor: appThemeYellowBgColor,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                  buttonIcon: Icon(
                    Icons.account_circle,
                    color: appThemeYellowBgColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
