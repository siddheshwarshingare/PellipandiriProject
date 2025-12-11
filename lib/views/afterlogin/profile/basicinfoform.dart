// ignore_for_file: use_build_context_synchronously

import 'dart:math';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:age_calculator/age_calculator.dart';
import 'package:intl/intl.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/updateregistrationresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/dateofbirthtextfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfieldsnew.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilesections.dart';
import 'package:pellipandiri/views/popups/updatemobilenumberpopup.dart';
import 'package:pellipandiri/views/sevenstepregistration/sevenstepregistrationscreen.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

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

class BasicInfoForm extends StatefulWidget {
  const BasicInfoForm({
    super.key,
  });

  @override
  State<BasicInfoForm> createState() => _BasicInfoFormState();
}

class _BasicInfoFormState extends State<BasicInfoForm> {
  final editProfileBasicInfoSectionForm = GlobalKey<FormState>();

  final nameController = TextEditingController();

  // final passwordController = TextEditingController();

  final dateOfBirthController = TextEditingController();

  final ageController = TextEditingController();

  final placeOfBirthController = TextEditingController();

  final timeOfBirthController = TextEditingController();

  final weightController = TextEditingController();

  final typeOfDisabilityController = TextEditingController();

  final healthInfoController = TextEditingController();

  // final knowLanguagesController = TextEditingController();

  String selectedHeightId = '';

  bool hidePassword = true;

  // MyDropDownItemModel selectedRegisteredBy = registerByList.first;

  late MyDropDownItemModel selectedRegisteredBy;
  List<MyDropDownItemModel> registerByList = [];
  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  String? currentLanguage; // Track the current language

  // MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;
  late MyDropDownItemModel selectedMaritalStatus;
  List<MyDropDownItemModel> maritalStatusList = [];

  final noOfChildrenController = TextEditingController();

  //Complexion
  // MyDropDownItemModel selectedComplexion = selfComplexionsList.first;
  late MyDropDownItemModel selectedComplexion;
  List<MyDropDownItemModel> selfComplexionsList = [];

  //Blood Group
  // MyDropDownItemModel selectedBloogGroup = bloodGroupsList.first;
  late MyDropDownItemModel selectedBloogGroup;
  List<MyDropDownItemModel> bloodGroupsList = [];

  //Body Type
  // MyDropDownItemModel selectedBodyType = selfBodyTypeList.first;
  late MyDropDownItemModel selectedBodyType;
  List<MyDropDownItemModel> selfBodyTypeList = [];

  //Physical Status*
  // MyDropDownItemModel selectedPhysicalStatus = physicalStatusList.first;
  late MyDropDownItemModel selectedPhysicalStatus;
  List<MyDropDownItemModel> physicalStatusList = [];
  List<String> selectedKnowLanguages = [];

  //Mother Tongue*
  LanguageModel selectedMotherTongueLang = motherTongueLanguagesList.first;

  int heightWidgetKey = Random().nextInt(1000) + 100;

  final ApiService apiService = ApiService();

