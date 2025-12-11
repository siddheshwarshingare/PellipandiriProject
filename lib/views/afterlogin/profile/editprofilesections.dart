// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'dart:math';
import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hyperkyc_flutter/hyperkyc_config.dart';
import 'package:hyperkyc_flutter/hyperkyc_result.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/getaadhardetailsresponsemodel.dart';
import 'package:pellipandiri/models/getidproofimagesresponsemodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/providers/home_screen_provider.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfieldsnew.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/uploadattachmentwidget.dart';
import 'package:pellipandiri/views/afterlogin/profile/basicinfoform.dart';
import 'package:pellipandiri/views/afterlogin/profile/castemultiselction.dart';
import 'package:pellipandiri/views/afterlogin/profile/citymultiselection.dart';
import 'package:pellipandiri/views/afterlogin/profile/countrymultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/educationmultiselctiondropdown.dart';
import 'package:pellipandiri/views/afterlogin/profile/statemultiselctiondropdwon.dart';
import 'package:pellipandiri/views/popups/dosanddontspopup.dart';
import 'package:provider/provider.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/providers/home_screen_provider.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';

import 'package:hyperkyc_flutter/hyperkyc_flutter.dart';

import 'package:uuid/uuid.dart';

import 'denominationmultiselection.dart';

Widget otherWaysToUpload(
  BuildContext context,
) {
  return Container(
    height: 200.0,
    margin: const EdgeInsets.all(4.0),
    decoration: BoxDecoration(
      border: Border.all(
        color: HexColor('DCD4D4'),
      ),
      borderRadius: const BorderRadius.all(
        Radius.circular(10),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: HexColor('DCD4D4'),
          ),
          height: 32.0,
          child: Center(
            child: Text(
              AppLocalizations.of(context).otherwaystoupload,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
            ),
          ),
        ),
        const SizedBox(
          height: kDefaultPadding,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 40,
                width: 40.0,
                color: appThemeMerunColor,
                child: Image.asset(
                  'assets/envelope.png',
                  width: 40.0,
                  height: 40.0,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text:
                          '${AppLocalizations.of(context).emailyourphotosdocumentsto}\n',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                    TextSpan(
                      text: 'support@eenadupellipandiri.net',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: HexColor(
                              'F60B0B',
                            ),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Center(
          child: Text(
            AppLocalizations.of(context).or,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 40,
                width: 40.0,
                color: Colors.white,
                child: Image.asset(
                  'assets/whatsappsquare.png',
                  width: 40.0,
                  height: 40.0,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  children: <TextSpan>[
                    TextSpan(
                      text:
                          '${AppLocalizations.of(context).whatsappyourphotosordocumentsto}\n',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                    ),
                    TextSpan(
                      text: '8008001686/8008002165',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: HexColor(
                              'F60B0B',
                            ),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
      ],
    ),
  );
}

class SaveProfileButton extends StatelessWidget {
  final void Function()? onClick;
  const SaveProfileButton({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: PPleadingIconTextButton(
        titleText: AppLocalizations.of(context).save,
        onClick: onClick,
        titleColor: Colors.white,
        borderColor: appThemeMerunColor,
        bgColor: appThemeMerunColor,
        buttonIcon: const Icon(
          Icons.account_circle,
          color: Colors.white,
          size: 24.0,
        ),
      ),
    );
  }
}

class EditProfileSectionTitle extends StatelessWidget {
  final String title;
  final bool isExpanded;
  final Function onClick;
  const EditProfileSectionTitle({
    super.key,
    required this.title,
    required this.isExpanded,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(
          8.0,
        ),
        padding: const EdgeInsets.all(
          6.0,
        ),
        decoration: BoxDecoration(
          color: HexColor('17774A'),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        width: MediaQuery.of(context).size.width,
        child: InkWell(
          onTap: () {
            onClick();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.0,
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.penToSquare,
                      color: Colors.white,
                      size: 20.0,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                    ),
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                ],
              ),
              Icon(
                isExpanded
                    ? Icons.expand_more_outlined
                    : Icons.expand_less_outlined,
                color: Colors.white,
                size: 32.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EditProfileSectionTitle0 extends StatelessWidget {
  final String title;
  const EditProfileSectionTitle0({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(
          8.0,
        ),
        padding: const EdgeInsets.all(
          6.0,
        ),
        decoration: BoxDecoration(
          color: HexColor('17774A'),
          borderRadius: const BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        width: MediaQuery.of(context).size.width,
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 6.0,
              ),
              child: FaIcon(
                FontAwesomeIcons.penToSquare,
                color: Colors.white,
                size: 20.0,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
              ),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EditPartnerPreferenceSection extends StatefulWidget {
  const EditPartnerPreferenceSection({super.key});

  @override
  State<EditPartnerPreferenceSection> createState() =>
      _EditPartnerPreferenceSectionState();
}

class _EditPartnerPreferenceSectionState
    extends State<EditPartnerPreferenceSection> {
  final editPartnerProfileSectionForm = GlobalKey<FormState>();

  int employeeWidgetKey = Random().nextInt(1000) + 100;
  int stateWidgetKey = Random().nextInt(1000) + 200;
  int citiesWidgetKey = Random().nextInt(1000) + 300;
  int widgetKey3 = Random().nextInt(1000) + 400;
  int widgetKey4 = Random().nextInt(1000) + 500;

  int eligibleMinAge = 18;

  String selectedMinAge = '18';

  String selectedMaxAge = '60';

  String selectedMinHeightId = '';

  String selectedMaxHeightId = '';
  String? currentLanguage; // Track the current language

  // MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;
  late MyDropDownItemModel selectedMaritalStatus;
  List<MyDropDownItemModel> maritalStatusList = [];
  List<String> selectEducation = [];

  // MyDropDownItemModel selectedComplexion = complexionsList.first;
  late MyDropDownItemModel selectedComplexion;
  List<MyDropDownItemModel> complexionsList = [];

  //String selectedEducationId = '';
  // List<String> selectedEducationId = [];

  // MyDropDownItemModel selectedEmploymentStatus = employementStatusList.first;
  late MyDropDownItemModel selectedEmploymentStatus;
  List<MyDropDownItemModel> employementStatusList = [];
  // String selectedDesignationId = '';
  List<String> selectedDesignationIds = [];
  final List<String> selectedOptionIds = [];
  List<WorkingEmployeeModel> selectedOptions = [];

  // MyDropDownItemModel selectedCurrency = currencyList.first;
  late MyDropDownItemModel selectedCurrency;
  List<MyDropDownItemModel> currencyList = [];

  String selectedCitizenship = 'India';
  String selectedCitizenshipId = '1';
  MyDropDownItemModel selectedResidentStatus = residentStatusList.first;

  // String selectedCountryId = '';
  List<String> selectedCountryIds = [];
  List<String> selectedStateIds = [];

  // String selectedStateId = '';
  // String selectedCityId = '';
  List<String> selectedCityIds = [];

  final addressController = TextEditingController();

  String selectedReligionId = '';
  // String selectedCasteId = '';
  List<String> selectedCasteIds = [];
  // String selectedDenominationSubsectId = '';
  List<String> selectedDenominationSubsectId = [];

  // MyDropDownItemModel selectedFamilyType = familyTypeList.first;
  late MyDropDownItemModel selectedFamilyType;
  List<MyDropDownItemModel> familyTypeList = [];

  String selectedAnnualIncomeId = '';

  bool areYouWillingtoMarryFromOtherCasteOrReligion = false;

  // MyDropDownItemModel selectedFoodHabit = foodHabitsList.first;
  late MyDropDownItemModel selectedFoodHabit;
  List<MyDropDownItemModel> foodHabitsList = [];
  List<DropdownItem> selectedFoodHabits = [];
  List<DropdownItem> foodHabitsItems = [];

  // MyDropDownItemModel selectedSmoke = smokeList.first;
  late MyDropDownItemModel selectedSmoke;
  List<MyDropDownItemModel> smokeList = [];

  // MyDropDownItemModel selectedDrink = drinkList.first;
  late MyDropDownItemModel selectedDrink;
  List<MyDropDownItemModel> drinkList = [];

  List<DropdownItem> selectedHobbies = [];
  List<DropdownItem> maritalStatusValueMultiple = [];
  // List<DropdownItem> selectedMaritalStatus = [];

  List<DropdownItem> selectedAssets = [];

  // MyDropDownItemModel selectedInterestedOnPets = interestOnPetsList.first;
  late MyDropDownItemModel selectedInterestedOnPets;
  List<MyDropDownItemModel> interestOnPetsList = [];

  final aboutMeController = TextEditingController();

  final subcasteController = TextEditingController();

  int incometypewidgetKey = Random().nextInt(100);

  final ApiService apiService = ApiService();

  void updatePartnerPreferencesInfoSubmit({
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
    required String pdenominationsubsect,
    required String psubcaste,
    // "pmarital": "1",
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
      "lang": ApiConstants.languageId,
      "denomination": pdenominationsubsect,
    };
    // final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatepartnerreg,
        {
          "type": '',
          "Authkey": '',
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
        EasyLoading.showSuccess(
            AppLocalizations.of(context).updatedsuccessfully);
        getDataFromAPI();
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

  void loadUserSavedData() {
    final PartnerDetails partnerDetails =
        PPSingletonClass.instance.afterLoginHomeData!.partnerDetails!;
    selectedMinAge = partnerDetails.minage ?? '18';
    selectedMaxAge = partnerDetails.maxage ?? '60';
    selectedMinHeightId = partnerDetails.partnerMinhid ?? '';
    selectedMaxHeightId = partnerDetails.partnerMaxhid ?? '';
    // selectedMaritalStatus = maritalStatusList.firstWhereOrNull((element) =>
    //         element.value == partnerDetails.partnerMaritalstatus) ??
    //     maritalStatusList.first;
// Assuming partnerDetails.partnerMaritalstatus is a comma-separated string like '1,2,3'
    String selectedMaritalStatusVals =
        partnerDetails.partnerMaritalstatus ?? '';
    List<String> selectedMaritalStatusValuesList =
        selectedMaritalStatusVals.split(',');

    debugPrint(
      '**** Selected marital status values: ${partnerDetails.partnerMaritalstatus} **** Parsed: $selectedMaritalStatusValuesList',
    );

// Clear the marital status list
    maritalStatusValueMultiple.clear();

    for (var maritalStatusValue in selectedMaritalStatusValuesList) {
      debugPrint('Checking marital status value: $maritalStatusValue');
      var maritalStatus = assetsListt.firstWhereOrNull((element) {
        return element.value == maritalStatusValue;
      });

      if (maritalStatus != null) {
        debugPrint('Matched marital status: ${maritalStatus.label}');
        maritalStatusValueMultiple.add(maritalStatus);
      } else {
        debugPrint(
            'No match found for marital status value: $maritalStatusValue');
      }
    }

    debugPrint('Final selected marital statuses: $selectedMaritalStatus');

    selectedComplexion = complexionsList.firstWhereOrNull(
            (element) => element.value == partnerDetails.complextion) ??
        complexionsList.first;
    selectedCurrency = currencyList.firstWhereOrNull((element) =>
            element.value == partnerDetails.partnerAnnualincomeid) ??
        currencyList.first;
    selectedFamilyType = familyTypeList.firstWhereOrNull(
            (element) => element.value == partnerDetails.partnerFamilyType) ??
        familyTypeList.first;
    // selectedDenominationSubsectId = partnerDetails.denomination ?? '';
    // Then in your loadUserSavedData method, update this:
    selectedDenominationSubsectId = partnerDetails.denomination != null
        ? partnerDetails.denomination!.split(',') // Split by commas
        : [];
    selectedCountryIds = partnerDetails.partnerCountryid != null
        ? partnerDetails.partnerCountryid!.split(',') // Split by commas
        : [];
    // selectedCountryId = partnerDetails.partnerCountryid ?? '';
    selectedStateIds = partnerDetails.partnerStateId != null
        ? partnerDetails.partnerStateId!.split(',') // Split by commas
        : [];

    // selectedStateId = partnerDetails.partnerStateId ?? '';
    // selectedCityId = partnerDetails.partnerResidingCity ?? '';
    selectedCityIds = partnerDetails.partnerResidingCity != null
        ? partnerDetails.partnerResidingCity!.split(',') // Split by commas
        : [];

    selectedDesignationIds = partnerDetails.partnerOccupationid != null
        ? partnerDetails.partnerOccupationid!.split(',') // Split by commas
        : [];
    // selectedEducationId = partnerDetails.partnerQualificationid ?? '';
    selectEducation = partnerDetails.partnerQualificationid != null
        ? partnerDetails.partnerQualificationid!.split(',') // Split by commas
        : [];

    selectedAnnualIncomeId = partnerDetails.partnerAnnualincome ?? '';

    selectedReligionId = partnerDetails.partnerReliogionid ?? '';
    selectedCasteIds = partnerDetails.partnerCasteid != null
        ? partnerDetails.partnerCasteid!.split(',') // Split by commas
        : [];
    // selectedDenominationSubsectId = partnerDetails.denomination ?? "";
    // selectedCasteId =
    //     PPSingletonClass.instance.afterLoginHomeData!.socioInfo!.casteId ??
    //         partnerDetails.partnerCasteid ??
    //         '';
    // selectedDenominationSubsectId =
    //     PPSingletonClass.instance.afterLoginHomeData!.socioInfo!.denomination ??
    //         '';

    areYouWillingtoMarryFromOtherCasteOrReligion =
        (partnerDetails.willingTomarryothresCast == '1');

    // Parse saved value (can be "2" or "2,3")
    String savedDietVals = partnerDetails.partnerDietVal ?? '';
    List<String> savedDietList =
        savedDietVals.split(',').where((e) => e.isNotEmpty).toList();

    debugPrint(
        '**** Selected food habit values ${partnerDetails.partnerDietVal} **** $savedDietList');

    selectedFoodHabits = []; // Clear old selections first

    for (var dietValue in savedDietList) {
      var food = foodHabitsList.firstWhereOrNull((element) {
        debugPrint('Food habit **** $dietValue ${element.value}');
        return element.value == dietValue;
      });
      if (food != null) {
        selectedFoodHabits.add(
          DropdownItem(label: food.label, value: food.value),
        );
      }
    }

// If nothing matched, fallback to "Any"
    if (selectedFoodHabits.isEmpty) {
      selectedFoodHabits = [
        DropdownItem(
            label: foodHabitsList.first.label,
            value: foodHabitsList.first.value),
      ];
    }
    selectedSmoke = smokeList.firstWhereOrNull(
            (element) => element.value == partnerDetails.partnerSmoke) ??
        smokeList.first;
    selectedDrink = drinkList.firstWhereOrNull(
            (element) => element.value == partnerDetails.partnerDrink) ??
        drinkList.first;
    aboutMeController.text = partnerDetails.otherinfo ?? '';
    // selectedInterestedOnPets = (partnerDetails.partnerInterestsPets == 'no')
    //     ? interestOnPetsList.last
    //     : interestOnPetsList.first;
    selectedInterestedOnPets = interestOnPetsList.firstWhere(
        (element) => element.value == partnerDetails.partnerInterestsPets,
        orElse: () => interestOnPetsList.first);
    String selectedHobbiesVals = partnerDetails.partnerInterests ?? '';
    List<String> selectedHobbiesValuesList = selectedHobbiesVals.split(',');
    debugPrint(
      '**** selected Hobbies values ${partnerDetails.partnerInterests} **** $selectedHobbiesValuesList',
    );
    for (var hobbyvalue in selectedHobbiesValuesList) {
      var hobby = hobbiesList.firstWhereOrNull((element) {
        debugPrint('Hobbies **** $hobbyvalue ${element.value}');
        return element.value == hobbyvalue;
      });
      if (hobby != null) {
        selectedHobbies.add(hobby);
      }
    }
    debugPrint('**** selectedHobbies **** $selectedHobbies');

    String selectedAssetsVals = partnerDetails.partnerInterestAssets ?? '';
    debugPrint('**** selectedAssetsIndexs **** $selectedAssetsVals');
    List<String> existingAssetValuesList = selectedAssetsVals.split(',');
    for (var assetValue in existingAssetValuesList) {
      var hobby = assetsList.firstWhereOrNull((element) {
        debugPrint('Assets **** $assetValue ${element.value}');
        return element.value == assetValue;
      });
      if (hobby != null) {
        selectedAssets.add(hobby);
      }
    }
    incometypewidgetKey += 1;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      Response baseResponse = await apiService.post(
        ApiConstants.alHomeWeb,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      AfterLoginHomeWebResponseModel successResponse =
          AfterLoginHomeWebResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        setState(() {
          selectedAssets = [];
          selectedHobbies = [];
          AfterLoginHomeData? afterLoginHomeData = successResponse.data;
          PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
          loadUserSavedData();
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

  void updateMaritalStatusList(String lang) {
    maritalStatusList = [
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

  void updateComplexList(String lang) {
    complexionsList = [
      MyDropDownItemModel(
        'Very Fair',
        (lang == 'en') ? 'Very Fair' : 'పూర్తి తెలుపు',
      ),
      MyDropDownItemModel(
        'Fair',
        (lang == 'en') ? 'Fair' : 'తెలుపు',
      ),
      MyDropDownItemModel(
        'Wheatish',
        (lang == 'en') ? 'Wheatish' : 'చామన ఛాయ',
      ),
      MyDropDownItemModel(
        'Dark',
        (lang == 'en') ? 'Dark' : 'నలుపు',
      ),
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];

    setState(() {
      selectedComplexion = complexionsList.first;
    });
  }

  void updateemployeelist(String lang) {
    employementStatusList = [
      MyDropDownItemModel(
        'Working',
        (lang == 'en') ? 'Working' : 'ఉద్యోగి',
      ),
      MyDropDownItemModel(
        'notworking',
        (lang == 'en') ? 'Not Working' : 'ఉద్యోగం చేయడం లేదు',
      ),
    ];
    setState(() {
      selectedEmploymentStatus = employementStatusList.first;
    });
  }

  void updatecurrencylist(String lang) {
    currencyList = [
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'INR' : 'రూపాయల్లో',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'USD' : 'డాలర్లు',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'EURO' : 'యూరోలు',
      ),
      MyDropDownItemModel(
        '4',
        (lang == 'en') ? 'POUNDS' : 'పౌండ్లు',
      ),
    ];
    setState(() {
      selectedCurrency = currencyList.first;
    });
  }

  void updatefamilyTypeList(String lang) {
    familyTypeList = [
      MyDropDownItemModel(
        'Nuclear Family',
        (lang == 'en') ? 'Nuclear Family' : 'చిన్న కుటుంబం',
      ),
      MyDropDownItemModel(
        'Joint Family',
        (lang == 'en') ? 'Joint Family' : 'ఉమ్మడి కుటుంబం',
      ),
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];

    setState(() {
      selectedFamilyType = familyTypeList.first;
    });
  }

  void updatefoodhabitlist(String lang) {
    foodHabitsList = [
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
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

    // Also populate the foodHabitsItems list for multi-selection
    foodHabitsItems = foodHabitsList
        .map((item) => DropdownItem(
              label: item.label,
              value: item.value,
            ))
        .toList();

    // setState(() {
    //   selectedFoodHabit = foodHabitsList.first;
    // });
  }

  void updatesmokelist(String lang) {
    smokeList = [
      MyDropDownItemModel(
        'No',
        (lang == 'en') ? 'No' : 'అలవాటు లేదు',
      ),
      MyDropDownItemModel(
        'Yes',
        (lang == 'en') ? 'Yes' : 'అలవాటు వుంది',
      ),
      MyDropDownItemModel(
        'Occasionally',
        (lang == 'en') ? 'Occasionally' : 'అప్పుడప్పుడు',
      ),
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];
    setState(() {
      selectedSmoke = smokeList.first;
    });
  }

  void updatedrinklist(String lang) {
    drinkList = [
      MyDropDownItemModel(
        'No',
        (lang == 'en') ? 'No' : 'అలవాటు లేదు',
      ),
      MyDropDownItemModel(
        'Yes',
        (lang == 'en') ? 'Yes' : 'అలవాటు వుంది',
      ),
      MyDropDownItemModel(
        'Occasionally',
        (lang == 'en') ? 'Occasionally' : 'అప్పుడప్పుడు',
      ),
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];
    setState(() {
      selectedDrink = drinkList.first;
    });
  }

  void updatepetlist(String lang) {
    interestOnPetsList = [
      MyDropDownItemModel(
        'no',
        (lang == 'en') ? 'No' : 'ఆసక్తి  లేదు',
      ),
      MyDropDownItemModel(
        'yes',
        (lang == 'en') ? 'Yes' : 'ఆసక్తి ఉంది',
      ),
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];
    setState(() {
      selectedInterestedOnPets = interestOnPetsList.first;
    });
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Partner Details Form');
    // getDataFromAPI();
    if (PPSingletonClass.instance.afterLoginHomeData!.partnerDetails != null) {
      // WidgetsBinding.instance.addPostFrameCallback((_) {
      //   loadUserSavedData();
      // });
      WidgetsBinding.instance.addPostFrameCallback((_) => loadUserSavedData());
      updateMaritalStatusList('en');
      selectedMaritalStatus = maritalStatusList.first;
      updateComplexList('en');
      selectedComplexion = complexionsList.first;
      updateemployeelist('en');
      selectedEmploymentStatus = employementStatusList.first;
      updatecurrencylist('en');
      selectedCurrency = currencyList.first;
      updatefamilyTypeList('en');
      selectedFamilyType = familyTypeList.first;
      updatefoodhabitlist('en');
      selectedFoodHabit = foodHabitsList.first;

      // Initialize the selectedFoodHabits list for multi-selection
      selectedFoodHabits = [];

      updatesmokelist('en');
      selectedSmoke = smokeList.first;
      updatedrinklist('en');
      selectedDrink = drinkList.first;
      updatepetlist('en');
      selectedInterestedOnPets = interestOnPetsList.first;
    }
  }

  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;

    if (newLang != currentLanguage) {
      updateMaritalStatusList(newLang);
      updateComplexList(newLang);
      updateemployeelist(newLang);
      updatecurrencylist(newLang);
      updatefamilyTypeList(newLang);
      updatefoodhabitlist(newLang);
      updatesmokelist(newLang);
      updatedrinklist(newLang);
      updatepetlist(newLang);
      currentLanguage = newLang;
    }
    eligibleMinAge =
        (PPSingletonClass.instance.loggedInUser?.gender == 'F') ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - eligibleMinAge), (i) => (i + eligibleMinAge).toString());

    //selectedMinAge = agesList.first;
    // selectedFoodHabit = selectedFoodHabit.replaceAll('-', ' ');

    return SingleChildScrollView(
      child: Form(
        key: editPartnerProfileSectionForm,
        child: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Column(
            children: [
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              EditProfileSectionTitle0(
                  title: AppLocalizations.of(context)
                      .editpartnerpreferencesingleline),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: AppLocalizations.of(context)
                            .thissectionhassomeautofilleddetailsforbetteruserexperiencestillyoucanmakemodificationsonyourownchoice,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.normal,
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              // Padding(
              //   padding: const EdgeInsets.symmetric(
              //     horizontal: 16.0,
              //   ),
              //   child: Text(
              //     AppLocalizations.of(context).age,
              //     style: Theme.of(context).textTheme.titleMedium?.copyWith(
              //           fontWeight: FontWeight.normal,
              //         ),
              //   ),
              // ),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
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
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.02,
                  ),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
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
              HeightDropDownNew(
                  placeholdertext:
                      '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).height}',
                  onChanged: (String newValue) {
                    selectedMinHeightId = newValue;
                  },
                  selectedOptionId: selectedMinHeightId),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              HeightDropDownNew(
                  placeholdertext:
                      '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).height}',
                  onChanged: (String newValue) {
                    selectedMaxHeightId = newValue;
                  },
                  selectedOptionId: selectedMaxHeightId),
              // DropDownOption(
              //   selectedValue: selectedMaritalStatus,
              //   titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
              //   valuesList: maritalStatusList,
              //   errorMessage: AppLocalizations.of(context).pleaseselect,
              //   onChanged: (MyDropDownItemModel newValue) {
              //     setState(() {
              //       selectedMaritalStatus = newValue;
              //     });
              //   },
              // ),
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
                height: kDefaultPadding / 2,
              ),
              DropDownOption(
                selectedValue: selectedComplexion,
                titleLabel: '${AppLocalizations.of(context).complexion} *',
                valuesList: complexionsList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedComplexion = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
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
              //            EducationsDropDown(
              //   onChanged: (selectedEducationIds) {
              //     debugPrint("Selected Education IDs: $selectedEducationIds");
              //   },
              //   selectedOptionIds: const ["101", "102"], // Pre-selected education IDs
              //   placeholderText: "Select Educations",
              //   canweshowany: true, // Optional
              // ),
              // EducationsDropDownt(
              //   onChanged: (List<String> selectedEducationIds) {
              //     setState(() {
              //       selectedEducationId = selectedEducationIds;
              //     });
              //     // Handle the selected IDs
              //     debugPrint("Selected Education IDs: $selectedEducationIds");
              //   },
              //   selectedOptionIds: selectedEducationId,
              //   // const [
              //   //  selectedEducationId
              //   // ], // Pre-selected education IDs
              //   placeholderText: "Select Educations",
              //   canweshowany: true, // Optional flag
              // ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              DropDownOption(
                selectedValue: selectedEmploymentStatus,
                titleLabel:
                    '${AppLocalizations.of(context).employmentdetails} *',
                valuesList: employementStatusList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedEmploymentStatus = newValue;
                    employeeWidgetKey += 1;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              // WorkingEmployeeDropDownNew(
              //   canweshowany: true,
              //   key: Key(employeeWidgetKey.toString()),
              //   employementStatus: selectedEmploymentStatus.value,
              //   hintText: '${AppLocalizations.of(context).designation}*',
              //   onChanged: (String newValue) {
              //     setState(() {
              //       selectedDesignationId = newValue;
              //     });
              //   },
              //   selectedOptionId: selectedDesignationId,
              // ),
              WorkingEmployeeMultiSelectDropDown(
                canweshowany: true,
                employementStatus: selectedEmploymentStatus.value,
                hintText: '${AppLocalizations.of(context).designation}*',
                selectedOptionIds: selectedDesignationIds, // List<String>
                onChanged: (List<String> newValues) {
                  setState(() {
                    selectedDesignationIds = newValues;
                  });
                },
              ),

              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              DropDownOption(
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel currencyId) {
                  // incomefilt = newValue.incomeTypeId ?? '';
                  setState(() {
                    selectedCurrency = currencyId;
                    incometypewidgetKey += 1;
                    selectedAnnualIncomeId = '';
                  });
                },
                valuesList: currencyList,
                selectedValue: selectedCurrency,
                titleLabel: AppLocalizations.of(context).currency,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              IncomeTypesDropDownNew(
                canweshowany: true,
                incomeType: selectedCurrency.value,
                key: Key(incometypewidgetKey.toString()),
                hintText: '${AppLocalizations.of(context).annualincome} *',
                onChanged: (
                  String newValue,
                ) {
                  setState(() {
                    selectedAnnualIncomeId = newValue;
                  });
                },
                selectedOptionId: selectedAnnualIncomeId,
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              IgnorePointer(
                ignoring: false,
                child: CitizenshipDropDownNew(
                    canweshowany: true,
                    selectedCitizenship: selectedCitizenship,
                    hintText: '${AppLocalizations.of(context).citizenship} *',
                    onChanged: (String name, String cid) {
                      setState(() {
                        selectedCitizenship = name;
                        selectedCitizenshipId = cid;
                      });
                    }),
              ),
              // DropDownOption(
              //   selectedValue: selectedResidentStatus,
              //   titleLabel: '${AppLocalizations.of(context).residentstatus} *',
              //   valuesList: residentStatusList,
              //   errorMessage: AppLocalizations.of(context).pleaseselect,
              //   onChanged: (MyDropDownItemModel newValue) {
              //     setState(() {
              //       selectedResidentStatus = newValue;
              //     });
              //   },
              // ),
              // CountryDropDownNew(
              //     canweshowany: true,
              //     hintText: '${AppLocalizations.of(context).livingin} *',
              //     selectedCountryId: selectedCountryId,
              //     onChanged: (String newvalue) {
              //       setState(() {
              //         selectedCountryId = newvalue;
              //         stateWidgetKey += 1;
              //       });
              //     }),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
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
              DropDownOption(
                selectedValue: selectedFamilyType,
                titleLabel: '${AppLocalizations.of(context).familytype}*',
                valuesList: familyTypeList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedFamilyType = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    AppLocalizations.of(context)
                        .willingtomarryothercasteandreligion,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                  Checkbox(
                      value: areYouWillingtoMarryFromOtherCasteOrReligion,
                      activeColor: Colors.green,
                      onChanged: (newValue) {
                        areYouWillingtoMarryFromOtherCasteOrReligion =
                            newValue ?? false;

                        setState(() {
                          debugPrint(
                            'areYouWillingtoMarryFromOtherCasteOrReligion newValue is ==> $areYouWillingtoMarryFromOtherCasteOrReligion',
                          );
                        });
                      }),
                ],
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              formSubSectionTitle(
                  AppLocalizations.of(context).lifestyleinterests, context),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              //Food Habits and Smoke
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

                  // Also update the single selection value for backward compatibility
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
                height: kDefaultPadding / 2,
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
                height: kDefaultPadding / 2,
              ),
              //Drink and Hobbies/Interests*
              DropDownOption(
                selectedValue: selectedDrink,
                titleLabel: AppLocalizations.of(context).drink,
                valuesList: drinkList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (MyDropDownItemModel newValue) {
                  setState(() {
                    selectedDrink = newValue;
                  });
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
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
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              PPMultiSelectionDropdown(
                multiselectedValues: selectedAssets,
                titleLabel: '${AppLocalizations.of(context).assets}*',
                valuesList: assetsList,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (List<DropdownItem> optionsSelected) {
                  debugPrint(
                    'Options selected are $optionsSelected ${optionsSelected.length}',
                  );
                  selectedAssets = optionsSelected;
                },
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),

              DropDownOption(
                selectedValue: selectedInterestedOnPets,
                titleLabel: AppLocalizations.of(context).interestonpets,
                valuesList: interestOnPetsList,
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
              PPFormTextfield(
                type: PPFormTextFieldType.custom,
                hintText: AppLocalizations.of(context).aboutpreferredpartner,
                maxLength: 1000,
                maxLines: 8,
                controller: aboutMeController,
                enableBorder: enabeldBorder,
                focusedBorder: focusedBorder,
                isOptionalField: true,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),

              SaveProfileButton(onClick: () {
                if (editPartnerProfileSectionForm.currentState?.validate() ??
                    false) {
                  debugPrint('edit partner preferences validation');
                  //suraj code
                  String casteIdsString = selectedCasteIds.join(',');
                  String educationId = selectEducation.join(',');
                  String livingId = selectedCountryIds.join(',');
                  String stateId = selectedStateIds.join(',');
                  String cityIds = selectedCityIds.join(',');
                  String denominationString =
                      selectedDenominationSubsectId.join(',');
                  updatePartnerPreferencesInfoSubmit(
                    regId: PPSingletonClass.instance.loggedInUser?.registerId ??
                        '',
                    profile:
                        PPSingletonClass.instance.loggedInUser?.profileId ?? '',
                    pminage: selectedMinAge,
                    pmaxage: selectedMaxAge,
                    pminheight: selectedMinHeightId,
                    pmaxheight: selectedMaxHeightId,
                    pminweight: '',
                    pmaxweight: '',
                    pcomplexion: selectedComplexion.value,
                    pabout: aboutMeController.text,
                    preligion: selectedReligionId,
                    // pcaste: selectedCasteId,
                    pcaste: casteIdsString,
                    pdenominationsubsect: denominationString,
                    psubcaste: subcasteController.text,
                    // pmarital: selectedMaritalStatus.value,
                    pmarital: maritalStatusValueMultiple
                        .map((e) => e.value)
                        .join(','),
                    peducation: educationId,
                    poccupation: selectedDesignationIds.join(','),
                    pregNo: selectedCurrency.value,
                    pincome: selectedAnnualIncomeId,
                    plocation: livingId,
                    pcitizen: selectedCitizenshipId,
                    pstate: stateId,
                    pcity: cityIds,
                    pdiet: selectedFoodHabits.isNotEmpty
                        ? selectedFoodHabits.map((e) => e.value).join(',')
                        : selectedFoodHabit.value,
                    psmoke: selectedSmoke.value,
                    pdrink: selectedDrink.value,
                    phyMarryStatus: selectedMaritalStatus.value,
                    regPartnerHobbies:
                        selectedHobbies.map((e) => e.value).join(','),
                    regPartnerAssets:
                        selectedAssets.map((e) => e.value).join(','),
                    regPartnerPets: selectedInterestedOnPets.value,
                    partnerFamilyType: selectedFamilyType.value,
                  );
                }
              })
            ],
          ),
        ),
      ),
    );
  }
}

class UploadEditPhotosSection extends StatefulWidget {
  const UploadEditPhotosSection({super.key});

  @override
  State<UploadEditPhotosSection> createState() =>
      _UploadEditPhotosSectionState();
}

class _UploadEditPhotosSectionState extends State<UploadEditPhotosSection>
    with TickerProviderStateMixin {
  List<UploadImagesData> imagesData = [];
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getProfilePhotos('1');
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // Beautiful header widget
  Widget _buildHeader() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple.shade400,
                  Colors.deepPurple.shade600,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withValues(alpha: .3),
                  blurRadius: 12.0,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.photo_camera_rounded,
                  color: Colors.white,
                  size: 48.0,
                ),
                const SizedBox(height: 16.0),
                Text(
                  AppLocalizations.of(context).uploadeditphotos ??
                      'Upload & Edit Photos',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Enhanced photo container widget
  Widget _buildPhotoContainer({
    required int index,
    required File? localPhoto,
    required VoidCallback onAddPhoto,
  }) {
    final bool hasNetworkImage =
        index < imagesData.length && imagesData[index].prPhotoPath != null;
    final bool hasLocalImage = localPhoto != null;
    final bool isEmpty = !hasNetworkImage && !hasLocalImage;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0, 0.1 * (index + 1)),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: _animationController,
              curve: Interval(
                0.1 * index,
                0.1 * index + 0.6,
                curve: Curves.easeOutCubic,
              ),
            )),
            child: Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .1),
                    blurRadius: 12.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.42,
                  height: MediaQuery.of(context).size.width * 0.42,
                  decoration: BoxDecoration(
                    gradient: isEmpty
                        ? LinearGradient(
                            colors: [
                              Colors.grey.shade100,
                              Colors.grey.shade200,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    border: isEmpty
                        ? Border.all(
                            color: Colors.grey.shade300,
                            width: 2.0,
                            style: BorderStyle.solid,
                          )
                        : null,
                  ),
                  child: isEmpty
                      ? _buildAddPhotoPlaceholder(onAddPhoto, index)
                      : Stack(
                          children: [
                            // Photo Display
                            Positioned.fill(
                              child: hasLocalImage
                                  ? Image.file(
                                      localPhoto,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.network(
                                      imagesData[index].prPhotoPath!,
                                      fit: BoxFit.cover,
                                      headers: {
                                        "referer": ApiConstants.referVal
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        debugPrint(
                                            'Error in loading image $error');
                                        return Container(
                                          color: Colors.grey.shade200,
                                          child: const Center(
                                            child: Icon(
                                              Icons.error_outline,
                                              color: Colors.grey,
                                              size: 48.0,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                            // Gradient Overlay
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: .3),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Action Menu
                            Positioned(
                              // top: 8.0,
                              // right: 8.0,
                              child: _buildActionMenu(index),
                            ),
                            // Photo Index Badge
                            Positioned(
                              bottom: 8.0,
                              left: 8.0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 4.0,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: .6),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced add photo placeholder
  Widget _buildAddPhotoPlaceholder(VoidCallback onTap, int index) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: index == 0 ? _pulseAnimation.value : 1.0,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.shade50,
                      Colors.blue.shade100,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.blue.shade200,
                    width: 2.0,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add_a_photo_rounded,
                        color: Colors.blue.shade600,
                        size: 32.0,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Text(
                      index == 0
                          ? 'Add Main Photo'
                          : AppLocalizations.of(context).addphoto,
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (index > 0 &&
                        int.parse(PPSingletonClass
                                    .instance.loggedInUser?.memberStatus ??
                                '0') <
                            0)
                      Text(
                        AppLocalizations.of(context).upgradetoupload,
                        style: TextStyle(
                          color: Colors.orange.shade600,
                          fontSize: 10.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced action menu
  Widget _buildActionMenu(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: PopupMenuButton<String>(
        icon: Container(
          //  height: 40.0,
          //  width: 40.0,
          // padding: const EdgeInsets.all(8.0),
          child: Icon(
            Icons.more_vert_rounded,
            color: Colors.grey.shade700,
            size: 20.0,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 8.0,
        itemBuilder: (context) => [
          _buildPopupMenuItem(
            'Set Default',
            Icons.star_rounded,
            Colors.amber,
            AppLocalizations.of(context).setdefault ?? 'Set Default',
          ),
          _buildPopupMenuItem(
            'Edit',
            Icons.edit_rounded,
            Colors.blue,
            AppLocalizations.of(context).edit ?? 'Edit',
          ),
          _buildPopupMenuItem(
            'Delete',
            Icons.delete_rounded,
            Colors.red,
            AppLocalizations.of(context).delete ?? 'Delete',
          ),
        ],
        onSelected: (value) {
          switch (value) {
            case 'Set Default':
              setDefaultAction(index);
              break;
            case 'Edit':
              editAction(index);
              break;
            case 'Delete':
              deleteAction(index);
              break;
          }
        },
      ),
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
    String value,
    IconData icon,
    Color color,
    String text,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: SizedBox(
        //    height: 40.0,
        // width: 40.0,
        // padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                color: color.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(2.0),
              ),
              child: Icon(
                icon,
                color: color,
                size: 14.0,
              ),
            ),
            const SizedBox(width: 5.0),
            Text(
              text,
              style: TextStyle(
                color: Colors.grey.shade800,
                fontSize: 11.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Enhanced dos and don'ts section
  Widget _buildDosAndDontsSection() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.orange.shade50,
              Colors.orange.shade100,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: Colors.orange.shade200,
            width: 1.0,
          ),
        ),
        child: Column(
          children: [
            // Row(
            //   children: [
            //     Container(
            //       padding: const EdgeInsets.all(8.0),
            //       decoration: BoxDecoration(
            //         color: Colors.orange.shade200,
            //         borderRadius: BorderRadius.circular(8.0),
            //       ),
            //       child: Icon(
            //         Icons.info_outline_rounded,
            //         color: Colors.orange.shade700,
            //         size: 20.0,
            //       ),
            //     ),
            //     const SizedBox(width: 12.0),
            //     Expanded(
            //       child: Text(
            //         'Photo Guidelines',
            //         style: TextStyle(
            //           color: Colors.orange.shade800,
            //           fontSize: 16.0,
            //           fontWeight: FontWeight.bold,
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            Text(
              AppLocalizations.of(context).dosanddontsforuploadingphotos ??
                  'Dos and Don\'ts for uploading photos',
              style: TextStyle(
                color: Colors.orange.shade700,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  debugPrint('Dos and Donts popup tapped');
                  showDialog(
                    context: context,
                    builder: (context) {
                      return const DonsAndDontsImagePopUp();
                    },
                  );
                },
                borderRadius: BorderRadius.circular(12.0),
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: Colors.orange.shade300,
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.checklist_rounded,
                        color: Colors.orange.shade600,
                        size: 24.0,
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context).clickhere ??
                              'Dos and Don\'ts for uploading photos',
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.orange.shade600,
                        size: 16.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            Text(
              AppLocalizations.of(context)
                      .youneedtouploadphotowithinsizejpegjpgandpngonlyallowed ??
                  'You need to upload photo within size. JPEG, JPG and PNG only allowed',
              style: TextStyle(
                color: Colors.orange.shade600,
                fontSize: 12.0,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  File? userPhoto1;
  File? userPhoto2;
  File? userPhoto3;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade50,
            Colors.white,
          ],
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditProfileSectionTitle0(
                  title: AppLocalizations.of(context).uploadeditphotos),
              // Header
              //  _buildHeader(),

              const SizedBox(height: 24.0),

              // Photo Grid
              Row(
                children: [
                  Expanded(
                    child: _buildPhotoContainer(
                      index: 0,
                      localPhoto: userPhoto1,
                      onAddPhoto: () {
                        if (imagesData.isEmpty) {
                          // Add new photo
                          pickImageFromGallery('new');
                        } else {
                          // Edit existing photo
                          editAction(0);
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: _buildPhotoContainer(
                      index: 1,
                      localPhoto: userPhoto2,
                      onAddPhoto: () {
                        if (int.parse(
                                PPSingletonClass().loggedInUser?.memberStatus ??
                                    '0') >
                            0) {
                          if (imagesData.length < 2) {
                            pickImageFromGallery('new');
                          } else {
                            editAction(1);
                          }
                        } else {
                          // Show premium feature dialog
                          _showPremiumFeatureDialog();
                        }
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16.0),

              // Third photo (centered)
              Center(
                child: _buildPhotoContainer(
                  index: 2,
                  localPhoto: userPhoto3,
                  onAddPhoto: () {
                    if (int.parse(
                            PPSingletonClass().loggedInUser?.memberStatus ??
                                '0') >
                        0) {
                      if (imagesData.length < 3) {
                        pickImageFromGallery('new');
                      } else {
                        editAction(2);
                      }
                    } else {
                      // Show premium feature dialog
                      _showPremiumFeatureDialog();
                    }
                  },
                ),
              ),

              const SizedBox(height: 24.0),

              // Dos and Don'ts Section
              _buildDosAndDontsSection(),

              const SizedBox(height: 16.0),

              // Other ways to upload
              otherWaysToUpload(context),
            ],
          ),
        ),
      ),
    );
  }

  void _showPremiumFeatureDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        title: Row(
          children: [
            Icon(
              Icons.star_rounded,
              color: Colors.amber.shade600,
              size: 28.0,
            ),
            const SizedBox(width: 8.0),
            const Text('Premium Feature'),
          ],
        ),
        content: const Text(
          'This feature is available for premium members only. Upgrade your membership to upload multiple photos.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushNamed(
                AppRoutes().packages,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber.shade600,
              foregroundColor: Colors.white,
            ),
            child: const Text('Upgrade'),
          ),
        ],
      ),
    );
  }

  // All existing methods remain the same...
  Future<void> authenticateUser() async {
    var params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getloginReOpen,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      LoginResponseModel successResponse = LoginResponseModel.fromJson(
        jsonDecode(responseBody),
      );

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Authentication Success');

        if (successResponse.data?.last != null) {
          UserModel userData = successResponse.data!.last;

          PPSingletonClass.instance.loggedInUser = userData;

          var storageService = SecureStorageService();
          storageService.saveValueForKey(userInfo, jsonEncode(userData));

          Provider.of<HomeScreenProvider>(context, listen: false)
              .updateUserProfilePhoto(userData);

          EasyLoading.dismiss();
        } else {
          EasyLoading.dismiss();
          EasyLoading.showError("No Data");
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  XFile? _pickedFile;
  final ImagePicker picker = ImagePicker();

  void pickImageFromGallery(String photoId) async {
    debugPrint('AddPhotoPlaceHolderState pick Image from gallery');
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint('Selected Image name ${image?.name} Path ${image?.path}');
    _pickedFile = image;
    _cropImage(photoId);
  }

  CroppedFile? _croppedFile;

  Future<void> _cropImage(String photoID) async {
    if (_pickedFile != null) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _pickedFile!.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(
              width: 520,
              height: 520,
            ),
            zoomable: true,
          ),
        ],
      );
      if (croppedFile != null) {
        _croppedFile = croppedFile;
        if (_croppedFile != null) {
          final bytes = File(_croppedFile!.path).readAsBytesSync();
          String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

          if (photoID == 'new') {
            uploadImageToServer(
              bpid: PPSingletonClass.instance.loggedInUser?.profileId ?? '',
              userPhoto: File(_croppedFile!.path),
            );
          } else {
            updateUserPhoto(photoID, base64Image);
          }
        }
      }
    }
  }

  void getProfilePhotos(String imageId) async {
    var params = {
      "img": imageId,
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    userPhoto1 = null;
    userPhoto2 = null;
    userPhoto3 = null;

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getimagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        imagesData = successResponse.data ?? [];
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> updateUserPhoto(String photoId, String newImageBase64) async {
    var params = {
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
      "img": 1,
      "photo_id": photoId,
      'id_type': '0',
      "image": newImageBase64
    };

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.updatephotoapp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {});
        }

        getProfilePhotos('1');
        authenticateUser();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void uploadImageToServer({
    required String bpid,
    required File userPhoto,
  }) async {
    final ApiService apiService = ApiService();
    EasyLoading.show();
    final bytes = File(userPhoto.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";

    var params = {
      "image": base64Image,
      "img": '1',
      'id_type': '0',
      'profile_id': bpid,
      "lang": ApiConstants.languageId,
    };
    userPhoto1 = null;
    userPhoto2 = null;
    userPhoto3 = null;

    debugPrint(' bpid $bpid');
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.imageuploadApp,
        {"type": "", "Authkey": "", "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
          'Success Response ${successResponse.data?.first.prPhotoPath ?? ''}',
        );
        if (successResponse.data?.first.upload == '1') {
          getProfilePhotos('1');
          authenticateUser();
        } else {
          EasyLoading.showInfo(successResponse.data?.first.prMessage ?? '');
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> deleteUserPhoto(String photoId) async {
    var params = {
      "photo_id": photoId,
      "lang": ApiConstants.languageId,
      "img": 1,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.deletephoto,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {});
        }

        getProfilePhotos('1');
        authenticateUser();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> setDefaultUserPhoto(String photoId) async {
    var params = {
      "photo_id": photoId,
      "lang": ApiConstants.languageId,
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      Response baseResponse = await apiService.post(
        ApiConstants.setdefault,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (mounted) {
          setState(() {});
        }

        authenticateUser();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void setDefaultAction(int index) {
    debugPrint('setDefaultAction');
    UploadImagesData userPhoto = imagesData[index];
    setDefaultUserPhoto(userPhoto.prPhotoId ?? '');
  }

  void editAction(int index) {
    debugPrint('editAction');
    UploadImagesData userPhoto = imagesData[index];
    if ((userPhoto.prPhotoId ?? '').length > 4) {
      pickImageFromGallery(userPhoto.prPhotoId ?? '');
    }
  }

  void deleteAction(int index) {
    debugPrint('deleteAction');
    UploadImagesData userPhoto = imagesData[index];
    deleteUserPhoto(userPhoto.prPhotoId ?? '');
  }
}

class UploadEditIDProofSection extends StatefulWidget {
  const UploadEditIDProofSection({super.key});

  @override
  State<UploadEditIDProofSection> createState() =>
      _UploadEditIDProofSectionState();
}

class _UploadEditIDProofSectionState extends State<UploadEditIDProofSection>
    with TickerProviderStateMixin {
  List<UploadImagesData> imagesData = [];
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIdProofsPhotos();
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // Beautiful header widget
  Widget _buildHeader() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.indigo.shade400,
                  Colors.indigo.shade600,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo.withValues(alpha: .3),
                  blurRadius: 12.0,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.badge_rounded,
                  color: Colors.white,
                  size: 48.0,
                ),
                const SizedBox(height: 16.0),
                Text(
                  AppLocalizations.of(context).uploadeditidproof ??
                      'Upload & Edit ID Proof',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Enhanced photo container widget
  Widget _buildIDProofContainer({
    required int index,
    required File? localPhoto,
    required VoidCallback onAddPhoto,
    required String label,
  }) {
    final bool hasNetworkImage =
        index < imagesData.length && imagesData[index].idpIdproofPath != null;
    final bool hasLocalImage = localPhoto != null;
    final bool isEmpty = !hasNetworkImage && !hasLocalImage;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(0, 0.1 * (index + 1)),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: _animationController,
              curve: Interval(
                0.1 * index,
                0.1 * index + 0.6,
                curve: Curves.easeOutCubic,
              ),
            )),
            child: Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .1),
                    blurRadius: 12.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.42,
                  height: MediaQuery.of(context).size.width * 0.42,
                  decoration: BoxDecoration(
                    gradient: isEmpty
                        ? LinearGradient(
                            colors: [
                              Colors.grey.shade100,
                              Colors.grey.shade200,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    border: isEmpty
                        ? Border.all(
                            color: Colors.grey.shade300,
                            width: 2.0,
                            style: BorderStyle.solid,
                          )
                        : null,
                  ),
                  child: isEmpty
                      ? _buildAddIDProofPlaceholder(onAddPhoto, index, label)
                      : Stack(
                          children: [
                            // Photo Display
                            Positioned.fill(
                              child: hasLocalImage
                                  ? Image.file(
                                      localPhoto,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.network(
                                      imagesData[index].idpIdproofPath!,
                                      fit: BoxFit.cover,
                                      headers: {
                                        "referer": ApiConstants.referVal
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        debugPrint(
                                            'Error in loading image $error');
                                        return Container(
                                          color: Colors.grey.shade200,
                                          child: const Center(
                                            child: Icon(
                                              Icons.error_outline,
                                              color: Colors.grey,
                                              size: 48.0,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                            // Gradient Overlay
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: .3),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Action Menu
                            if (PPSingletonClass
                                    .instance.loggedInUser!.isIdProofVerified !=
                                "Y")
                              Positioned(
                                top: 8.0,
                                right: 8.0,
                                child: _buildActionMenu(index),
                              ),
                            // Label Badge
                            Positioned(
                              bottom: 8.0,
                              left: 8.0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 4.0,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: .6),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Text(
                                  label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced add photo placeholder
  Widget _buildAddIDProofPlaceholder(
      VoidCallback onTap, int index, String label) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: index == 0 ? _pulseAnimation.value : 1.0,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.indigo.shade50,
                      Colors.indigo.shade100,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.indigo.shade200,
                    width: 2.0,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.indigo.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add_a_photo_rounded,
                        color: Colors.indigo.shade600,
                        size: 32.0,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Text(
                      'Add $label',
                      style: TextStyle(
                        color: Colors.indigo.shade700,
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced action menu
  Widget _buildActionMenu(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: PopupMenuButton<String>(
        icon: Container(
          child: Icon(
            Icons.more_vert_rounded,
            color: Colors.grey.shade700,
            size: 20.0,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 8.0,
        itemBuilder: (context) => [
          _buildPopupMenuItem(
            'Edit',
            Icons.edit_rounded,
            Colors.blue,
            AppLocalizations.of(context).edit ?? 'Edit',
          ),
          _buildPopupMenuItem(
            'Delete',
            Icons.delete_rounded,
            Colors.red,
            AppLocalizations.of(context).delete ?? 'Delete',
          ),
        ],
        onSelected: (value) {
          switch (value) {
            case 'Edit':
              editAction(index);
              break;
            case 'Delete':
              deleteAction(index);
              break;
          }
        },
      ),
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
    String value,
    IconData icon,
    Color color,
    String text,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: SizedBox(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                color: color.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(2.0),
              ),
              child: Icon(
                icon,
                color: color,
                size: 14.0,
              ),
            ),
            const SizedBox(width: 5.0),
            Text(
              text,
              style: TextStyle(
                color: Colors.grey.shade800,
                fontSize: 11.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Enhanced dos and don'ts section
  Widget _buildDosAndDontsSection() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.orange.shade50,
              Colors.orange.shade100,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: Colors.orange.shade200,
            width: 1.0,
          ),
        ),
        child: Column(
          children: [
            Text(
              AppLocalizations.of(context).dosanddontsforuploadingdocuments ??
                  'Dos and Don\'ts for uploading documents',
              style: TextStyle(
                color: Colors.orange.shade700,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16.0),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  debugPrint('Dos and Donts popup tapped');
                  showDialog(
                    context: context,
                    builder: (context) {
                      return const DonsAndDontsIDProofPopUp();
                    },
                  );
                },
                borderRadius: BorderRadius.circular(12.0),
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: Colors.orange.shade300,
                      width: 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.checklist_rounded,
                        color: Colors.orange.shade600,
                        size: 24.0,
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context).clickhere ??
                              'Click here for guidelines',
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.orange.shade600,
                        size: 16.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12.0),
            Text(
              AppLocalizations.of(context)
                      .noteoncethedocumentisverifiedbyourteamyoucannotdeleteyourdocument ??
                  'Note: Once the document is verified by our team, you cannot delete your document',
              style: TextStyle(
                color: Colors.orange.shade600,
                fontSize: 12.0,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  File? _idProofFront;
  File? _idProofBack;
  final idProof1NumberController = TextEditingController();
  final idProof2NumberController = TextEditingController();
  String maskedAadharNumber = '';
  String? selectedIdProofType;
  List<String> idProofTypessList = [];
  List<IDProofModel> idProofTypess = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade50,
            Colors.white,
          ],
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditProfileSectionTitle0(
                  title: AppLocalizations.of(context).uploadeditidproof),
              // Header
              //  _buildHeader(),
              const SizedBox(height: 13.0),
              Center(
                child: Text(
                  '${AppLocalizations.of(context).idprooftype}-1',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 13.0),
              // Aadhar Section
              if (maskedAadharNumber.length > 5)
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.green.shade50,
                            Colors.green.shade100,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: Colors.green.shade200,
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.verified_user_rounded,
                            color: Colors.green.shade600,
                            size: 32.0,
                          ),
                          const SizedBox(height: 12.0),
                          Text(
                            '${AppLocalizations.of(context).aadharnumber}*',
                            style: TextStyle(
                              color: Colors.green.shade800,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: Colors.green.shade300,
                                width: 1.0,
                              ),
                            ),
                            child: Text(
                              maskedAadharNumber,
                              style: TextStyle(
                                color: Colors.green.shade700,
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.shade50,
                          Colors.blue.shade100,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: Colors.blue.shade200,
                        width: 1.0,
                      ),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => openHyperVergeLink(),
                        borderRadius: BorderRadius.circular(12.0),
                        child: Container(
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Colors.blue.shade300,
                              width: 1.0,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.fingerprint_rounded,
                                color: Colors.blue.shade600,
                                size: 32.0,
                              ),
                              const SizedBox(width: 16.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'DigiLocker Verification',
                                      style: TextStyle(
                                        color: Colors.blue.shade800,
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      AppLocalizations.of(context)
                                              .clickheretoverifyyouraadharthroughdigilocker ??
                                          'Click here to verify your Aadhar through DigiLocker',
                                      style: TextStyle(
                                        color: Colors.blue.shade600,
                                        fontSize: 12.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: Colors.blue.shade600,
                                size: 16.0,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 13.0),
              Center(
                child: Text(
                  '${AppLocalizations.of(context).idprooftype}-2',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              // ID Proof Type Selection
              if (idProofTypessList.isNotEmpty)
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: .05),
                          blurRadius: 8.0,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: StringsDropDownWidget(
                      selectedValue: selectedIdProofType,
                      titleLabel:
                          '${AppLocalizations.of(context).bride} / ${AppLocalizations.of(context).groom} ${AppLocalizations.of(context).idproof}',
                      valuesList: idProofTypessList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedIdProofType = newValue!;
                        });
                      },
                    ),
                  ),
                ),

              const SizedBox(height: 24.0),

              // Photo Grid
              if ((selectedIdProofType ?? '').length > 2)
                Row(
                  children: [
                    Expanded(
                      child: _buildIDProofContainer(
                        index: 0,
                        localPhoto: _idProofFront,
                        label: 'Front',
                        onAddPhoto: () {
                          if (imagesData.isEmpty) {
                            pickImageFromGallery(
                              bpid:
                                  PPSingletonClass().loggedInUser?.profileId ??
                                      '',
                              isIDFront: true,
                              idType: selectedIdProofType ?? '',
                              photoId: '',
                            );
                          } else {
                            editAction(0);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: _buildIDProofContainer(
                        index: 1,
                        localPhoto: _idProofBack,
                        label: 'Back',
                        onAddPhoto: () {
                          if (imagesData.length < 2) {
                            pickImageFromGallery(
                              bpid:
                                  PPSingletonClass().loggedInUser?.profileId ??
                                      '',
                              isIDFront: false,
                              idType: selectedIdProofType ?? '',
                              photoId: '',
                            );
                          } else {
                            editAction(1);
                          }
                        },
                      ),
                    ),
                  ],
                )
              else
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(32.0),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: Colors.grey.shade200,
                        width: 1.0,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: Colors.grey.shade400,
                            size: 48.0,
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            AppLocalizations.of(context)
                                    .pleaseselectidprooftypetouploadit ??
                                'Please select ID proof type to upload it',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 16.0,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 24.0),

              // Dos and Don'ts Section
              _buildDosAndDontsSection(),

              const SizedBox(height: 16.0),

              // Other ways to upload
              otherWaysToUpload(context),
            ],
          ),
        ),
      ),
    );
  }

  // All existing methods remain the same...
  void editAction(int index) {
    debugPrint('editAction');
    if (index < imagesData.length) {
      UploadImagesData userPhoto = imagesData[index];
      pickImageFromGallery(
        bpid: PPSingletonClass().loggedInUser?.profileId ?? '',
        isIDFront: index == 0,
        idType: selectedIdProofType ?? '',
        photoId: userPhoto.prPhotoId ?? '',
      );
    }
  }

  void deleteAction(int index) {
    debugPrint('deleteAction');
    UploadImagesData userPhoto = imagesData[index];
    deleteIDProofPhotos(userPhoto.prPhotoId ?? '');
  }

  // Keep all your existing API methods here...
  XFile? _pickedFile;
  final ImagePicker picker = ImagePicker();

  void pickImageFromGallery({
    required String bpid,
    required String photoId,
    required bool isIDFront,
    required String idType,
  }) async {
    debugPrint('AddPhotoPlaceHolderState pick Image from gallery');
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint('Selected Image name ${image?.name} Path ${image?.path}');
    _pickedFile = image;
    _cropImage(
      bpid: bpid,
      photoId: photoId,
      isIDFront: isIDFront,
      idType: idType,
    );
  }

  CroppedFile? _croppedFile;

  Future<void> _cropImage({
    required String bpid,
    required String photoId,
    required bool isIDFront,
    required String idType,
  }) async {
    if (_pickedFile != null) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _pickedFile!.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(
              width: 520,
              height: 520,
            ),
            zoomable: true,
          ),
        ],
      );
      if (croppedFile != null) {
        _croppedFile = croppedFile;
        if (_croppedFile != null) {
          final bytes = File(_croppedFile!.path).readAsBytesSync();
          String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
          if (photoId.isEmpty) {
            uploadImageToServer(
              bpid: bpid,
              photo: File(_croppedFile!.path),
              isIDFront: isIDFront,
              idType: idType,
            );
          } else {
            updateIDProofPhotos(
              bpid: bpid,
              base64Image: base64Image,
              photoId: photoId,
              isIDFront: isIDFront,
              idType: idType,
            );
          }
        }
      }
    }
  }

  String getIdProofId(String idname) {
    for (var idproof in idProofTypess) {
      if (idproof.idmstName == idname) {
        return idproof.idmstId ?? '';
      }
    }
    return '';
  }

  void getIdProofsPhotos() async {
    var params = {
      "img": '5',
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    _idProofFront = null;
    _idProofBack = null;
    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getimagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        imagesData = [];
        imagesData = successResponse.data ?? [];
        getIDProofsList();
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getIDProofsList() async {
    var params = {
      "MEMID": PPSingletonClass.instance.loggedInUser!.registerId!,
      "PROFID": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": PPSingletonClass.instance.userLanguageCode == 'en' ? 'eng' : 'tel'
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getidprooflistApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetIdProofListResponseModel successResponse =
          GetIdProofListResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        List<IDProofModel> listOfDocs = successResponse.data ?? [];
        if (listOfDocs.isNotEmpty) {
          idProofTypess = listOfDocs;
          idProofTypessList =
              listOfDocs.map((product) => product.idmstName ?? '').toList();
          selectedIdProofType = idProofTypessList.first;
          if (imagesData.isNotEmpty) {
            String idprooftype = imagesData.first.idpIdproofType ?? '';
            IDProofModel sIdProofType = idProofTypess.firstWhereOrNull(
                    (element) => element.idmstId == idprooftype) ??
                idProofTypess.first;
            selectedIdProofType = sIdProofType.idmstName;
          }
          if (mounted) {
            setState(() {});
          }
          getExistingAadharDetails();
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> getExistingAadharDetails() async {
    var params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getaadhardetails,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetAadharDetailsResponseModel successResponse =
          GetAadharDetailsResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.data?.isNotEmpty ?? false) {
          AadharData? aadharData = successResponse.data?.first;
          maskedAadharNumber = aadharData?.hypaadharno ?? '';
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void uploadImageToServer({
    required String bpid,
    required File photo,
    required bool isIDFront,
    required String idType,
  }) async {
    final ApiService apiService = ApiService();
    final bytes = File(photo.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
    var params = {
      "img": isIDFront ? '5' : '6',
      'profile_id': bpid,
      'id_type': idType,
      "lang": ApiConstants.languageId,
      "image": base64Image,
    };
    debugPrint(
        'Params for Upload Image are isIDFront $isIDFront profile_id $bpid id_type $idType');
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.imageuploadApp,
        {"type": "", "Authkey": "", "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
          'Success Response ${successResponse.data?.first.idpIdproofPath ?? ''}',
        );
        if (successResponse.data?.first.upload == '1') {
          getIdProofsPhotos();
        } else {
          EasyLoading.showInfo(successResponse.data?.first.prMessage ?? '');
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> deleteIDProofPhotos(String proofid) async {
    var params = {
      "photo_id": proofid,
      "lang": ApiConstants.languageId,
      "img": 5,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.deletephoto,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getIdProofsPhotos();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> updateIDProofPhotos({
    required String bpid,
    required String base64Image,
    required String photoId,
    required bool isIDFront,
    required String idType,
  }) async {
    var params = {
      "photo_id": photoId,
      "image": base64Image,
      "img": isIDFront ? '5' : '6',
      'profile_id': bpid,
      'id_type': idType,
      "lang": ApiConstants.languageId,
    };
    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.updatephotoapp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getIdProofsPhotos();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void openHyperVergeLink() async {
    var hyperKycConfig = HyperKycConfig.fromAppIdAppKey(
      appId: '1j6dob',
      appKey: '3nzs1jlr91svdsy4c9ol',
      workflowId: 'standalone_digilocker',
      transactionId: const Uuid().v1(),
    );

    HyperKycResult hyperKycResult = await HyperKyc.launch(
      hyperKycConfig: hyperKycConfig,
    );

    debugPrint('hyperKycResult $hyperKycResult ${hyperKycResult.details}');
    String? status = hyperKycResult.status?.value;
    switch (status) {
      case 'auto_approved':
        debugPrint('workflow successful - auto approved');
        setState(() {
          maskedAadharNumber =
              hyperKycResult.details?['digilocker_maskedAadhaarNumber'];
        });
        updateHyperKycResultsToApi(
          hypprofid: PPSingletonClass.instance.loggedInUser?.profileId ?? '',
          hypregid: PPSingletonClass.instance.loggedInUser?.registerId ?? '',
          hyperKycResult: hyperKycResult,
        );
        break;
      case 'auto_declined':
        debugPrint('workflow successful - auto declined');
        EasyLoading.showError('Digiloker KYC Status: auto_declined');
        break;
      case 'needs_review':
        debugPrint('workflow successful - needs review');
        EasyLoading.showError('Digiloker KYC Status: needs_review');
        break;
      case 'error':
        debugPrint('failure');
        EasyLoading.showError('Digiloker KYC Status: failure');
        break;
      case 'user_cancelled':
        debugPrint('user cancelled');
        EasyLoading.showError('Digiloker KYC Status: user cancelled');
        break;
      default:
        debugPrint('contact HyperVerge for more details');
        EasyLoading.showError('Digiloker KYC Status: contact HyperVerge');
        break;
    }
  }

  Future<void> updateHyperKycResultsToApi({
    required String hypprofid,
    required String hypregid,
    required HyperKycResult hyperKycResult,
  }) async {
    var params = {
      "hypprofid": hypprofid,
      "hypregid": hypregid,
      "hypaadharno": hyperKycResult.details!['digilocker_maskedAadhaarNumber'],
      "hypname": hyperKycResult.details!['digilocker_name'],
      "hypaddress": hyperKycResult.details!['digilocker_address'],
      "hypcity": hyperKycResult.details!['digilocker_city'],
      "hypdistrict": hyperKycResult.details!['digilocker_district'],
      "hypstate": hyperKycResult.details!['digilocker_state'],
      "hypcountry": hyperKycResult.details!['digilocker_country'],
      "hypgender": hyperKycResult.details!['digilocker_gender'],
      "hypdob": hyperKycResult.details!['digilocker_maskedAadhaarNumber'],
      "hypimgpath": hyperKycResult.details!['digilocker_dob'],
      "lang": ApiConstants.languageId,
    };
    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.inserthypdata,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getIdProofsPhotos();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }
}

class UploadEditHoroscopeSection extends StatefulWidget {
  const UploadEditHoroscopeSection({super.key});

  @override
  State<UploadEditHoroscopeSection> createState() =>
      _UploadEditHoroscopeSectionState();
}

class _UploadEditHoroscopeSectionState extends State<UploadEditHoroscopeSection>
    with TickerProviderStateMixin {
  List<UploadImagesData> imagesData = [];
  late AnimationController _animationController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      getHoroscopePhotos();
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  // Enhanced photo container widget
  Widget _buildHoroscopeContainer({
    required File? localPhoto,
    required VoidCallback onAddPhoto,
  }) {
    final bool hasNetworkImage =
        imagesData.isNotEmpty && imagesData[0].horopath != null;
    final bool hasLocalImage = localPhoto != null;
    final bool isEmpty = !hasNetworkImage && !hasLocalImage;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .1),
                    blurRadius: 12.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.6,
                  height: MediaQuery.of(context).size.width * 0.6,
                  decoration: BoxDecoration(
                    gradient: isEmpty
                        ? LinearGradient(
                            colors: [
                              Colors.grey.shade100,
                              Colors.grey.shade200,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    border: isEmpty
                        ? Border.all(
                            color: Colors.grey.shade300,
                            width: 2.0,
                            style: BorderStyle.solid,
                          )
                        : null,
                  ),
                  child: isEmpty
                      ? _buildAddHoroscopePlaceholder(onAddPhoto)
                      : Stack(
                          children: [
                            // Photo Display
                            Positioned.fill(
                              child: hasLocalImage
                                  ? Image.file(
                                      localPhoto,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.network(
                                      imagesData[0].horopath!,
                                      fit: BoxFit.cover,
                                      headers: {
                                        "referer": ApiConstants.referVal
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        debugPrint(
                                            'Error in loading image $error');
                                        return Container(
                                          color: Colors.grey.shade200,
                                          child: const Center(
                                            child: Icon(
                                              Icons.error_outline,
                                              color: Colors.grey,
                                              size: 48.0,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                            ),
                            // Gradient Overlay
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: .3),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Action Menu
                            Positioned(
                              top: 8.0,
                              right: 8.0,
                              child: _buildActionMenu(),
                            ),
                            // Horoscope Badge
                            Positioned(
                              bottom: 8.0,
                              left: 8.0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 4.0,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: .6),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Text(
                                  AppLocalizations.of(context).horoscope,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced add photo placeholder
  Widget _buildAddHoroscopePlaceholder(VoidCallback onTap) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(16.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.purple.shade50,
                      Colors.purple.shade100,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.purple.shade200,
                    width: 2.0,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.purple.shade600,
                        size: 40.0,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      AppLocalizations.of(context).horoscope,
                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8.0),
                    // Text(
                    //   'Upload your horoscope chart',
                    //   style: TextStyle(
                    //     color: Colors.purple.shade500,
                    //     fontSize: 12.0,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    //   textAlign: TextAlign.center,
                    // ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Enhanced action menu
  Widget _buildActionMenu() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: PopupMenuButton<String>(
        icon: Container(
          child: Icon(
            Icons.more_vert_rounded,
            color: Colors.grey.shade700,
            size: 20.0,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 8.0,
        itemBuilder: (context) => [
          _buildPopupMenuItem(
            'Edit',
            Icons.edit_rounded,
            Colors.blue,
            AppLocalizations.of(context).edit ?? 'Edit',
          ),
          _buildPopupMenuItem(
            'Delete',
            Icons.delete_rounded,
            Colors.red,
            AppLocalizations.of(context).delete ?? 'Delete',
          ),
        ],
        onSelected: (value) {
          switch (value) {
            case 'Edit':
              editAction();
              break;
            case 'Delete':
              deleteAction(0);
              break;
          }
        },
      ),
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
    String value,
    IconData icon,
    Color color,
    String text,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: SizedBox(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                color: color.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(2.0),
              ),
              child: Icon(
                icon,
                color: color,
                size: 14.0,
              ),
            ),
            const SizedBox(width: 5.0),
            Text(
              text,
              style: TextStyle(
                color: Colors.grey.shade800,
                fontSize: 11.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Enhanced info section
  Widget _buildInfoSection() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade50,
              Colors.blue.shade100,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: Colors.blue.shade200,
            width: 1.0,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade200,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Icon(
                    Icons.info_outline_rounded,
                    color: Colors.blue.shade700,
                    size: 20.0,
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Text(
                    'Horoscope Guidelines',
                    style: TextStyle(
                      color: Colors.blue.shade800,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Text(
              AppLocalizations.of(context)
                      .youneedtouploadphotowithinsizejpegjpgandpngonlyallowed ??
                  'You need to upload photo within size. JPEG, JPG and PNG only allowed',
              style: TextStyle(
                color: Colors.blue.shade600,
                fontSize: 12.0,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  File? _horoscopePhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey.shade50,
            Colors.white,
          ],
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EditProfileSectionTitle0(
                  title: AppLocalizations.of(context).uploadedithoroscope),
              // Header
              //  _buildHeader(),
              // const SizedBox(height: 24.0),

              // Horoscope Container
              Center(
                child: _buildHoroscopeContainer(
                  localPhoto: _horoscopePhoto,
                  onAddPhoto: () {
                    if (imagesData.isEmpty) {
                      pickImageFromGallery(photoId: '');
                    } else {
                      editAction();
                    }
                  },
                ),
              ),

              const SizedBox(height: 24.0),

              // Info Section
              _buildInfoSection(),

              const SizedBox(height: 16.0),

              // Other ways to upload
              otherWaysToUpload(context),
            ],
          ),
        ),
      ),
    );
  }

  // All existing methods remain the same...
  void editAction() {
    debugPrint('editAction');
    if (imagesData.isNotEmpty) {
      UploadImagesData userPhoto = imagesData[0];
      pickImageFromGallery(photoId: userPhoto.prPhotoId ?? '');
    }
  }

  void deleteAction(int index) {
    debugPrint('deleteAction');
    UploadImagesData userPhoto = imagesData[index];
    deleteHoroscopePhoto(userPhoto.prPhotoId ?? '');
  }

  XFile? _pickedFile;
  final ImagePicker picker = ImagePicker();

  void pickImageFromGallery({required String photoId}) async {
    debugPrint('AddPhotoPlaceHolderState pick Image from gallery');
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    debugPrint('Selected Image name ${image?.name} Path ${image?.path}');
    _pickedFile = image;
    _cropImage(photoId: photoId);
  }

  CroppedFile? _croppedFile;

  Future<void> _cropImage({required String photoId}) async {
    if (_pickedFile != null) {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: _pickedFile!.path,
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            title: 'Cropper',
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(
              width: 520,
              height: 520,
            ),
            zoomable: true,
          ),
        ],
      );
      if (croppedFile != null) {
        _croppedFile = croppedFile;
        if (_croppedFile != null) {
          // Immediately update UI with the local file
          setState(() {
            _horoscopePhoto = File(_croppedFile!.path);
          });

          final bytes = File(_croppedFile!.path).readAsBytesSync();
          String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
          if (photoId.isEmpty) {
            uploadImageToServer(
              bpid: PPSingletonClass().loggedInUser?.profileId ?? '',
              photo: File(_croppedFile!.path),
            );
          } else {
            updateHoroscopePhoto(
              base64Image: base64Image,
              photoId: photoId,
            );
          }
        }
      }
    }
  }

  Future<void> deleteHoroscopePhoto(String photoId) async {
    var params = {
      "photo_id": photoId,
      "lang": ApiConstants.languageId,
      "img": '4',
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.deletephoto,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getHoroscopePhotos();
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Future<void> updateHoroscopePhoto({
    required String base64Image,
    required String photoId,
  }) async {
    var params = {
      "photo_id": photoId,
      "image": base64Image,
      "img": '4',
      'id_type': '0',
      "lang": ApiConstants.languageId,
    };
    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.updatephotoapp,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SuccessMessageResponseModel successResponse =
          SuccessMessageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        getHoroscopePhotos();

        // Set local file to display immediately
        if (_croppedFile != null) {
          setState(() {
            _horoscopePhoto = File(_croppedFile!.path);
          });
        }
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void uploadImageToServer({
    required String bpid,
    required File photo,
  }) async {
    final ApiService apiService = ApiService();
    final bytes = File(photo.path).readAsBytesSync();
    String base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
    var params = {
      "image": base64Image,
      "img": '4',
      'profile_id': bpid,
      'id_type': '0',
      "lang": ApiConstants.languageId,
    };
    try {
      EasyLoading.show();
      Response baseResponse = await apiService.post(
        ApiConstants.imageuploadApp,
        {"type": "", "Authkey": "", "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
          'Success Response ${successResponse.data?.first.idpIdproofPath ?? ''}',
        );
        if (successResponse.data?.first.upload == '1') {
          setState(() {
            imagesData = successResponse.data ?? [];
            // Set local file to display immediately
            _horoscopePhoto = photo;
          });
          // Also fetch the latest data from server
          getHoroscopePhotos();
        } else {
          EasyLoading.showInfo(successResponse.data?.first.prMessage ?? '');
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void getHoroscopePhotos() async {
    var params = {
      "img": '4',
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);
    _horoscopePhoto = null;
    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getimagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        imagesData = [];
        imagesData = successResponse.data ?? [];
        if (mounted) {
          setState(() {});
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }
}
