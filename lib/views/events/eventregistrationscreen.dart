import 'package:flutter/material.dart';
import 'package:pellipandiri/models/successmessageresponsemodel.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/pptextfield.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:intl/intl.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final eventRegistrationForm = GlobalKey<FormState>();

  // Basic Information
  final nameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final emailController = TextEditingController();
  final alternateMobileNumberController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final locationController = TextEditingController();
  final commentsController = TextEditingController();
  final subCasteController = TextEditingController();
  final gothrumController = TextEditingController();

  // Education & Employment
  final companyNameController = TextEditingController();
  final jobLocationController = TextEditingController();
  String selectedEducationId = '';

  // Family Details
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final fatherOccupationController = TextEditingController();
  final motherOccupationController = TextEditingController();
  final familyCurrentLivingController = TextEditingController();
  final familyHomeTownController = TextEditingController();

  // Location
  final currentLocationController = TextEditingController();
  final permanentLocationController = TextEditingController();
  bool sameAsCurrentLocation = false;

  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  String? currentLanguage;

  late MyDropDownItemModel selectedMaritalStatus;
  List<MyDropDownItemModel> maritalStatusList = [];

  late MyDropDownItemModel selectedPhysicalStatus;
  late MyDropDownItemModel selectedComplexion;

  // Height
  HeightModel? selectedHeight;

  // Currency
  late MyDropDownItemModel selectedCurrency;

  // Income
  IncomeTypeModel? selectedIncome;

  // Star and Rasi
  StarModel? selectedStar;
  RasiModel? selectedRasi;

  // Occupation
  WorkingEmployeeModel? selectedOccupation;
  final customOccupationController = TextEditingController();

  // Siblings
  int marriedBrothers = 0;
  int unmarriedBrothers = 0;
  int marriedSisters = 0;
  int unmarriedSisters = 0;

  // Religion and Caste
  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';

  // Country, State, City
  CountryModel? selectedCountry;
  StateModel? selectedState;
  CityModel? selectedCity;

  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    debugPrint('Events Registration Screen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {});
      }
      _updateGendersList('en');
      selectedGender = gendersList.first;
      currentLanguage = 'en';

      _updateMaritalStatus('en');
      selectedMaritalStatus = maritalStatusList.first;

      selectedPhysicalStatus = physicalStatusList.first;
      selectedComplexion = selfComplexionsList.first;
      selectedCurrency = currencyList.first;
    });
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

  void _updateMaritalStatus(String lang) {
    maritalStatusList = [
      MyDropDownItemModel(
        '1',
        (lang == 'en') ? 'Unmarried' : 'వివాహం కాలేదు',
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

  Future<void> submitEventRegistration() async {
    try {
      var params = {
        "name": nameController.text,
        "gender": selectedGender.value,
        "phone": mobileNumberController.text,
        "email": emailController.text,
        "marital_status": selectedMaritalStatus.value,
        "religion": selectedReligionId,
        "caste": selectedCasteId,
        "sub_caste": subCasteController.text,
        "dob": dateOfBirthController.text,
        "height": selectedHeight?.heightid ?? '',
        "complexion": selectedComplexion.value,
        "physical_status": selectedPhysicalStatus.value,
        "star": selectedStar?.starId ?? '',
        "rasi": selectedRasi?.raasiId ?? '',
        "gothram": gothrumController.text,
        "education": selectedEducationId,
        "occupation":
            selectedOccupation?.occupationId ?? customOccupationController.text,
        "company_name": companyNameController.text,
        "currency_type": selectedCurrency.value,
        "annual_income": selectedIncome?.incomeId ?? '',
        "job_location": jobLocationController.text,
        "father_name": fatherNameController.text,
        "father_occupation": fatherOccupationController.text,
        "mother_name": motherNameController.text,
        "mother_occupation": motherOccupationController.text,
        "married_brothers": marriedBrothers.toString(),
        "unmarried_brothers": unmarriedBrothers.toString(),
        "married_sisters": marriedSisters.toString(),
        "unmarried_sisters": unmarriedSisters.toString(),
        "family_living": familyCurrentLivingController.text,
        "family_hometown": familyHomeTownController.text,
        "current_location": currentLocationController.text,
        "permanent_location": permanentLocationController.text,
        "alt_phone": alternateMobileNumberController.text,
        "comment": commentsController.text,
        "lang": ApiConstants.languageId,
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      EasyLoading.show();

      Response baseResponse = await apiService.post(
        ApiConstants.eventsReg,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      SaveRecordResponse2 successResponse = SaveRecordResponse2.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        clearForm();
        EasyLoading.showSuccess(successResponse.data?.first.the1 ?? '');
        gotoEventsPage();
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

  void clearForm() {
    selectedCasteId = '';
    selectedReligionId = '';
    selectedSubCasteId = '';
    selectedGender = gendersList.first;
    selectedMaritalStatus = maritalStatusList.first;
    nameController.text = '';
    mobileNumberController.text = '';
    emailController.text = '';
    alternateMobileNumberController.text = '';
    locationController.text = '';
    commentsController.text = '';
    dateOfBirthController.text = '';
    subCasteController.text = '';
    gothrumController.text = '';
    companyNameController.text = '';
    jobLocationController.text = '';
    fatherNameController.text = '';
    motherNameController.text = '';
    fatherOccupationController.text = '';
    motherOccupationController.text = '';
    familyCurrentLivingController.text = '';
    familyHomeTownController.text = '';
    currentLocationController.text = '';
    permanentLocationController.text = '';
    customOccupationController.text = '';
    setState(() {
      eventRegistrationForm.currentState!.reset();
      selectedHeight = null;
      selectedStar = null;
      selectedRasi = null;
      selectedOccupation = null;
      selectedIncome = null;
      selectedCountry = null;
      selectedState = null;
      selectedCity = null;
      marriedBrothers = 0;
      unmarriedBrothers = 0;
      marriedSisters = 0;
      unmarriedSisters = 0;
      sameAsCurrentLocation = false;
    });
  }

  void gotoEventsPage() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;

    if (newLang != currentLanguage) {
      _updateGendersList(newLang);
      _updateMaritalStatus(newLang);
      currentLanguage = newLang;
    }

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

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const PellipandiriAppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Form(
              key: eventRegistrationForm,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: titleWithDecorationBottom(
                          context, AppLocalizations.of(context).events),
                    ),

                    // Basic Information Section
                    formSectionTitle("Basic Information", context),

                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      controller: nameController,
                      hintText: "${AppLocalizations.of(context).name}*",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),

                    DropDownOption(
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        titleLabel: "${AppLocalizations.of(context).gender}*",
                        selectedValue: selectedGender,
                        valuesList: gendersList,
                        onChanged: (MyDropDownItemModel newValue) {
                          setState(() {
                            selectedGender = newValue;
                          });
                        }),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      hintText: "${AppLocalizations.of(context).dateofbirth}*",
                      controller: dateOfBirthController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now()
                              .subtract(const Duration(days: 365 * 18)),
                          firstDate: DateTime(1950),
                          lastDate: DateTime.now(),
                        );
                        if (pickedDate != null) {
                          String formattedDate =
                              DateFormat('dd-MM-yyyy').format(pickedDate);
                          setState(() {
                            dateOfBirthController.text = formattedDate;
                          });
                        }
                      },
                      isReadOnly: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    DropDownOption(
                        errorMessage: AppLocalizations.of(context).pleaseselect,
                        titleLabel:
                            "${AppLocalizations.of(context).maritalstatus}*",
                        selectedValue: selectedMaritalStatus,
                        valuesList: maritalStatusList,
                        onChanged: (MyDropDownItemModel newValue) {
                          setState(() {
                            selectedMaritalStatus = newValue;
                          });
                        }),

                    const SizedBox(height: kDefaultPadding / 2),

                    ReligionSelectionWidget(onSelection: (
                      religionId,
                      casteId,
                      subCasteId,
                      religionName,
                      casteName,
                      subCastename,
                    ) {
                      selectedCasteId = casteId;
                      selectedReligionId = religionId;
                      selectedSubCasteId = subCasteId;
                      debugPrint(
                        'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
                      );
                      if (mounted) {
                        setState(() {});
                      }
                    }),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: subCasteController,
                      hintText: AppLocalizations.of(context).subcaste,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      controller: mobileNumberController,
                      hintText: "${AppLocalizations.of(context).mobilenumber}*",
                      enableBorder: enabeldBorder,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      focusedBorder: focusedBorder,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.mobilenumber,
                      controller: alternateMobileNumberController,
                      hintText: "Alternative Number",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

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

                    const SizedBox(height: kDefaultPadding / 2),

                    DropDownOption(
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

                    const SizedBox(height: kDefaultPadding / 2),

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

                    const SizedBox(height: kDefaultPadding / 2),

                    // Star
                    StarsDropDown(
                      onChanged: (StarModel newValue) {
                        setState(() {
                          selectedStar = newValue;
                        });
                      },
                      selectedOption: selectedStar,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Rasi
                    RasisDropDown(
                      onChanged: (RasiModel newValue) {
                        setState(() {
                          selectedRasi = newValue;
                        });
                      },
                      selectedOption: selectedRasi,
                      hintText: "Rasi",
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: gothrumController,
                      hintText: AppLocalizations.of(context).gothram,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    // Education & Employment Details Section
                    formSectionTitle("Education & Employment Details", context),

                    EducationsDropDown(
                      onChanged: (String newValue) {
                        setState(() {
                          selectedEducationId = newValue;
                        });
                      },
                      selectedOptionId: selectedEducationId,
                      placeholdertext:
                          "${AppLocalizations.of(context).education}*",
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Occupation
                    WorkingEmployeeDropDown(
                      onChanged: (WorkingEmployeeModel newValue) {
                        setState(() {
                          selectedOccupation = newValue;
                        });
                      },
                      selectedOption: selectedOccupation,
                      employementStatus: "Working",
                      hintText: "${AppLocalizations.of(context).occupation}*",
                      canweshowany: false,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Custom Occupation (if not in list)
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: customOccupationController,
                      hintText: "Custom Occupation (If not listed above)",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: companyNameController,
                      hintText: AppLocalizations.of(context).companyname,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    DropDownOption(
                      selectedValue: selectedCurrency,
                      titleLabel: "Currency Type*",
                      valuesList: currencyList,
                      errorMessage: AppLocalizations.of(context).pleaseselect,
                      onChanged: (MyDropDownItemModel newValue) {
                        setState(() {
                          selectedCurrency = newValue;
                        });
                      },
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    IncomeTypesDropDown(
                      onChanged: (IncomeTypeModel newValue) {
                        setState(() {
                          selectedIncome = newValue;
                        });
                      },
                      selectedOption: selectedIncome,
                      hintText: "${AppLocalizations.of(context).annualincome}*",
                      incomeType: "income",
                      canweshowany: false,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: jobLocationController,
                      hintText: "Job Location",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    // Family Details Section
                    formSectionTitle("Family Details", context),

                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      controller: fatherNameController,
                      hintText: AppLocalizations.of(context).fathername,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: fatherOccupationController,
                      hintText: "Father Occupation",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.name,
                      controller: motherNameController,
                      hintText: AppLocalizations.of(context).mothername,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: motherOccupationController,
                      hintText: "Mother Occupation",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding),

                    // Siblings Section
                    Text(
                      "Siblings",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Brothers:",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildCounterWithLabel("Married", marriedBrothers,
                            (value) {
                          setState(() {
                            marriedBrothers = value;
                          });
                        }),
                        const SizedBox(width: 20),
                        _buildCounterWithLabel("Unmarried", unmarriedBrothers,
                            (value) {
                          setState(() {
                            unmarriedBrothers = value;
                          });
                        }),
                      ],
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Sisters:",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _buildCounterWithLabel("Married", marriedSisters,
                            (value) {
                          setState(() {
                            marriedSisters = value;
                          });
                        }),
                        const SizedBox(width: 20),
                        _buildCounterWithLabel("Unmarried", unmarriedSisters,
                            (value) {
                          setState(() {
                            unmarriedSisters = value;
                          });
                        }),
                      ],
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: familyCurrentLivingController,
                      hintText:
                          AppLocalizations.of(context).familycurrentliving,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: familyHomeTownController,
                      hintText: AppLocalizations.of(context).familyhometown,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                    ),

                    // Location Section
                    formSectionTitle("Location", context),

                    // Current Location
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: currentLocationController,
                      hintText: "Current Location*",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Same as current checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: sameAsCurrentLocation,
                          onChanged: (value) {
                            setState(() {
                              sameAsCurrentLocation = value ?? false;
                              if (sameAsCurrentLocation) {
                                permanentLocationController.text =
                                    currentLocationController.text;
                              }
                            });
                          },
                        ),
                        Text(
                          "Same as current location",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    // Permanent Location
                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: permanentLocationController,
                      hintText: "Permanent Location*",
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isReadOnly: sameAsCurrentLocation,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.email,
                      controller: emailController,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: kDefaultPadding / 2),

                    PPFormTextfield(
                      type: PPFormTextFieldType.custom,
                      controller: commentsController,
                      hintText: AppLocalizations.of(context).comments,
                      enableBorder: enabeldBorder,
                      focusedBorder: focusedBorder,
                      isOptionalField: true,
                      maxLines: 3,
                    ),

                    const SizedBox(height: kDefaultPadding),

                    PPCTextButton(
                        bgColor: appThemeMerunColor,
                        titleColor: appThemeYellowBgColor,
                        borderColor: appThemeMerunColor,
                        titleText: AppLocalizations.of(context).submit,
                        onClick: () {
                          debugPrint('Submit event registration tapped');

                          if (eventRegistrationForm.currentState!.validate()) {
                            submitEventRegistration();
                          }
                        }),

                    const SizedBox(height: kDefaultPadding),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCounterWithLabel(
      String label, int count, Function(int) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(label),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: count > 0 ? () => onChanged(count - 1) : null,
            ),
            Text(count.toString()),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => onChanged(count + 1),
            ),
          ],
        ),
      ],
    );
  }
}

Widget formSectionTitle(String title, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 5.0),
          height: 1.0,
          color: Colors.grey[300],
        ),
      ],
    ),
  );
}