  void loadUserSavedData() {
    final BasicInfo basicInfo =
        PPSingletonClass.instance.afterLoginHomeData!.basicInfo!;
    debugPrint(
      'Basic Info ==> ${basicInfo.toJson()}',
    );

    nameController.text = basicInfo.name ?? '';
    dateOfBirthController.text = basicInfo.dob ?? '';
    ageController.text = basicInfo.age ?? '';
    debugPrint(
      'Basic Info Time of Birth ==> ${basicInfo.tob} ${basicInfo.tob?.length}',
    );
    if (((basicInfo.tob ?? '').length) > 4) {
      DateTime birthTime = DateFormat('hh:mm:aa').parse(basicInfo.tob!);
      debugPrint(
        'birthTime ==> $birthTime hour ${birthTime.hour} minutes  ${birthTime.minute} seconds ${birthTime.second}',
      );
      String formattedTime = DateFormat('HH:mm aa').format(birthTime);
      debugPrint(
        'formattedTime ==> $formattedTime',
      );
      timeOfBirthController.text = formattedTime;
    }
    placeOfBirthController.text = basicInfo.placeofbirth ?? '';
    weightController.text = basicInfo.weight ?? '';
    typeOfDisabilityController.text = basicInfo.aboutphysicalstatus ?? '';
    healthInfoController.text = basicInfo.healthinfo ?? '';
    // selectedRegisteredBy = registerByList.contains(basicInfo.registeredby)
    //     ? basicInfo.registeredby
    //     : registerByList.first;
    selectedRegisteredBy = registerByList.firstWhereOrNull(
            (element) => element.value == basicInfo.registeredby) ??
        registerByList.first;
    selectedGender =
        (basicInfo.genderdet == 'M') ? gendersList.first : gendersList.last;
    selectedMaritalStatus = maritalStatusList.firstWhereOrNull(
            (element) => element.value == basicInfo.maritialstatusid) ??
        maritalStatusList.first;
    noOfChildrenController.text = basicInfo.childstatus ?? '';
    selectedComplexion = selfComplexionsList.firstWhereOrNull(
            (element) => element.value == basicInfo.complextion) ??
        selfComplexionsList.first;
    selectedBloogGroup = bloodGroupsList.firstWhereOrNull(
            (element) => element.value == basicInfo.bloodgroup) ??
        bloodGroupsList.first;
    selectedBodyType = selfBodyTypeList.firstWhereOrNull(
            (element) => element.value == basicInfo.bodytype) ??
        selfBodyTypeList.first;
    selectedPhysicalStatus = physicalStatusList.firstWhereOrNull(
            (element) => element.value == basicInfo.physicalstatus) ??
        physicalStatusList.first;
    debugPrint(
      'Basic Info heightId  ${basicInfo.heightId} ',
    );
    selectedHeightId = basicInfo.heightId ?? '';
    debugPrint(
      'Basic Info mothertongueId  ${basicInfo.mothertongueId} ',
    );
    selectedMotherTongueLang = motherTongueLanguagesList.firstWhereOrNull(
            (element) => element.langId == basicInfo.mothertongueId) ??
        motherTongueLanguagesList.first;

    selectedKnowLanguages = (basicInfo.canSpeakLanguage ?? '').split(',');
    debugPrint('canSpeakLangauesList ${selectedKnowLanguages.toString()}');
    debugPrint(
      'selected Known Languages List is $selectedKnowLanguages',
    );
    heightWidgetKey += 1;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        loadUserSavedData();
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

  void updateBasicInfoSubmit({
    required String userId,
    required String name,
    required String registerby,
    required String gender,
    required String placeofbirth,
    required String dayOfBirth,
    required String monthOfBirth,
    required String yearOfBirth,
    required String hourOfBirth,
    // required String age,
    required String minuteOfBirth,
    required String ampmOfBirth,
    required String complexion,
    required String height,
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
    // required String password,
  }) async {
    // "params": {
    //     "id": "583128",
    //     "name": "Praveen",
    //     "registerby": "Self",
    //     "gender": "M",
    //     "placeofbirth": "birth",
    //     "day": "22",
    //     "month": "3",
    //     "year": "1998",
    //     "hour": "13",
    //     "minute": "15",
    //     "second": "PM",
    //     "complexion": "Very Fair",
    //     "height": "3",
    //     "weight": "100",
    //     "maritalstatus": "1",
    //     "canspeak": "HINDI",
    //     "mothertongue": "61",
    //     "bloodgroup": "A-",
    //     "bodytype": "slim",
    //     "health_info": "normal",
    //     "physicalstatus": "N",
    //     "about_physical_status": "0",
    //     "no_of_child": ""
    // }

    var params = {
      "id": userId,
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
      "no_of_child": child,

      // "age": age,
      // "password": password,
      "lang": ApiConstants.languageId,
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatebasicinfo,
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
        EasyLoading.showSuccess(
          AppLocalizations.of(context).updatedsuccessfully,
          dismissOnTap: true,
        );
        debugPrint('Success Response');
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

  @override
  void initState() {
    super.initState();
    debugPrint('Basic Info form');
    // Future.delayed(const Duration(seconds: 0), () {
    //   loadUserSavedData();
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) => loadUserSavedData());
    updateGendersList('en');
    selectedGender = gendersList.first;
    updateRegisterList('en');
    selectedRegisteredBy = registerByList.first;
    complexlist('en');
    selectedComplexion = selfComplexionsList.first;
    bodytypeList('en');
    selectedBodyType = selfBodyTypeList.first;
    updateMaritalList('en');
    selectedMaritalStatus = maritalStatusList.first;
    updatePhysicaStatus('en');
    selectedPhysicalStatus = physicalStatusList.first;
    updateBloodList('en');
    selectedBloogGroup = bloodGroupsList.first;
    // languageUpdateList('en');
    // selectedMotherTongueLang = motherTongueLanguagesList.first;
    currentLanguage = 'en';
  }

  void updateBloodList(String lang) {
    bloodGroupsList = [
      MyDropDownItemModel(
        'A+',
        (lang == 'en') ? 'A+' : 'ఏ పాజిటివ్ (A+)',
      ),
      MyDropDownItemModel(
        'A-',
        (lang == 'en') ? 'A-' : 'ఏ నెగెటివ్ (A-)',
      ),
      MyDropDownItemModel(
        'B+',
        (lang == 'en') ? 'B+' : 'బీ పాజిటివ్ (B+)',
      ),
      MyDropDownItemModel(
        'B-',
        (lang == 'en') ? 'B-' : 'బీ నెగెటివ్ (B-)',
      ),
      MyDropDownItemModel(
        'AB+',
        (lang == 'en') ? 'AB+' : 'ఏబీ పాజిటివ్ (AB+)',
      ),
      MyDropDownItemModel(
        'AB-',
        (lang == 'en') ? 'AB-' : 'ఏబీ నెగెటివ్ (AB-)',
      ),
      MyDropDownItemModel(
        'O+',
        (lang == 'en') ? 'O+' : 'ఓ పాజిటివ్ (O+)',
      ),
      MyDropDownItemModel(
        'O+',
        (lang == 'en') ? 'O-' : 'ఓ నెగెటివ్ (O-)',
      ),
      MyDropDownItemModel(
        'O-',
        (lang == 'en') ? 'O-' : 'ఓ నెగెటివ్ (O-)',
      ),
      MyDropDownItemModel(
        'Don',
        (lang == 'en') ? '''Don't Know''' : 'తెలియదు',
      ),
    ];
    setState(() {
      selectedBloogGroup = bloodGroupsList.first;
    });
  }

  void updateGendersList(String lang) {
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

  void bodytypeList(String lang) {
    selfBodyTypeList = [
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
      MyDropDownItemModel(
        '',
        (lang == 'en') ? 'Any' : 'ఏదైనా',
      ),
    ];
    setState(() {
      selectedBodyType = selfBodyTypeList.first;
    });
  }

  void complexlist(String lang) {
    selfComplexionsList = [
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
    ];
    setState(() {
      selectedComplexion = selfComplexionsList.first;
    });
  }

  void updateRegisterList(String lang) {
    registerByList = [
      MyDropDownItemModel(
        'Self',
        (lang == 'en') ? 'Self' : 'వ్యక్తిగతం',
      ),
      MyDropDownItemModel(
        'Parents',
        (lang == 'en') ? 'Parents' : 'తల్లిదండ్రులు',
      ),
      MyDropDownItemModel(
        'Siblings',
        (lang == 'en') ? 'Siblings' : 'సోదరి / సోదరుడు',
      ),
      MyDropDownItemModel(
        'Relatives',
        (lang == 'en') ? 'Relatives' : 'బంధువులు',
      ),
      MyDropDownItemModel(
        'Friends',
        (lang == 'en') ? 'Friends' : 'స్నేహితులు',
      ),
      MyDropDownItemModel(
        'Offline',
        (lang == 'en') ? 'Offline' : 'ఆఫ్‌లైన్',
      ),
    ];
    setState(() {
      selectedRegisteredBy = registerByList.first;
    });
  }

  void updateMaritalList(String lang) {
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

  void updatePhysicaStatus(String lang) {
    physicalStatusList = [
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

  // void languageUpdateList(String lang) {
  //   motherTongueLanguagesList = [
  //     // {"lang_id": "63", "lang_name": "Urdu"},
  //     LanguageModel(
  //       langId: '15',
  //       langName: (lang == 'en') ? 'English' : 'ఇంగ్లీషు',
  //     ),
  //     // {"lang_id": "61", "lang_name": "Telugu"},
  //     LanguageModel(
  //       langId: '22',
  //       langName: (lang == 'en') ? 'Hindi' : 'హిందీ',
  //     ),
  //     LanguageModel(
  //       langId: '61',
  //       langName: (lang == 'te') ? 'తెలుగు' : 'Telugu',
  //     ),
  //     // {"lang_id": "22", "lang_name": "Hindi"},
  //     LanguageModel(
  //       langId: '63',
  //       langName: (lang == 'en') ? 'Urdu' : 'ఉర్దూ',
  //     ),
  //     // {"lang_id": "15", "lang_name": "English"},
  //     LanguageModel(
  //       langId: '99',
  //       langName: (lang == 'en') ? 'Others' : 'ఇతరులు',
  //     ),
  //     // {"lang_id": "73", "lang_name": "Others"},
  //   ];
  //   setState(() {
  //     selectedMotherTongueLang = motherTongueLanguagesList.first;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    debugPrint(
        "********************************************${PPSingletonClass.instance.userLanguageCode}");

    // Detect the current language from AppLocalizations
    String newLang = AppLocalizations.of(context).localeName;

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      updateGendersList(newLang);
      updateRegisterList(newLang);
      complexlist(newLang);
      bodytypeList(newLang);
      updateMaritalList(newLang);
      updatePhysicaStatus(newLang);
      updateBloodList(newLang);
      // languageUpdateList(newLang);

      currentLanguage = newLang;
    }

    return Form(
      key: editProfileBasicInfoSectionForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PPFormTextfield(
              type: PPFormTextFieldType.name,
              hintText: '${AppLocalizations.of(context).name} *',
              controller: nameController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
            ),

            const SizedBox(
              height: kDefaultPadding,
            ),
            // PPFormTextfield(
            //   type: PPFormTextFieldType.password,
            //   hintText: 'Password *',
            //   controller: passwordController,
            //   enableBorder: enabeldBorder,
            //   focusedBorder: focusedBorder,
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // debugPrint("object");
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  height: 60,
                  child: DropDownOption(
                    selectedValue: selectedRegisteredBy,
                    titleLabel:
                        '${AppLocalizations.of(context).registeredby} *',
                    valuesList: registerByList,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
                    onChanged: (MyDropDownItemModel newValue) {
                      setState(() {
                        selectedRegisteredBy = newValue;
                      });
                    },
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  height: 60,
                  child: AbsorbPointer(
                    absorbing: true,
                    child: DropDownOption(
                        titleLabel: '${AppLocalizations.of(context).gender} *',
                        selectedValue: selectedGender,
                        valuesList: gendersList,
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (MyDropDownItemModel newValue) {
                          selectedGender = newValue;
                        }),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            SizedBox(
              height: 60,
              child: DropDownOption(
                  titleLabel: '${AppLocalizations.of(context).maritalstatus}*',
                  selectedValue: selectedMaritalStatus,
                  valuesList: maritalStatusList,
                  errorMessage: AppLocalizations.of(context).pleaseselect,
                  onChanged: (MyDropDownItemModel newValue) {
                    selectedMaritalStatus = newValue;
                    setState(() {
                      debugPrint(
                          'selectedMaritalStatus $selectedMaritalStatus');
                    });
                  }),
            ),
            (selectedMaritalStatus == maritalStatusList.first)
                ? const SizedBox()
                : PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: '${AppLocalizations.of(context).noofchildren} *',
                    controller: noOfChildrenController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AbsorbPointer(
                  absorbing: true,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.45,
                    child: DateOfBirthField(
                      dOBController: dateOfBirthController,
                      hintText: '${AppLocalizations.of(context).dateofbirth} *',
                      enableBorder: enabeldBorder,
                      initialDateTime: DateTime((DateTime.now().year -
                              ((selectedGender == gendersList.first) ? 21 : 18))
                          .toInt()),
                      onEditingComplete: () {
                        debugPrint(
                          'Calculate Age onEditingComplete ${dateOfBirthController.text}',
                        );
                        if (dateOfBirthController.text.length > 3) {
                          DateTime birthday = DateFormat('dd-MMMM-' 'yyyy')
                              .parse(dateOfBirthController.text);

                          DateDuration duration;

                          // Find out your age as of today's date 2021-03-08
                          duration = AgeCalculator.age(birthday);
                          debugPrint(
                            'Your age is $duration',
                          );
                          ageController.text =
                              '${duration.years} ${AppLocalizations.of(context).yrs}';
                        }
                      },
                      onSaved: (newValue) {
                        debugPrint(
                          'Calculate Age onSaved $newValue',
                        );
                        if (dateOfBirthController.text.length > 3) {
                          DateTime birthday = DateFormat('dd-MMMM-' 'yyyy')
                              .parse(dateOfBirthController.text);

                          DateDuration duration;

                          // Find out your age as of today's date 2021-03-08
                          duration = AgeCalculator.age(birthday);
                          debugPrint(
                            'Your age is $duration',
                          );
                          ageController.text =
                              '${duration.years} ${AppLocalizations.of(context).yrs}';
                        }
                      },
                      focusedBorder: focusedBorder,
                      minAge: (selectedGender == gendersList.first) ? 21 : 18,
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: AppLocalizations.of(context).age,
                    controller: ageController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                    isReadOnly: true,
                    onTap: () {
                      debugPrint(
                        'Calculate Age based on dob  ${dateOfBirthController.text}',
                      );
                      if (dateOfBirthController.text.length > 3) {
                        DateTime birthday = DateFormat('dd-MMMM-' 'yyyy')
                            .parse(dateOfBirthController.text);

                        DateDuration duration;

                        // Find out your age as of today's date 2021-03-08
                        duration = AgeCalculator.age(birthday);
                        debugPrint(
                          'Your age is $duration',
                        );
                        ageController.text =
                            '${duration.years} ${AppLocalizations.of(context).yrs}';
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: '${AppLocalizations.of(context).placeofbirth}*',
                    controller: placeOfBirthController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    isReadOnly: true,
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
                      // if (pickedTime != null) {
                      //   debugPrint(
                      //       'Basic Info Form Time Of Birth ${pickedTime.format(context)}');
                      //   DateTime parsedTimenew = DateFormat('HH:mm')
                      //       .parse(pickedTime.format(context).toString());
                      //   debugPrint(
                      //       'Basic Info form parsedTimenew ${parsedTimenew.toString()}');
                      //   DateTime parsedTime = DateFormat("HH:mm a")
                      //       .parse(pickedTime.format(context).toString());
                      //   debugPrint(
                      //       'Basic Info form parsedTime ${parsedTime.toString()}');
                      //   String formattedTime =
                      //       DateFormat('HH:mm aa').format(parsedTime);
                      //   debugPrint(formattedTime); //output 14:59:00

                      //   setState(() {
                      //     timeOfBirthController.text =
                      //         formattedTime; //set the value of text field.
                      //   });
                      // } else {
                      //   debugPrint("Time is not selected");
                      // }
                      if (pickedTime != null) {
                        debugPrint(
                            'Basic Info Form Time Of Birth ${pickedTime.format(context)}');

                        // Parse the picked time into a DateTime object using j.m format
                        DateTime parsedTime =
                            DateFormat.jm().parse(pickedTime.format(context));
                        debugPrint(
                            'Parsed Time: $parsedTime'); // Example: 2024-11-25 14:59:00.000

                        // Format the parsed time to the desired format (12-hour format with AM/PM)
                        String formattedTime =
                            DateFormat('hh:mm aa').format(parsedTime);
                        debugPrint(
                            'Formatted Time: $formattedTime'); // Example: 02:59 PM

                        setState(() {
                          // Set the formatted time into the text field
                          timeOfBirthController.text = formattedTime;
                        });
                      } else {
                        debugPrint("Time is not selected");
                      }
                    },
                    hintText: '${AppLocalizations.of(context).timeofbirth}*',
                    controller: timeOfBirthController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            HeightDropDownNew(
              key: Key(heightWidgetKey.toString()),
              onChanged: (String newValue) {
                selectedHeightId = newValue;
              },
              selectedOptionId: selectedHeightId,
              placeholdertext: AppLocalizations.of(context).height,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).weight,
              controller: weightController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),

            //Complexion
            //Blood Group
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: DropDownOption(
                    selectedValue: selectedComplexion,
                    titleLabel: AppLocalizations.of(context).complexion,
                    valuesList: selfComplexionsList,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
                    onChanged: (MyDropDownItemModel newValue) {
                      setState(() {
                        selectedComplexion = newValue;
                      });
                    },
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: DropDownOption(
                    selectedValue: selectedBloogGroup,
                    titleLabel: AppLocalizations.of(context).bloodgroup,
                    valuesList: bloodGroupsList,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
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
              height: kDefaultPadding,
            ),
            //Body Type
            //Physical Status*
            DropDownOption(
              selectedValue: selectedBodyType,
              titleLabel: AppLocalizations.of(context).bodytype,
              valuesList: selfBodyTypeList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (MyDropDownItemModel newValue) {
                setState(() {
                  selectedBodyType = newValue;
                });
              },
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            DropDownOption(
              selectedValue: selectedPhysicalStatus,
              titleLabel: '${AppLocalizations.of(context).physicalstatus}*',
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
            //Type of Disability
            (selectedPhysicalStatus == physicalStatusList.last)
                ? PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    controller: typeOfDisabilityController,
                    hintText: AppLocalizations.of(context).typeofdisability,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                    isOptionalField: true,
                  )
                : const SizedBox.shrink(),
            const SizedBox(
              height: kDefaultPadding,
            ),
            // Health Info
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              controller: healthInfoController,
              hintText: AppLocalizations.of(context).healthinfo,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            //                 Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     SizedBox(
            //       width: MediaQuery.of(context).size.width * 0.5,
            //       child: PPFormTextfield(
            //         type: PPFormTextFieldType.custom,
            //         controller: typeOfDisabilityController,
            //         hintText: AppLocalizations.of(context).typeofdisability,
            //         enableBorder: enabeldBorder,
            //         focusedBorder: focusedBorder,
            //         isOptionalField: true,
            //       ),
            //     ),
            //     SizedBox(
            //       width: MediaQuery.of(context).size.width * 0.5,
            //       child: PPFormTextfield(
            //         type: PPFormTextFieldType.custom,
            //         controller: healthInfoController,
            //         hintText: AppLocalizations.of(context).healthinfo,
            //         enableBorder: enabeldBorder,
            //         focusedBorder: focusedBorder,
            //         isOptionalField: true,
            //       ),
            //     ),
            //   ],
            // ),
            //Languages Known
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     SizedBox(
            //       width: MediaQuery.of(context).size.width * 0.5,
            //       child: MotherTongueLanguagesDropDownNew(
            //         onChanged: (String newValue) {
            //           selectedMotherTongueId = newValue;
            //         },
            //         selectedOptionId: selectedMotherTongueId,
            //         hintText: '${AppLocalizations.of(context).mothertongue}*',
            //       ),
            //     ),
            //     SizedBox(
            //       width: MediaQuery.of(context).size.width * 0.5,
            //       child: PPFormTextfield(
            //         type: PPFormTextFieldType.custom,
            //         controller: knowLanguagesController,
            //         hintText: AppLocalizations.of(context).languagesknown,
            //         enableBorder: enabeldBorder,
            //         focusedBorder: focusedBorder,
            //         isOptionalField: true,
            //       ),
            //     ),
            //   ],
            // ),
            MotherTongueLanguagesDropdown(
              onChanged: (LanguageModel newValue) {
                selectedMotherTongueLang = newValue;
              },
              selectedOption: selectedMotherTongueLang,
              hintText: '${AppLocalizations.of(context).mothertongue}*',
            ),
            // Text('LLLLLLLLLLLLLLLLLLLLLLLLL$selectedKnowLanguages'),
            MultiSelectLanguagesDropDown(
                titleLabel: AppLocalizations.of(context).languagesknown,
                selectedValues: selectedKnowLanguages,
                errorMessage: AppLocalizations.of(context).pleaseselect,
                onChanged: (optionsSelected) {
                  debugPrint('MultiSelectLanguagesDropDown $optionsSelected');
                  selectedKnowLanguages = optionsSelected;
                }),
            const SizedBox(
              height: kDefaultPadding,
            ),
            SaveProfileButton(
              onClick: () {
                debugPrint('Save Profile section basic info');
                if (editProfileBasicInfoSectionForm.currentState?.validate() ??
                    false) {
                  debugPrint('Save Profile section basic info form validate');
                  DateTime tempDate = DateFormat('dd-MM-' 'yyyy')
                      .parse(dateOfBirthController.text);
                  debugPrint(
                    'Date of birth controller ==> ${dateOfBirthController.text}',
                  );
                  debugPrint(
                    'tempDate ==> $tempDate day ${tempDate.day} month  ${tempDate.month} year ${tempDate.year}',
                  );
                  debugPrint(
                    'Time of birth controller ==> ${timeOfBirthController.text}',
                  );
                  DateTime birthTime =
                      DateFormat('hh:mm aa').parse(timeOfBirthController.text);
                  debugPrint(
                    'birthTime ==> $birthTime hour ${birthTime.hour} minutes  ${birthTime.minute} seconds ${birthTime.second}',
                  );

                  updateBasicInfoSubmit(
                    userId: PPSingletonClass.instance.loggedInUser!.registerId!,
                    // age: ageController.text,
                    name: nameController.text,
                    registerby: selectedRegisteredBy.value,
                    gender: selectedGender.value,
                    placeofbirth: placeOfBirthController.text,
                    dayOfBirth: tempDate.day.toString(),
                    monthOfBirth: tempDate.month.toString(),
                    yearOfBirth: tempDate.year.toString(),
                    hourOfBirth: birthTime.hour.toString(),
                    minuteOfBirth: birthTime.minute.toString(),
                    ampmOfBirth: (birthTime.hour >= 12) ? 'PM' : 'AM',
                    complexion: selectedComplexion.value,
                    height: selectedHeightId,
                    weight: weightController.text,
                    maritalstatus: selectedMaritalStatus.value,
                    //String canspeak = "BENGALI,ODAI,HINDI,ENGLISH,MALAYALAM",
                    canspeak: selectedKnowLanguages.join(','),
                    // String mothertongue = "61",
                    mothertongue: selectedMotherTongueLang.langId,
                    // String bloodgroup = "A+",
                    bloodgroup: selectedBloogGroup.value,
                    // String bodytype = "slim",
                    bodytype: selectedBodyType.value,
                    // String healthInfo = "gg",
                    healthInfo: healthInfoController.text,
                    // String physicalstatus = "N",
                    physicalstatus: selectedPhysicalStatus.value,
                    // String aboutPhysicalStatus = "0",
                    aboutPhysicalStatus: typeOfDisabilityController.text,
                    // String child = "0",
                    child: noOfChildrenController.text,
                    // String password = "f31e315baf4654ff9a5a1cd0a",
                    // password: passwordController.text,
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
    );
  }
}

class EducationDetailsForm extends StatefulWidget {
  const EducationDetailsForm({super.key});

  @override
  State<EducationDetailsForm> createState() => _EducationDetailsFormState();
}

class _EducationDetailsFormState extends State<EducationDetailsForm> {
  //Education Details
  final educationDetailsForm = GlobalKey<FormState>();

  int designatiowidgetkey = Random().nextInt(1000) + 100;
  int widgetKey1 = Random().nextInt(1000) + 200;
  int widgetKey2 = Random().nextInt(1000) + 300;
  int widgetKey3 = Random().nextInt(1000) + 400;
  int widgetKey4 = Random().nextInt(1000) + 500;

  String selectedEducationId = '';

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

  // MyDropDownItemModel selectedEmployementStatus = employementStatusList.first;
  late MyDropDownItemModel selectedEmployementStatus;
  List<MyDropDownItemModel> employementStatusList = [];
  String? currentLanguage; // Track the current language

  String selectedOccupationId = '';

  final companyNameController = TextEditingController();

  final totalWorkExpController = TextEditingController();

  final employmentLocationController = TextEditingController();

  String selectedAnnualIncomeId = '';

  // String selectedCurrency = 'INR';
  // MyDropDownItemModel selectedCurrencyID = currencyList.first;
  late MyDropDownItemModel selectedCurrencyID;
  List<MyDropDownItemModel> currencyList = [];
  int incomewidgetKey = Random().nextInt(100);

  final ApiService apiService = ApiService();

  void updateEducationInfoSubmit({
    required String userId,
    required String education,
    required String qualification,
    required String specialization,
    required String college,
    required String year,
    required String placeOfStudy,
    required String university,
    required String designation,
    required String experience,
    required String eduCompany,
    required String occupation,
    required String location,
    required String occudetails,
    required String annualno,
    required String income,
  }) async {
    var params = {
      "id": userId,
      "education": education,
      "qualification": qualification,
      "specialization": specialization,
      "college": college,
      "university": university,
      "study": placeOfStudy,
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

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        loadUserSavedData();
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
    final EducationInfo educationInfo =
        PPSingletonClass.instance.afterLoginHomeData!.educationInfo!;
    debugPrint('educationInfo ${educationInfo.toJson()}');
    yearOfPassingController.text = educationInfo.yearofpassing ?? '';
    qualificationController.text = educationInfo.qualification ?? '';
    specializationController.text = educationInfo.specialization ?? '';
    schoolOrCollegeController.text = educationInfo.college ?? '';
    boardOrUniverSityController.text = educationInfo.university ?? '';
    placeOfStudyController.text = educationInfo.placeofstudy ?? '';
    companyNameController.text = educationInfo.companyName ?? '';
    totalWorkExpController.text = educationInfo.totalWorkExperiance ?? '';
    employmentLocationController.text = educationInfo.employementLoc ?? '';
    selectedEmployementStatus = employementStatusList.firstWhereOrNull(
            (element) => element.value == educationInfo.occupationDetails) ??
        employementStatusList.first;
    selectedEducationId = educationInfo.educationId ?? '';
    selectedOccupationId = educationInfo.occupationId ?? '';
    selectedAnnualIncomeId = educationInfo.incomeId ?? '';
    selectedCurrencyID = currencyList.firstWhereOrNull(
            (element) => element.value == educationInfo.currencyid) ??
        currencyList.first;
    incomewidgetKey += 1;
    if (mounted) {
      setState(() {});
    }
  }

  void employeementStatus(String lang) {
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
      selectedEmployementStatus = employementStatusList.first;
    });
  }

  void currencyUpdatelist(String lang) {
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
      selectedCurrencyID = currencyList.first;
    });
  }

  @override
  void initState() {
    super.initState();
    employeementStatus('en');
    selectedEmployementStatus = employementStatusList.first;
    currencyUpdatelist('en');
    selectedCurrencyID = currencyList.first;
    currentLanguage = 'en';
    debugPrint('Education Details Form');
    // Future.delayed(Duration.zero, () {
    //   loadUserSavedData();
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) => loadUserSavedData());
  }

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      employeementStatus(newLang);
      currencyUpdatelist(newLang);
      currentLanguage = newLang;
    }

    return Form(
      key: educationDetailsForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: kDefaultPadding,
            ),
            EducationsDropDown(
              canweshowany: false,
              onChanged: (String newValue) {
                setState(() {
                  selectedEducationId = newValue;
                });
              },
              selectedOptionId: selectedEducationId,
              placeholdertext: AppLocalizations.of(context).education,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).qualification,
              controller: qualificationController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: AppLocalizations.of(context).specialization,
                    controller: specializationController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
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
            const SizedBox(
              height: kDefaultPadding,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: AppLocalizations.of(context).boardoruniversity,
                    controller: boardOrUniverSityController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
                ),
                Expanded(
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: '${AppLocalizations.of(context).placeofstudy} *',
                    controller: placeOfStudyController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).yearofpassing,
              controller: yearOfPassingController,
              keyboardType: TextInputType.number,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            formSectionTitle(
                AppLocalizations.of(context).employmentdetails, context),
            // const SizedBox(
            //   height: kDefaultPadding / 2,
            // ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            DropDownOption(
              selectedValue: selectedEmployementStatus,
              titleLabel: '${AppLocalizations.of(context).employeementstatus}*',
              valuesList: employementStatusList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (MyDropDownItemModel newValue) {
                selectedEmployementStatus = newValue;
                selectedOccupationId = '';
                designatiowidgetkey += 1;
                if (mounted) {
                  setState(() {});
                }
              },
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            WorkingEmployeeDropDownNew(
              canweshowany: false,
              key: Key(designatiowidgetkey.toString()),
              employementStatus: selectedEmployementStatus.value,
              hintText: '${AppLocalizations.of(context).designation}*',
              onChanged: (String newValue) {
                setState(() {
                  selectedOccupationId = newValue;
                });
              },
              selectedOptionId: selectedOccupationId,
            ),
            SizedBox(
              height: kDefaultPadding / 2,
            ),
            (selectedEmployementStatus == employementStatusList.first)
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: PPFormTextfield(
                              type: PPFormTextFieldType.custom,
                              hintText:
                                  '${AppLocalizations.of(context).companyname}*',
                              controller: companyNameController,
                              enableBorder: enabeldBorder,
                              focusedBorder: focusedBorder,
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
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      PPFormTextfield(
                        type: PPFormTextFieldType.custom,
                        hintText:
                            '${AppLocalizations.of(context).employmentlocation}*',
                        controller: employmentLocationController,
                        enableBorder: enabeldBorder,
                        focusedBorder: focusedBorder,
                      ),
                      SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      DropDownOption(
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        onChanged: (MyDropDownItemModel currencyId) {
                          // incomefilt = newValue.incomeTypeId ?? '';
                          setState(() {
                            selectedCurrencyID = currencyId;
                            incomewidgetKey += 1;
                            selectedAnnualIncomeId = '';
                          });
                        },
                        valuesList: currencyList,
                        selectedValue: selectedCurrencyID,
                        titleLabel: AppLocalizations.of(context).currency,
                      ),
                      SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      IncomeTypesDropDownNew(
                        canweshowany: false,
                        incomeType: selectedCurrencyID.value,
                        key: Key(incomewidgetKey.toString()),
                        onChanged: (
                          String newValue,
                        ) {
                          setState(() {
                            selectedAnnualIncomeId = newValue;
                          });
                        },
                        selectedOptionId: selectedAnnualIncomeId,
                        hintText: AppLocalizations.of(context).income,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
            const SizedBox(
              height: kDefaultPadding,
            ),
            SaveProfileButton(
              onClick: () {
                debugPrint('Save Profile section education details');
                if ((educationDetailsForm.currentState?.validate() ?? false) &&
                    (selectedAnnualIncomeId.isNotEmpty) &&
                    (selectedOccupationId.isNotEmpty)) {
                  debugPrint(
                    'Save Profile section education details form validate',
                  );
                  updateEducationInfoSubmit(
                    userId:
                        PPSingletonClass.instance.loggedInUser?.registerId ??
                            '',
                    education: selectedEducationId,
                    qualification: qualificationController.text,
                    specialization: specializationController.text,
                    college: schoolOrCollegeController.text,
                    year: yearOfPassingController.text,
                    university: boardOrUniverSityController.text,
                    placeOfStudy: placeOfStudyController.text,
                    designation: selectedEmployementStatus.value,
                    experience: totalWorkExpController.text,
                    eduCompany: companyNameController.text,
                    occupation: selectedOccupationId,
                    location: employmentLocationController.text,
                    occudetails: selectedEmployementStatus.value,
                    annualno: selectedCurrencyID.value,
                    income: selectedAnnualIncomeId,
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
    );
  }
}

class EPFamilyDetailsForm extends StatefulWidget {
  const EPFamilyDetailsForm({super.key});

  @override
  State<EPFamilyDetailsForm> createState() => _EPFamilyDetailsFormState();
}

class _EPFamilyDetailsFormState extends State<EPFamilyDetailsForm> {
  final familyDetailsForm = GlobalKey<FormState>();

  MyDropDownItemModel selectedFamilyType = familyTypeList.first;
  // late MyDropDownItemModel selectedFamilyType;
  // List<MyDropDownItemModel> familyTypeList = [];
  String? currentLanguage;

  final noOfFamilyMembersController = TextEditingController();

  final fatherNameController = TextEditingController();

  String selectedFatherOccupationId = '';

  String selectedFamilyIncomeId = '';

  // MyDropDownItemModel selectedCurrency = currencyList.first;
  late MyDropDownItemModel selectedCurrency;
  List<MyDropDownItemModel> currencyList = [];
  int incomewidgetKey = Random().nextInt(100);

  final motherNameController = TextEditingController();

  String selectedMotherOccupationId = '';

  final homeTownController = TextEditingController();

  final familyCurrentlyLivingController = TextEditingController();

  final fewWordsAboutFamilyController = TextEditingController();

  List<String> counsinsList =
      List<String>.generate(10, (counter) => "$counter");

  String selectedBrothersUnmarried = '0';

  String selectedBrothersMarried = '0';

  String selectedSistersUnmarried = '0';

  String selectedSistersMarried = '0';

  final ApiService apiService = ApiService();

  void updateFamilyInfoSubmit({
    required String userId,
    required String fatherName,
    required String motherName,
    required String noOfFamilyMembers,
    required String familyType,
    required String familyIncome,
    required String fatherOccupation,
    required String motherOccupation,
    required String brotherUnmarried,
    required String bothersMarried,
    required String sisterMarried,
    required String sistersUnmarried,
    required String familycurrentliving,
    required String familyHomeTown,
    required String aboutFamily,
    required String currencyId,
  }) async {
    var params = {
      "id": userId,
      "family_details": aboutFamily,
      "father": fatherName,
      "mother": motherName,
      "father_occupation_id": fatherOccupation,
      "mother_occupation_id": motherOccupation,
      "family_members": noOfFamilyMembers,
      "family_type": familyType,
      "familyincome": familyIncome,
      "family_incometype": currencyId,
      "familyhome": familyHomeTown,
      "familyliving": familycurrentliving,
      "brothers_married": bothersMarried,
      "brothers_unmarried": brotherUnmarried,
      "sisters_married": sisterMarried,
      "sisters_unmarried": sistersUnmarried,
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
    final SocioInfo socioInfo =
        PPSingletonClass.instance.afterLoginHomeData!.socioInfo!;
    selectedFamilyType = selfFamilyTypeList.firstWhereOrNull(
            (element) => element.value == socioInfo.familyType) ??
        selfFamilyTypeList.first;
    noOfFamilyMembersController.text = socioInfo.familyMembers ?? '';
    fatherNameController.text = socioInfo.fatherName ?? '';
    selectedFatherOccupationId = socioInfo.fatherOccupationId ?? '';
    //     String selectedCurrency = 'INR';
    selectedCurrency = currencyList.firstWhereOrNull(
            (element) => element.value == socioInfo.familyIncometype) ??
        currencyList.first;
    incomewidgetKey += 1;
    selectedFamilyIncomeId = socioInfo.familyIncome ?? '';
    motherNameController.text = socioInfo.motherName ?? '';
    selectedMotherOccupationId = socioInfo.motherOccupationId ?? '';
    homeTownController.text = socioInfo.familyHometown ?? '';
    familyCurrentlyLivingController.text = socioInfo.familyLivingcity ?? '';
    fewWordsAboutFamilyController.text = socioInfo.familyDetails ?? '';
    selectedBrothersMarried = socioInfo.familyBrothersMarried ?? '0';
    selectedBrothersUnmarried = socioInfo.familyBrothersUnmarried ?? '0';
    selectedSistersMarried = socioInfo.familySistersMarried ?? '0';
    selectedSistersUnmarried = socioInfo.familySistersUnmarried ?? '0';
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        loadUserSavedData();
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
    // updateFamilyTypeList('en');
    // selectedFamilyType = familyTypeList.first;
    currencyupdatelist('en');
    selectedCurrency = currencyList.first;

    currentLanguage = 'en';
    debugPrint('Family Details Form');
    WidgetsBinding.instance.addPostFrameCallback((_) => loadUserSavedData());
  }

  void currencyupdatelist(String lang) {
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

  // void updateFamilyTypeList(String lang) {
  //   familyTypeList = [
  //     MyDropDownItemModel(
  //       'Nuclear Family',
  //       (lang == 'en') ? 'Nuclear Family' : 'చిన్న కుటుంబం',
  //     ),
  //     MyDropDownItemModel(
  //       'Joint Family',
  //       (lang == 'en') ? 'Joint Family' : 'ఉమ్మడి కుటుంబం',
  //     ),
  //     MyDropDownItemModel(
  //       '',
  //       (lang == 'en') ? 'Any' : 'ఏదైనా',
  //     ),
  //   ];
  //   setState(() {
  //     selectedFamilyType = familyTypeList.first;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      // updateFamilyTypeList(newLang);
      currencyupdatelist(newLang);
      currentLanguage = newLang;
    }

    return Form(
      key: familyDetailsForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: DropDownOption(
                      selectedValue: selectedFamilyType,
                      titleLabel: '${AppLocalizations.of(context).familytype}*',
                      valuesList: selfFamilyTypeList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedFamilyType = newValue;
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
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
            //       selectedFamilyIncomeId = '';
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
                  selectedFamilyIncomeId = '';
                });
              },
              valuesList: currencyList,
              selectedValue: selectedCurrency,
              titleLabel: AppLocalizations.of(context).currency,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),

            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: IncomeTypesDropDownNew(
                canweshowany: false,
                incomeType: selectedCurrency.value,
                key: Key(incomewidgetKey.toString()),
                hintText: AppLocalizations.of(context).familyincome,
                onChanged: (
                  String newValue,
                ) {
                  setState(() {
                    selectedFamilyIncomeId = newValue;
                  });
                },
                selectedOptionId: selectedFamilyIncomeId,
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText:
                  '${AppLocalizations.of(context).father} ${AppLocalizations.of(context).name}',
              controller: fatherNameController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),

            OccupationsDropDownNew(
              canweshowany: false,
              hintText: AppLocalizations.of(context).fathersoccupation,
              onChanged: (String newValue) {
                setState(() {
                  selectedFatherOccupationId = newValue;
                });
              },
              selectedOptionId: selectedFatherOccupationId,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText:
                  '${AppLocalizations.of(context).mother} ${AppLocalizations.of(context).name}',
              controller: motherNameController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            OccupationsDropDownNew(
              canweshowany: false,
              hintText: AppLocalizations.of(context).mothersoccupation,
              onChanged: (String newValue) {
                setState(() {
                  selectedMotherOccupationId = newValue;
                });
              },
              selectedOptionId: selectedMotherOccupationId,
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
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
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: StringsDropDownWidget(
                      selectedValue: selectedBrothersUnmarried,
                      titleLabel: AppLocalizations.of(context).unmarried,
                      valuesList: counsinsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedBrothersUnmarried = newValue!;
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
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: StringsDropDownWidget(
                      selectedValue: selectedBrothersMarried,
                      titleLabel: AppLocalizations.of(context).married,
                      valuesList: counsinsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedBrothersMarried = newValue!;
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: StringsDropDownWidget(
                      selectedValue: selectedSistersUnmarried,
                      titleLabel: AppLocalizations.of(context).unmarried,
                      valuesList: counsinsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedSistersUnmarried = newValue!;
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
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: StringsDropDownWidget(
                      selectedValue: selectedSistersMarried,
                      titleLabel: AppLocalizations.of(context).married,
                      valuesList: counsinsList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedSistersMarried = newValue!;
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
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: '${AppLocalizations.of(context).familycurrentliving} *',
              controller: familyCurrentlyLivingController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).familyhometown,
              controller: homeTownController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: PPFormTextfield(
                type: PPFormTextFieldType.custom,
                hintText: AppLocalizations.of(context).fewwordsaboutyourfamily,
                maxLength: 256,
                maxLines: 8,
                controller: fewWordsAboutFamilyController,
                enableBorder: enabeldBorder,
                focusedBorder: focusedBorder,
                isOptionalField: true,
                onChanged: (value) {
                  // Remove all occurrences of '/' from the string
                  String trimmedValue = value.replaceAll('/', '');
                  if (value != trimmedValue) {
                    // Update the controller with the trimmed value
                    fewWordsAboutFamilyController.text = trimmedValue;
                    // Move the cursor to the end
                    fewWordsAboutFamilyController.selection =
                        TextSelection.fromPosition(
                      TextPosition(offset: trimmedValue.length),
                    );
                  }
                },
              ),
            ),

            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            SaveProfileButton(onClick: () {
              if (familyDetailsForm.currentState?.validate() ?? false) {
                debugPrint('Family details form validate');
                FocusScope.of(context).unfocus();
                updateFamilyInfoSubmit(
                  userId:
                      PPSingletonClass.instance.loggedInUser?.registerId ?? '',
                  familyHomeTown: homeTownController.text,
                  familyIncome: selectedFamilyIncomeId,
                  familyType: selectedFamilyType.value,
                  noOfFamilyMembers: noOfFamilyMembersController.text,
                  fatherName: fatherNameController.text,
                  fatherOccupation: selectedFatherOccupationId,
                  motherName: motherNameController.text,
                  motherOccupation: selectedMotherOccupationId,
                  bothersMarried: selectedBrothersMarried,
                  brotherUnmarried: selectedBrothersUnmarried,
                  sisterMarried: selectedSistersMarried,
                  sistersUnmarried: selectedSistersUnmarried,
                  aboutFamily: fewWordsAboutFamilyController.text,
                  familycurrentliving: familyCurrentlyLivingController.text,
                  currencyId: selectedCurrency.value,
                );
              }
            }),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
          ],
        ),
      ),
    );
  }
}

class SocioReligiousBackgroundForm extends StatefulWidget {
  const SocioReligiousBackgroundForm({super.key});

  @override
  State<SocioReligiousBackgroundForm> createState() =>
      _SocioReligiousBackgroundFormState();
}

class _SocioReligiousBackgroundFormState
    extends State<SocioReligiousBackgroundForm> {
  final socioReligiousBgForm = GlobalKey<FormState>();

  String selectedReligionId = '';
  String selectedDenimonationSubsectId = '';
  String selectedCasteId = '';

  final gothramorGotraController = TextEditingController();
  final subcasteController = TextEditingController();

  String selectedStarId = '';

  String selectedRasiId = '';

  final ApiService apiService = ApiService();

  void updateSocioReligiousInfoSubmit({
    required String userId,
    required String religion,
    required String denomination,
    required String subcaste,
    required String caste,
    required String star,
    required String raasi,
    required String gothram,
  }) async {
    var params = {
      "id": userId,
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
    final SocioInfo socioInfo =
        PPSingletonClass.instance.afterLoginHomeData!.socioInfo!;

    debugPrint(
        'SociaReligious >>>>>>>>>>>>>>>>>>>${PPSingletonClass.instance.afterLoginHomeData!.socioInfo!}');
    selectedReligionId = socioInfo.religionId ?? '';
    selectedDenimonationSubsectId = socioInfo.denomination ?? '';
    subcasteController.text = socioInfo.subcaste ?? '';
    selectedCasteId = socioInfo.casteId ?? '';
    debugPrint('SociaReligious >>>>>>>>>>>>>>>>>>>$selectedReligionId');
    debugPrint('SociaReligious >>>>>>>>>>>>>>>>>>>$selectedReligionId');
    gothramorGotraController.text = socioInfo.gothram ?? '';

    selectedStarId = socioInfo.starId ?? '';
    selectedRasiId = socioInfo.raasiId ?? '';

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        loadUserSavedData();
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
    debugPrint('Socio Religious Details Form');
    WidgetsBinding.instance.addPostFrameCallback((_) => loadUserSavedData());
  }

  int casteWidgetKey = Random().nextInt(100);

  int denominationSubsectWidgetKey = Random().nextInt(1000) + 100;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: socioReligiousBgForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            // ReligionSelectionWidget(
            //     onSelection: (religionId, casteId, subCasteId) {
            //   selectedCasteId = casteId;
            //   selectedReligionId = religionId;
            //   selectedSubCasteId = subCasteId;
            //   debugPrint(
            //     'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
            //   );
            // }),
            IgnorePointer(
              ignoring: true,
              child: Column(
                children: [
                  ReligionsDropDownNew(
                    canweshowany: false,
                    onChanged: (newValue) {
                      setState(() {
                        selectedReligionId = newValue;
                        selectedCasteId = '';
                        selectedDenimonationSubsectId = '';
                        casteWidgetKey += 1;
                        denominationSubsectWidgetKey += 1;
                      });
                    },
                    selectedOptionId: selectedReligionId,
                  ),
                  const SizedBox(
                    height: kDefaultPadding,
                  ),
                  ((selectedReligionId != '20') &&
                          (selectedReligionId.isNotEmpty))
                      ? CastesDropDownNew(
                          canweshowany: false,
                          key: Key(casteWidgetKey.toString()),
                          onChanged: (newValue) {
                            setState(() {
                              selectedCasteId = newValue;
                              selectedDenimonationSubsectId = '';
                              denominationSubsectWidgetKey += 1;
                            });
                          },
                          religionId: selectedReligionId,
                          selectedCasteId: selectedCasteId,
                        )
                      : const SizedBox(),
                  ((selectedReligionId == '2') || (selectedReligionId == '3'))
                      ? DenominationsDropDownNew(
                          canweshowany: false,
                          key: Key(denominationSubsectWidgetKey.toString()),
                          onChanged: (newValue) {
                            setState(() {
                              selectedDenimonationSubsectId = newValue;
                            });
                          },
                          religionId: selectedReligionId,
                          selectedSubCasteId: selectedDenimonationSubsectId,
                        )
                      : const SizedBox(),
                ],
              ),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).subcaste,
              controller: subcasteController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            StarsDropDownNew(
                onChanged: (String newValue) {
                  setState(() {
                    selectedStarId = newValue;
                  });
                },
                selectedOptionId: selectedStarId),
            const SizedBox(
              height: kDefaultPadding,
            ),
            RasisDropDownNew(
              hintText: AppLocalizations.of(context).raasizodiachint,
              onChanged: (String newValue) {
                setState(() {
                  selectedRasiId = newValue;
                });
              },
              selectedOptionId: selectedRasiId,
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
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            SaveProfileButton(onClick: () {
              if ((socioReligiousBgForm.currentState!.validate()) &&
                  (selectedReligionId.isNotEmpty) &&
                  (selectedCasteId.isNotEmpty)) {
                debugPrint('Socio Religious Form');
                updateSocioReligiousInfoSubmit(
                  userId:
                      PPSingletonClass.instance.loggedInUser?.registerId ?? '',
                  religion: selectedReligionId,
                  denomination: selectedDenimonationSubsectId,
                  caste: selectedCasteId,
                  subcaste: subcasteController.text,
                  gothram: gothramorGotraController.text,
                  star: selectedStarId,
                  raasi: selectedRasiId,
                );
              }
            }),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
          ],
        ),
      ),
    );
  }
}

class EPLifeStyleForm extends StatefulWidget {
  const EPLifeStyleForm({super.key});

  @override
  State<EPLifeStyleForm> createState() => _EPLifeStyleFormState();
}

class _EPLifeStyleFormState extends State<EPLifeStyleForm> {
  final lifeStyleForm = GlobalKey<FormState>();

  MyDropDownItemModel selectedFoodHabit = foodHabitsList.first;

  MyDropDownItemModel selectedSmoke = smokeList.first;

  MyDropDownItemModel selectedDrink = selfDrinkList.first;

  List<DropdownItem> selectedHobbies = [];

  List<DropdownItem> selectedAssets = [];

  MyDropDownItemModel selectedInterestedOnPets = selfInterestOnPetsList.first;

  final aboutMeController = TextEditingController();

  final ApiService apiService = ApiService();

  void updateLifeStyleInfoSubmit({
    required String userId,
    required String diet,
    required String drink,
    required String smoke,
    required String interests,
    required String assets,
    required String pets,
    required String about,
  }) async {
    var params = {
      "id": userId,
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
    // EasyLoading.show();

    final SocioInfo socioInfo =
        PPSingletonClass.instance.afterLoginHomeData!.socioInfo!;
    final LocationInfo locationInfo =
        PPSingletonClass.instance.afterLoginHomeData!.locationInfo!;
    debugPrint('User socioInfo is ${socioInfo.toJson()}');
    selectedFoodHabit = foodHabitsList
            .firstWhereOrNull((element) => element.value == socioInfo.diet) ??
        foodHabitsList.first;
    // selectedFoodHabit = selectedFoodHabit.replaceAll('-', ' ');
    debugPrint('**** selectedFoodHabit **** $selectedFoodHabit');
    selectedSmoke = selfSmokeList
            .firstWhereOrNull((element) => element.value == socioInfo.smoke) ??
        selfSmokeList.first;
    selectedDrink = selfDrinkList
            .firstWhereOrNull((element) => element.value == socioInfo.drink) ??
        selfDrinkList.first;
    aboutMeController.text = locationInfo.aboutMe ?? "";
    selectedInterestedOnPets = selfInterestOnPetsList.firstWhereOrNull(
            (element) => element.value == socioInfo.interestOnPets) ??
        selfInterestOnPetsList.first;
    // (socioInfo.interestOnPets == AppLocalizations.of(context).no)
    //     ? interestOnPetsList.last
    //     : interestOnPetsList.first;

    String selectedHobbiesVals = socioInfo.interests ?? '';
    List<String> selectedHobbiesValuesList = selectedHobbiesVals.split(',');
    debugPrint(
      '**** selected Hobbies values ${socioInfo.interests} **** $selectedHobbiesValuesList',
    );
    for (var hobbyvalue in selectedHobbiesValuesList) {
      // selectedHobbies.add(hobbiesList[int.parse(element)]);
      var hobby = selfHobbiesList.firstWhereOrNull((element) {
        debugPrint('Hobbies **** $hobbyvalue ${element.value}');
        return element.value == hobbyvalue;
      });
      if (hobby != null) {
        selectedHobbies.add(hobby);
      }
    }
    debugPrint('**** selectedHobbies **** $selectedHobbies');

    String selectedAssetsVals = socioInfo.assets ?? '';
    debugPrint('**** selectedAssetsIndexs **** $selectedAssetsVals');
    List<String> existingAssetValuesList = selectedAssetsVals.split(',');

    for (var assetValue in existingAssetValuesList) {
      var hobby = selfAssetsList.firstWhereOrNull((element) {
        debugPrint('Assets **** $assetValue ${element.value}');
        return element.value == assetValue;
      });
      if (hobby != null) {
        selectedAssets.add(hobby);
      }
    }
    debugPrint('**** selectedAssets **** $selectedAssets');
    EasyLoading.dismiss();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;
        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        selectedHobbies = [];
        selectedAssets = [];
        loadUserSavedData();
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
    debugPrint('Life Style Details  Form');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadUserSavedData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: lifeStyleForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            //Food Habits and Smoke
            DropDownOption(
              selectedValue: selectedFoodHabit,
              titleLabel: '${AppLocalizations.of(context).foodhabits} *',
              valuesList: foodHabitsList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (MyDropDownItemModel newValue) {
                selectedFoodHabit = newValue;
                if (mounted) {
                  setState(() {});
                }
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
            //Drink and Hobbies/Interests*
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
            const SizedBox(
              height: kDefaultPadding,
            ),
            PPMultiSelectionDropdown(
              multiselectedValues: selectedHobbies,
              titleLabel: '${AppLocalizations.of(context).hobbiesorinterests}*',
              valuesList: selfHobbiesList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (List<DropdownItem> optionsSelected) {
                debugPrint(
                  'Options selected are $optionsSelected ${optionsSelected.length}',
                );
                selectedHobbies = optionsSelected;
              },
            ),
            //Assets and Interest On Pets
            PPMultiSelectionDropdown(
              multiselectedValues: selectedAssets,
              titleLabel: '${AppLocalizations.of(context).assets}*',
              valuesList: selfAssetsList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (List<DropdownItem> optionsSelected) {
                debugPrint(
                  'Options selected here are $optionsSelected ${optionsSelected.length}',
                );
                selectedAssets = optionsSelected;
              },
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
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
              height: kDefaultPadding,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.95,
              child: PPFormTextfield(
                type: PPFormTextFieldType.custom,
                hintText: AppLocalizations.of(context).aboutme,
                maxLength: 200,
                maxLines: 8,
                controller: aboutMeController,
                enableBorder: enabeldBorder,
                focusedBorder: focusedBorder,
                isOptionalField: true,
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 3,
            ),
            SaveProfileButton(onClick: () {
              if (lifeStyleForm.currentState?.validate() ?? false) {
                debugPrint('Life Style Form validate');
                print(
                    " ${selectedFoodHabit.value}${selectedSmoke.value}${selectedDrink.value}${selectedHobbies.map((e) => e.value).join(',')}${selectedAssets.map((e) => e.value).join(',')}${selectedInterestedOnPets.value}${aboutMeController.text}");

                updateLifeStyleInfoSubmit(
                  userId:
                      PPSingletonClass.instance.loggedInUser?.registerId ?? '',
                  diet: selectedFoodHabit.value,
                  smoke: selectedSmoke.value,
                  drink: selectedDrink.value,
                  interests: selectedHobbies.map((e) => e.value).join(','),
                  assets: selectedAssets.map((e) => e.value).join(','),
                  pets: selectedInterestedOnPets.value,
                  about: aboutMeController.text,
                );
              }
            }),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
          ],
        ),
      ),
    );
  }
}

class EPLocationForm extends StatefulWidget {
  const EPLocationForm({super.key});

  @override
  State<EPLocationForm> createState() => _EPLocationFormState();
}

class _EPLocationFormState extends State<EPLocationForm> {
  final locationForm = GlobalKey<FormState>();

  String selectedCitizenshipCountryName = '';
  String selectedCitizenshipCountryId = '';
  // MyDropDownItemModel selectedResidentStatus = residentStatusList.first;
  late MyDropDownItemModel selectedResidentStatus;
  List<MyDropDownItemModel> residentStatusList = [];
  String? currentLanguage; // Track the current language

  String selectedCountryId = '';
  String selectedStateId = '';
  String selectedCityId = '';

  String selectedPRCountryId = '';
  String selectedPRStateId = '';
  String selectedPRCityId = '';

  // MyDropDownItemModel selectedRelationship =
  //     otherContactPersonRelationshipsList.first;
  late MyDropDownItemModel selectedRelationship;
  List<MyDropDownItemModel> otherContactPersonRelationshipsList = [];
  // String? currentLanguage; // Track the current language

  final addressController = TextEditingController();
  final prAddressController = TextEditingController();

  final villageController = TextEditingController();
  final pincodeController = TextEditingController();

  final prVillageController = TextEditingController();
  final prPincodeController = TextEditingController();

  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final alternateMobileController = TextEditingController();
  final familyPersonMobileController = TextEditingController();
  final familyPersonNameController = TextEditingController();

  final facebookUrlController = TextEditingController();
  final linkedinurlController = TextEditingController();

  bool isPermanentAddressSameAsCurrent = false;

  final ApiService apiService = ApiService();

  Future<void> updateLocationandContactInformation({
    required String regId,
    required String pid,
    required String citizenship,
    required String livingin,
    required String state,
    required String status,
    required String city,
    required String mobileNum1,
    required String countrycode1,
    required String areacode1,
    required String check1,
    required String profileDisplayStatus1,
    required String contactAddress1,
    required String ref1Name1,
    required String ref1Telnum1,
    required String ref1address1,
    required String ref2name1,
    // "phoneno1": " ",
    required String phoneno1,
    // "contact_person1": " ",
    required String contactPerson1,
    // "facebiik_link": "",
    required String facebiiklink,
    // "linkedin_link": "",
    required String linkedinlink,
    // "town": "SRIKAKULAM",
    required String town,
    // "pincode": "53321",
    required String pincode,
    // "is_temp_perment_same": "1",
    required String istemppermentsame,
    // "temp_country": "1",
    required String tempcountry,
    // "temp_state": "1",
    required String tempState,
    // "temp_city": "99999",
    required String tempCity,
    // "temp_town": "SRIKAKULAM",
    required String tempTown,
    // "temp_pincode": "53321",
    required String tempPincode,
    // "temp_address": "ANDAMAN NICOBAR",
    required String tempAddress,
    // "perma_address": "ANDAMAN NICOBAR",
    required String permaAddress,
    // "contact_relationship": "",
    required String contactRelationship,
    // "other_contact_person_phonenum": "9949475374",
    required String otherContactPersonPhonenum,
    // "email": "jsk@gmail.com",
    required String email,
  }) async {
    var params = {
      "id": regId,
      "pid": pid,
      "citizenship": citizenship,
      "livingin": livingin,
      "state": state,
      "status": status,
      "city": city,
      "mobileNum1": mobileNum1,
      "countrycode1": countrycode1,
      "areacode1": areacode1,
      "phoneno1": phoneno1, // This is the alternate phone number
      "check1": check1,
      "profileDisplayStatus1": profileDisplayStatus1,
      "contact_person1": contactPerson1,
      "contact_address1": contactAddress1,
      "ref1_name1": ref1Name1,
      "ref1_telnum1": ref1Telnum1,
      "ref1_address1": ref1address1,
      "ref2_name1": ref2name1,
      "facebiik_link": facebiiklink,
      "linkedin_link": linkedinlink,
      "town": town,
      "pincode": pincode,
      "is_temp_perment_same": istemppermentsame,
      "temp_country": tempcountry,
      "temp_state": tempState,
      "temp_city": tempCity,
      "temp_town": tempTown,
      "temp_pincode": tempPincode,
      "temp_address": tempAddress,
      "perma_address": permaAddress,
      "contact_relationship": contactRelationship,
      "other_contact_person_phonenum": otherContactPersonPhonenum,
      "email": email,
      // "0": zeroKey,
      "lang": ApiConstants.languageId,
    };
    // Debug the alternate phone number value being sent
    debugPrint("Alternate phone number being sent to API: $phoneno1");
    debugPrint(params.toString());
    final authKey = getHmacHashInBase64FromJSON(params);

    EasyLoading.show();
    try {
      Response baseResponse = await apiService.post(
        ApiConstants.updatelocationreg,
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
    debugPrint('load User Saved Location Data');
    locationForm.currentState?.reset();
    final BasicInfo basicInfo =
        PPSingletonClass.instance.afterLoginHomeData!.basicInfo!;
    final LocationInfo locationInfo =
        PPSingletonClass.instance.afterLoginHomeData!.locationInfo!;
    addressController.text = locationInfo.tempAddress ?? '';
    prAddressController.text = locationInfo.permaAddress ?? '';

    villageController.text = locationInfo.tempTown ?? '';
    prVillageController.text = locationInfo.town ?? '';

    pincodeController.text = locationInfo.tempPincode ?? '';
    prPincodeController.text = locationInfo.pincode ?? '';

    mobileController.text = locationInfo.mobileno ?? '';
    emailController.text = basicInfo.email ?? '';
    // The issue is here - we need to verify if phoneno1 is being correctly passed in the API call and response
    debugPrint('Alternate mobile from API: ${locationInfo.phoneno}');
    alternateMobileController.text = locationInfo.phoneno ?? '';
    familyPersonMobileController.text =
        locationInfo.otherContactPersonPhonenum ?? '';
    familyPersonNameController.text = locationInfo.contactper ?? '';

    selectedRelationship = otherContactPersonRelationshipsList.firstWhereOrNull(
            (element) => element.value == locationInfo.contactRelationship) ??
        otherContactPersonRelationshipsList.first;

    facebookUrlController.text = locationInfo.facebiikLink ?? '';
    linkedinurlController.text = locationInfo.linkedinLink ?? '';

    isPermanentAddressSameAsCurrent = (locationInfo.isTempPermentSame == '1');

    int? residingStatusIndex =
        int.tryParse(locationInfo.residingstatusId ?? '');

    if (residingStatusIndex != null &&
        residingStatusIndex >= 0 &&
        residingStatusIndex < residentStatusList.length) {
      selectedResidentStatus = residentStatusList[residingStatusIndex - 1];
    } else {
      // selectedResidentStatus = null; // Handle invalid or out-of-bounds IDs
    }

    selectedCitizenshipCountryName = locationInfo.citizenship ?? '';

    selectedPRCountryId = locationInfo.tempCountryId ?? '';
    selectedStateId = locationInfo.stateId ?? '';
    selectedCityId = locationInfo.cityId ?? '';

    selectedCountryId = locationInfo.livingid ?? '';
    selectedPRStateId = locationInfo.tempStateId ?? '';
    selectedPRCityId = locationInfo.tempCityId ?? '';
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getDataFromAPI() async {
    // EasyLoading.show();
    final params = {
      "rid": PPSingletonClass.instance.loggedInUser!.registerId!,
      "pid": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang":
          PPSingletonClass.instance.userLanguageCode == "te" ? "tel" : "eng",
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
        AfterLoginHomeData? afterLoginHomeData = successResponse.data;

        // Debug the phone number in the API response
        debugPrint(
            'API Response - phone number: ${afterLoginHomeData?.locationInfo?.phoneno}');

        PPSingletonClass.instance.afterLoginHomeData = afterLoginHomeData;
        loadUserSavedData();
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
    debugPrint('LifeStyle Details Form');
    updatecitizenlist('en');
    selectedResidentStatus = residentStatusList.first;
    updateOtherContactRelation('en');
    selectedRelationship = otherContactPersonRelationshipsList.first;
    currentLanguage = 'en';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadUserSavedData();
      // _updateOtherContactRelation('en'); // Initialize with default language
      // selectedRelationship = otherContactPersonRelationshipsList
      //     .first; // Default to the first item
      // currentLanguage = 'en';
    });
  }

  void updateOtherContactRelation(String lang) {
    otherContactPersonRelationshipsList = [
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'Father' : 'తండ్రి',
      ),
      MyDropDownItemModel(
        '2',
        (lang == 'en') ? 'Mother' : 'తల్లి',
      ),
      MyDropDownItemModel(
        '3',
        (lang == 'en') ? 'Brother' : 'సోదరుడు',
      ),
      MyDropDownItemModel(
        '4',
        (lang == 'en') ? 'Sister' : 'సోదరి',
      ),
      MyDropDownItemModel(
        '5',
        (lang == 'en')
            ? 'Grand Parents'
            : 'తాత/నానమ్మ/అమ్మమ్మ(గ్రాండ్‌పేరెంట్స్‌)',
      ),
      MyDropDownItemModel(
        '6',
        (lang == 'en') ? 'Uncle/Aunty' : 'అంకుల్‌/ఆంటీ',
      ),
      MyDropDownItemModel(
        '7',
        (lang == 'en') ? 'Friends' : 'స్నేహితులు',
      ),
      MyDropDownItemModel(
        '8',
        (lang == 'en') ? 'Others' : 'ఇతరులు',
      ),
    ];
    setState(() {
      selectedRelationship = otherContactPersonRelationshipsList.first;
    });
  }

  void reFreshMethod(String value) {
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        selectedPRStateId = value;
      });
    });
  }

  void reFreshMethodForCureentAddress(String value) {
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        selectedStateId = value;
      });
    });
  }

  void updatecitizenlist(String lang) {
    residentStatusList = [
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

    // Update gendersList if language has changed
    if (newLang != currentLanguage) {
      updatecitizenlist(newLang);
      updateOtherContactRelation(newLang);
      currentLanguage = newLang;
    }

    return Form(
      key: locationForm,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: kDefaultPadding / 3,
            ),
            formSubSectionTitle(
                AppLocalizations.of(context).currentaddress, context),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            CitizenshipDropDownNew(
                canweshowany: false,
                selectedCitizenship: selectedCitizenshipCountryName,
                hintText: '${AppLocalizations.of(context).citizenship} *',
                onChanged: (String nameOfCountry, String countryIds) {
                  selectedCitizenshipCountryName = nameOfCountry;
                  selectedCitizenshipCountryId = countryIds;
                  setState(() {
                    debugPrint(
                        'selectedCitizenship $selectedCitizenshipCountryName');
                  });
                }),
            const SizedBox(
              height: kDefaultPadding,
            ),
            DropDownOption(
              selectedValue: selectedResidentStatus,
              titleLabel: '${AppLocalizations.of(context).residentstatus} *',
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
            CountryDropDownNew(
                canweshowany: false,
                hintText: AppLocalizations.of(context).country,
                selectedCountryId: selectedCountryId,
                onChanged: (String newvalue) {
                  setState(() {
                    selectedCountryId = newvalue;
                  });
                }),
            const SizedBox(
              height: kDefaultPadding,
            ),
            // ((selectedCountryId.isNotEmpty) && (selectedCountryId == '1'))
            ((selectedCountryId.isNotEmpty || (selectedCountryId != '999')) &&
                    selectedCountryId == '1')
                ? StateDropDownNew(
                    canweshowany: false,
                    selectedStateId: selectedStateId,
                    onChanged: (String newValue) {
                      setState(() {
                        selectedStateId = "";
                      });
                      reFreshMethodForCureentAddress(newValue);
                    },
                    countryId: selectedCountryId,
                    hintText: '${AppLocalizations.of(context).state} *',
                  )
                : const SizedBox(),
            const SizedBox(
              height: kDefaultPadding,
            ),

            (((selectedStateId.isNotEmpty) &&
                        ((selectedStateId == '3193') ||
                            (selectedStateId == '2'))) &&
                    selectedCountryId == '1')
                ? CitiesDropDownNew(
                    canweshowany: false,
                    placeholdertext: AppLocalizations.of(context).city,
                    selectedCityId: selectedCityId,
                    onChanged: (String newValue) {
                      setState(() {
                        selectedCityId = newValue;
                      });
                    },
                    stateId: selectedStateId)
                : PPFormTextfield(
                    type: PPFormTextFieldType.custom,
                    hintText: '${AppLocalizations.of(context).address} *',
                    controller: addressController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                  ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            ((selectedCountryId.isNotEmpty || (selectedCountryId != '999')) &&
                    selectedCountryId == '1')
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.46,
                        child: PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          hintText:
                              '${AppLocalizations.of(context).cityortownorvillage} *',
                          controller: villageController,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          isOptionalField: (selectedCountryId != '1'),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: PPFormTextfield(
                          type: PPFormTextFieldType.custom,
                          hintText: '${AppLocalizations.of(context).pincode} *',
                          controller: pincodeController,
                          enableBorder: enabeldBorder,
                          focusedBorder: focusedBorder,
                          isOptionalField: (selectedCountryId != '1'),
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  AppLocalizations.of(context).permanentaddresssameascurrent,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
                Checkbox(
                    value: isPermanentAddressSameAsCurrent,
                    activeColor: Colors.green,
                    onChanged: (newValue) {
                      isPermanentAddressSameAsCurrent = newValue ?? false;
                      setState(() {
                        debugPrint(
                          'isPermanentAddressSameAsCurrent newValue is ==> $isPermanentAddressSameAsCurrent',
                        );
                        if (isPermanentAddressSameAsCurrent) {
                          selectedPRCountryId = selectedCountryId;
                          selectedPRStateId = selectedStateId;
                          selectedPRCityId = selectedCityId;
                          prVillageController.text = villageController.text;
                          prPincodeController.text = pincodeController.text;
                          prAddressController.text = addressController.text;
                        } else {
                          selectedPRCountryId = '';
                          selectedPRStateId = '';
                          selectedPRCityId = '';
                          prVillageController.text = '';
                          prPincodeController.text = '';
                          prAddressController.text = '';
                        }
                      });
                    }),
              ],
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            isPermanentAddressSameAsCurrent
                ? const SizedBox()
                : Column(
                    children: [
                      formSubSectionTitle(
                          AppLocalizations.of(context).permanentaddress,
                          context),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                      CountryDropDownNew(
                          canweshowany: false,
                          selectedCountryId: selectedPRCountryId,
                          hintText: AppLocalizations.of(context).country,
                          onChanged: (String newValue) {
                            debugPrint('PR CountryDropDownNew $newValue');
                            setState(() {
                              selectedPRCountryId = newValue;
                            });
                          }),
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      ((selectedPRCountryId.isNotEmpty) &&
                              selectedPRCountryId == '1')
                          ? StateDropDownNew(
                              canweshowany: false,
                              hintText:
                                  '${AppLocalizations.of(context).state} *',
                              selectedStateId: selectedPRStateId,
                              onChanged: (String newValue) {
                                setState(() {
                                  selectedPRStateId = "";
                                });
                                reFreshMethod(newValue);
                              },
                              countryId: selectedPRCountryId,
                            )
                          : const SizedBox(),
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      (((selectedPRStateId.isNotEmpty) &&
                                  ((selectedPRStateId == '3193') ||
                                      (selectedPRStateId == '2'))) &&
                              selectedPRCountryId == '1')
                          ? CitiesDropDownNew(
                              canweshowany: false,
                              placeholdertext:
                                  AppLocalizations.of(context).city,
                              selectedCityId: selectedPRCityId,
                              onChanged: (String newValue) {
                                setState(() {
                                  selectedPRCityId = newValue;
                                });
                              },
                              stateId: selectedPRStateId,
                            )
                          : PPFormTextfield(
                              type: PPFormTextFieldType.custom,
                              hintText:
                                  '${AppLocalizations.of(context).address} *',
                              controller: prAddressController,
                              enableBorder: enabeldBorder,
                              focusedBorder: focusedBorder,
                            ),
                      const SizedBox(
                        height: kDefaultPadding,
                      ),
                      (((selectedPRCityId != '999')) &&
                              selectedPRCountryId == '1')
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: PPFormTextfield(
                                    type: PPFormTextFieldType.custom,
                                    hintText:
                                        '${AppLocalizations.of(context).cityortownorvillage} *',
                                    controller: prVillageController,
                                    enableBorder: enabeldBorder,
                                    focusedBorder: focusedBorder,
                                    isOptionalField: selectedPRCountryId != '1',
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: PPFormTextfield(
                                    type: PPFormTextFieldType.custom,
                                    hintText:
                                        '${AppLocalizations.of(context).pincode} *',
                                    controller: prPincodeController,
                                    enableBorder: enabeldBorder,
                                    focusedBorder: focusedBorder,
                                    isOptionalField: selectedPRCountryId != '1',
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox(),
                      const SizedBox(
                        height: kDefaultPadding / 2,
                      ),
                    ],
                  ),
            formSectionTitle(
                AppLocalizations.of(context).contactinformation, context),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: PPFormTextfield(
                    type: PPFormTextFieldType.mobilenumber,
                    hintText: '${AppLocalizations.of(context).mobileno} *',
                    controller: mobileController,
                    enableBorder: enabeldBorder,
                    focusedBorder: focusedBorder,
                    isReadOnly: (mobileController.text.length == 10),
                    maxLength: 10,
                    keyboardType: TextInputType.phone,
                  ),
                ),
                (mobileController.text.length == 10)
                    ? PPCTextButton(
                        titleText: AppLocalizations.of(context).update,
                        onClick: () {
                          debugPrint(
                              'Mobile number update ${mobileController.text}');
                          showDialog(
                              context: context,
                              builder: (context) {
                                return UpdateMobileNumberPopup(
                                  existingMobileNo: mobileController.text,
                                  onUpdate: (newMobileNumber) {
                                    debugPrint(
                                      'Mobile no updated $newMobileNumber',
                                    );
                                    mobileController.text = newMobileNumber;
                                    getDataFromAPI();
                                  },
                                );
                              });
                        },
                        titleColor: Colors.white,
                        borderColor: appThemeMerunColor,
                        bgColor: appThemeMerunColor,
                      )
                    : SizedBox.fromSize(),
              ],
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.email,
              hintText: AppLocalizations.of(context).emailid,
              controller: emailController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
              keyboardType: TextInputType.emailAddress,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.mobilenumber,
              hintText: AppLocalizations.of(context).alternatephoneno,
              controller: alternateMobileController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
              maxLength: 10,
              keyboardType: TextInputType.phone,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.mobilenumber,
              hintText:
                  '${AppLocalizations.of(context).familyorfriendsorothercontactperson} ${AppLocalizations.of(context).mobileno} *',
              controller: familyPersonMobileController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              maxLength: 10,
              keyboardType: TextInputType.phone,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.name,
              hintText:
                  '${AppLocalizations.of(context).familyorfriendsorothercontactperson} ${AppLocalizations.of(context).name}',
              controller: familyPersonNameController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            DropDownOption(
              selectedValue: selectedRelationship,
              titleLabel:
                  '${AppLocalizations.of(context).othercontactpersonrelationtobrideorgroom} *',
              valuesList: otherContactPersonRelationshipsList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (MyDropDownItemModel newValue) {
                setState(() {
                  selectedRelationship = newValue;
                });
              },
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            formSectionTitle(
                AppLocalizations.of(context).socialmediaaccountsinfo, context),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).enteryourfacebookurl,
              controller: facebookUrlController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            PPFormTextfield(
              type: PPFormTextFieldType.custom,
              hintText: AppLocalizations.of(context).enteryourlindedinurl,
              controller: linkedinurlController,
              enableBorder: enabeldBorder,
              focusedBorder: focusedBorder,
              isOptionalField: true,
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            SaveProfileButton(
              onClick: () {
                debugPrint('jiiiiiiiibroooooo');
                if (locationForm.currentState?.validate() ?? false) {
                  updateLocationandContactInformation(
                    regId: PPSingletonClass.instance.loggedInUser?.registerId ??
                        '',
                    pid:
                        PPSingletonClass.instance.loggedInUser?.profileId ?? '',
                    citizenship: selectedCitizenshipCountryId,
                    livingin: selectedCountryId,
                    state: selectedStateId,
                    status: selectedResidentStatus.value,
                    city: selectedCityId,
                    mobileNum1: mobileController.text,
                    countrycode1: '',
                    areacode1: '0',
                    phoneno1: alternateMobileController.text,
                    check1: '0',
                    profileDisplayStatus1: '0',
                    contactRelationship: selectedRelationship.value,
                    otherContactPersonPhonenum:
                        familyPersonMobileController.text,
                    contactPerson1: familyPersonNameController.text,
                    contactAddress1: '',
                    ref1Name1: '',
                    ref1Telnum1: '',
                    ref1address1: '',
                    ref2name1: '',
                    facebiiklink: facebookUrlController.text,
                    linkedinlink: linkedinurlController.text,
                    //town: villageController.text,
                    town: prVillageController.text,
                    //pincode: pincodeController.text,
                    pincode: prPincodeController.text,
                    istemppermentsame:
                        isPermanentAddressSameAsCurrent.toString(),
                    tempcountry: selectedPRCountryId,
                    // tempcountry:selectedCountryId,
                    tempState: selectedPRStateId,
                    tempCity: selectedPRCityId,
                    // tempTown: prVillageController.text,
                    tempTown: villageController.text,
                    // tempPincode: prPincodeController.text,
                    tempPincode: pincodeController.text,
                    tempAddress: addressController.text,

                    permaAddress: prAddressController.text,
                    email: emailController.text,
                  );
                }
              },
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
          ],
        ),
      ),
    );
  }
}

class EditProfileSectionForm extends StatefulWidget {
  const EditProfileSectionForm({
    super.key,
  });

  @override
  State<EditProfileSectionForm> createState() => _EditProfileSectionFormState();
}

class _EditProfileSectionFormState extends State<EditProfileSectionForm> {
  bool isBasicInfoSectionExpanded = false;
  bool isEducationDetailsExpanded = false;
  bool isFamilyDetailsExpanded = false;
  bool isSocioReligiousBgExpanded = false;
  bool isLifeStyleExpanded = false;
  bool isLocationInfoExpanded = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        children: [
          underLineText(context, AppLocalizations.of(context).editprofile),
          Text(
            // ''' Edit your profile as per your updated Information ''',
            AppLocalizations.of(context)
                .edityourprofileasperyourupdatedinformation,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).basicinformation,
            isExpanded: isBasicInfoSectionExpanded,
            onClick: () {
              setState(() {
                isBasicInfoSectionExpanded = !isBasicInfoSectionExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isBasicInfoSectionExpanded ? const BasicInfoForm() : const SizedBox(),
          //Education Details
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).educationaldetails,
            isExpanded: isEducationDetailsExpanded,
            onClick: () {
              setState(() {
                isEducationDetailsExpanded = !isEducationDetailsExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isEducationDetailsExpanded
              ? const EducationDetailsForm()
              : const SizedBox(),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).familydetails,
            isExpanded: isFamilyDetailsExpanded,
            onClick: () {
              setState(() {
                isFamilyDetailsExpanded = !isFamilyDetailsExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isFamilyDetailsExpanded
              ? const EPFamilyDetailsForm()
              : const SizedBox(),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).socioreligiousbackground,
            isExpanded: isSocioReligiousBgExpanded,
            onClick: () {
              setState(() {
                isSocioReligiousBgExpanded = !isSocioReligiousBgExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isSocioReligiousBgExpanded
              ? const SocioReligiousBackgroundForm()
              : const SizedBox(),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).lifestyle,
            isExpanded: isLifeStyleExpanded,
            onClick: () {
              setState(() {
                isLifeStyleExpanded = !isLifeStyleExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isLifeStyleExpanded ? const EPLifeStyleForm() : const SizedBox(),
          EditProfileSectionTitle(
            title: AppLocalizations.of(context).locationinformation,
            isExpanded: isLocationInfoExpanded,
            onClick: () {
              setState(() {
                isLocationInfoExpanded = !isLocationInfoExpanded;
              });
            },
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          isLocationInfoExpanded ? const EPLocationForm() : const SizedBox(),
        ],
      ),
    );
  }
}
