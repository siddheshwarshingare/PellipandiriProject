import 'dart:math';
import 'package:age_calculator/age_calculator.dart';
import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/commomtextfield.dart';
import 'package:pellipandiri/parichyavedikaevent/eventhomescreen.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/dateofbirthtextfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfieldsnew.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/views/sidemenu/sidemenuwidget.dart';

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen>
    with SingleTickerProviderStateMixin {
  // Animation Controller
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Form Controllers
  final registrationForm = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final eppUserpasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final ageController = TextEditingController();
  final placeOfBirthController = TextEditingController();
  final timeOfBirthController = TextEditingController();
  final weightController = TextEditingController();
  final typeOfDisability = TextEditingController();
  final qualificationController = TextEditingController();
  final companyNameController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final familyCurrentlyLivingController = TextEditingController();
  final homeTownController = TextEditingController();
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
  final healthInfo = TextEditingController();
  final gothramorGotraController = TextEditingController();
  final locationController = TextEditingController();
  final usernameController = TextEditingController();
  final jobLocationController = TextEditingController();
  final occupationInputController = TextEditingController();

  // State Variables
  bool isPermanentAddressSameAsCurrent = false;
  bool hidePassword = true;
  String? currentLanguage;

  // Selection Variables
  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  MyDropDownItemModel selectedMaritalStatus = maritalStatusList.first;
  MyDropDownItemModel selectedRegisteredBy = registerByList.first;
  MyDropDownItemModel selectedComplexion = selfComplexionsList.first;
  MyDropDownItemModel selectedBloogGroup = bloodGroupsList.first;
  MyDropDownItemModel selectedBodyType = selfBodyTypeList.first;
  MyDropDownItemModel selectedPhysicalStatus = physicalStatusList.first;

  // Initialize currency and resident status properly
  MyDropDownItemModel? selectedCurrencyID;
  List<MyDropDownItemModel> currencyList = [];
  MyDropDownItemModel? selectedResidentStatus;
  List<MyDropDownItemModel> residentStatusList = [];

  // ID Variables
  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedStarId = '';
  String selectedEducationId = '';
  String selectedFatherOccupationId = '';
  String selectedMotherOccupationId = '';
  String selectedOccupationId = '';
  String selectedDenimonationSubsectId = '';
  String selectedDenominationSubsectId = '';
  String selectedAnnualIncomeId = '';
  String selectedCountryId = '';
  String selectedStateId = '';
  String selectedCityId = '';
  String selectedRasiId = '';
  String selectedCitizenshipCountryName = '';
  String selectedCitizenshipCountryId = '';
  String selectedPRCountryId = '';
  String selectedPRStateId = '';
  String selectedPRCityId = '';

  // Other Variables
  List<String> selectedCasteIds = [];
  List<String> selectedKnowLanguages = [];
  List<String> noOfChildrenList =
      List<String>.generate(10, (counter) => "$counter");
  String selectedNoOfChildren = '0';
  HeightModel? selectedHeight;
  LanguageModel? selectedMotherTongue;

  // Widget Keys
  int denominationSubsectWidgetKey = Random().nextInt(1000) + 100;
  int incomewidgetKey = Random().nextInt(100);
  int casteWidgetKey = Random().nextInt(100);

  // Sibling counters
  int marriedBrothers = 0;
  int unmarriedBrothers = 0;
  int marriedSisters = 0;
  int unmarriedSisters = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _updateGendersList('en');
    selectedGender = gendersList.first;
    currentLanguage = 'en';

    // Initialize currency list and selected currency
    currencyUpdatelist(lang);
    updatecitizenlist(lang);

    _animationController.forward();
    debugPrint('Event Registration Form');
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
  void dispose() {
    _animationController.dispose();
    // Dispose all controllers
    nameController.dispose();
    passwordController.dispose();
    eppUserpasswordController.dispose();
    confirmPasswordController.dispose();
    dateOfBirthController.dispose();
    ageController.dispose();
    placeOfBirthController.dispose();
    timeOfBirthController.dispose();
    weightController.dispose();
    typeOfDisability.dispose();
    qualificationController.dispose();
    companyNameController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    familyCurrentlyLivingController.dispose();
    homeTownController.dispose();
    addressController.dispose();
    prAddressController.dispose();
    villageController.dispose();
    pincodeController.dispose();
    prVillageController.dispose();
    prPincodeController.dispose();
    mobileController.dispose();
    emailController.dispose();
    alternateMobileController.dispose();
    familyPersonMobileController.dispose();
    familyPersonNameController.dispose();
    healthInfo.dispose();
    gothramorGotraController.dispose();
    locationController.dispose();
    usernameController.dispose();
    jobLocationController.dispose();
    occupationInputController.dispose();
    super.dispose();
  }

  void _updateGendersList(String lang) {
    gendersList = [
      MyDropDownItemModel('M', (lang == 'en') ? 'Male' : 'పురుషుడు'),
      MyDropDownItemModel('F', (lang == 'en') ? 'Female' : 'స్త్రీ'),
    ];
    setState(() {
      selectedGender = gendersList.first;
    });
  }

  void reFreshMethodForCurrentAddress(String value) {
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        selectedStateId = value;
      });
    });
  }

  void reFreshMethod(String value) {
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        selectedPRStateId = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    String newLang = AppLocalizations.of(context).localeName;
    if (newLang != currentLanguage) {
      _updateGendersList(newLang);
      currentLanguage = newLang;
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    appThemeMerunColor.withValues(alpha: 0.8),
                    appThemeMerunColor,
                  ],
                ),
              ),
            ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  _buildCustomAppBar(),

                  // Main form content
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 10),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                        child: Container(
                          width: double.infinity,
                          color: Colors.white,
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: _buildRegistrationForm(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
          Expanded(
            child: Center(
              child: Text(
                AppLocalizations.of(context).fillyourdetails,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: registrationForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            // _buildHeaderSection(),
            // const SizedBox(height: 32),

            // Basic Information Section
            _buildBasicInfoSection(),
            const SizedBox(height: 24),

            // Personal Details Section
            _buildPersonalDetailsSection(),
            const SizedBox(height: 24),

            // Education & Employment Section
            _buildEducationEmploymentSection(),
            const SizedBox(height: 24),

            // Family Details Section
            _buildFamilyDetailsSection(),
            const SizedBox(height: 24),

            // Location Section
            _buildLocationSection(),
            const SizedBox(height: 32),

            // Submit Section
            _buildSubmitSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appThemeMerunColor.withValues(alpha: 0.1),
            Colors.purple.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: appThemeMerunColor.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(Icons.person_add_rounded, size: 48, color: appThemeMerunColor),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).fillyourdetails,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: appThemeMerunColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Complete your profile for Parichaya Vedika event registration',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfoSection() {
    return _buildSection(
      title: AppLocalizations.of(context).basicinformation,
      icon: Icons.person_outline,
      children: [
        // Name
        _buildSectionTitle('${AppLocalizations.of(context).name}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: nameController,
          hintText: AppLocalizations.of(context).enteryourname,
          prefixIcon: Icons.person_outline,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Password
        _buildSectionTitle(
            '${AppLocalizations.of(context).createyourpassword}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: passwordController,
          hintText: AppLocalizations.of(context).createyourpassword,
          prefixIcon: Icons.lock_outline,
          obscureText: hidePassword,
          suffixIcon: hidePassword ? Icons.visibility : Icons.visibility_off,
          onTap: () => setState(() => hidePassword = !hidePassword),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter password';
            }
            if (value.length < 6) {
              return 'Password must be at least 6 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Confirm Password
        _buildSectionTitle('${AppLocalizations.of(context).confirmpassword}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: confirmPasswordController,
          hintText: AppLocalizations.of(context).confirmpassword,
          prefixIcon: Icons.lock_outline,
          obscureText: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please confirm password';
            }
            if (value != passwordController.text) {
              return 'Passwords do not match';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Phone Number
        _buildSectionTitle('${AppLocalizations.of(context).mobileno}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: mobileController,
          hintText: AppLocalizations.of(context).mobileno,
          prefixIcon: Icons.phone_android,
          keyboardType: TextInputType.phone,
          maxLength: 10,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter mobile number';
            }
            if (value.length != 10) {
              return 'Please enter valid 10-digit mobile number';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Alternative Number
        _buildSectionTitle(AppLocalizations.of(context).alternatephoneno),
        const SizedBox(height: 8),
        CommonTextField(
          controller: alternateMobileController,
          hintText: AppLocalizations.of(context).alternatephoneno,
          prefixIcon: Icons.phone,
          keyboardType: TextInputType.phone,
          maxLength: 10,
        ),
        const SizedBox(height: 16),

        // Email
        _buildSectionTitle('${AppLocalizations.of(context).emailid}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: emailController,
          hintText: AppLocalizations.of(context).emailid,
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter email';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Please enter valid email';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPersonalDetailsSection() {
    return _buildSection(
      title: 'Personal Details',
      icon: Icons.person,
      children: [
        // Gender and Marital Status
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('${AppLocalizations.of(context).gender}*'),
                  const SizedBox(height: 8),
                  _buildGenderSelector(),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(
                      '${AppLocalizations.of(context).maritalstatus}*'),
                  const SizedBox(height: 8),
                  _buildMaritalStatusSelector(),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Date of Birth
        _buildSectionTitle('${AppLocalizations.of(context).dateofbirth}*'),
        const SizedBox(height: 8),
        DateOfBirthField(
          dOBController: dateOfBirthController,
          hintText: AppLocalizations.of(context).dateofbirth,
          enableBorder: _buildEnabledBorder(),
          focusedBorder: _buildFocusedBorder(),
          initialDateTime: DateTime((DateTime.now().year -
                  ((selectedGender == gendersList.first) ? 21 : 18))
              .toInt()),
          minAge: (selectedGender == gendersList.first) ? 21 : 18,
          onEditingComplete: () => _calculateAge(),
          onSaved: (newValue) => _calculateAge(),
        ),
        const SizedBox(height: 16),

        // Religion Selection
        _buildSectionTitle('${AppLocalizations.of(context).religion}*'),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),

        // Caste Selection
        if (selectedReligionId.isNotEmpty && selectedReligionId != '20') ...[
          _buildSectionTitle('${AppLocalizations.of(context).caste}*'),
          const SizedBox(height: 8),
          CastesDropDownNew(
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
          ),
          const SizedBox(height: 16),
        ],

        // Sub-caste Selection
        if ((selectedReligionId == '2' || selectedReligionId == '3')) ...[
          _buildSectionTitle('Sub-caste'),
          const SizedBox(height: 8),
          DenominationsDropDownNew(
            canweshowany: false,
            key: Key(denominationSubsectWidgetKey.toString()),
            onChanged: (newValue) {
              setState(() {
                selectedDenimonationSubsectId = newValue;
              });
            },
            religionId: selectedReligionId,
            selectedSubCasteId: selectedDenimonationSubsectId,
          ),
          const SizedBox(height: 16),
        ],

        // Height and Complexion
        _buildSectionTitle('${AppLocalizations.of(context).height}*'),
        const SizedBox(height: 8),
        HeightDropDown(
          onChanged: (HeightModel newValue) {
            setState(() {
              selectedHeight = newValue;
            });
          },
          selectedOption: selectedHeight,
          placeholdertext: AppLocalizations.of(context).height,
        ),
        const SizedBox(width: 16),
        _buildSectionTitle(AppLocalizations.of(context).complexion),
        const SizedBox(height: 8),
        _buildComplexionSelector(),
        const SizedBox(height: 16),

        // Physical Status
        _buildSectionTitle('${AppLocalizations.of(context).physicalstatus}*'),
        const SizedBox(height: 8),
        _buildPhysicalStatusSelector(),
        const SizedBox(height: 16),

        // Star and Rasi
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Star'),
            const SizedBox(height: 8),
            StarsDropDownNew(
              onChanged: (String newValue) {
                setState(() {
                  selectedStarId = newValue;
                });
              },
              selectedOptionId: selectedStarId,
            ),
          ],
        ),
        const SizedBox(width: 16),
        _buildSectionTitle('Rasi'),
        const SizedBox(height: 8),
        RasisDropDownNew(
          hintText: AppLocalizations.of(context).raasizodiachint,
          onChanged: (String newValue) {
            setState(() {
              selectedRasiId = newValue;
            });
          },
          selectedOptionId: selectedRasiId,
        ),
        const SizedBox(height: 16),

        // Gothram
        _buildSectionTitle(AppLocalizations.of(context).gothramorgotra),
        const SizedBox(height: 8),
        CommonTextField(
          controller: gothramorGotraController,
          hintText: AppLocalizations.of(context).gothramorgotra,
          prefixIcon: Icons.family_restroom,
        ),
      ],
    );
  }

  Widget _buildEducationEmploymentSection() {
    return _buildSection(
      title: 'Education & Employment Details',
      icon: Icons.school,
      children: [
        // Education
        _buildSectionTitle('${AppLocalizations.of(context).education}*'),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),

        // Qualification
        _buildSectionTitle('${AppLocalizations.of(context).qualification}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: qualificationController,
          hintText: AppLocalizations.of(context).qualification,
          prefixIcon: Icons.school,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter qualification';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Occupation
        _buildSectionTitle('Occupation*'),
        const SizedBox(height: 8),
        OccupationsDropDownNew(
          canweshowany: false,
          hintText: 'Select Occupation',
          onChanged: (String newValue) {
            setState(() {
              selectedOccupationId = newValue;
            });
          },
          selectedOptionId: selectedOccupationId,
        ),
        const SizedBox(height: 16),

        // Occupation Input Field (if not listed)
        _buildSectionTitle('Occupation (If not listed above)'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: occupationInputController,
          hintText: 'Enter your occupation if not listed',
          prefixIcon: Icons.work,
        ),
        const SizedBox(height: 16),

        // Company Name
        _buildSectionTitle('${AppLocalizations.of(context).companyname}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: companyNameController,
          hintText: AppLocalizations.of(context).companyname,
          prefixIcon: Icons.business,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter company name';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Currency Type and Annual Income
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Currency Type*'),
            const SizedBox(height: 8),
            _buildCurrencySelector(),
          ],
        ),
        const SizedBox(width: 16),
        _buildSectionTitle('Annual Income*'),
        const SizedBox(height: 8),
        IncomeTypesDropDownNew(
          canweshowany: false,
          incomeType: selectedCurrencyID?.value ?? 'INR',
          key: Key(incomewidgetKey.toString()),
          onChanged: (String newValue) {
            setState(() {
              selectedAnnualIncomeId = newValue;
            });
          },
          selectedOptionId: selectedAnnualIncomeId,
          hintText: AppLocalizations.of(context).income,
        ),
        const SizedBox(height: 16),

        // Job Location
        _buildSectionTitle('Job Location'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: jobLocationController,
          hintText: 'Enter job location',
          prefixIcon: Icons.location_on,
        ),
      ],
    );
  }

  Widget _buildFamilyDetailsSection() {
    return _buildSection(
      title: 'Family Details',
      icon: Icons.family_restroom,
      children: [
        // Father Name and Occupation
        _buildSectionTitle(
            '${AppLocalizations.of(context).father} ${AppLocalizations.of(context).name}'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: fatherNameController,
          hintText:
              '${AppLocalizations.of(context).father} ${AppLocalizations.of(context).name}',
          prefixIcon: Icons.person,
        ),
        const SizedBox(height: 16),

        _buildSectionTitle(AppLocalizations.of(context).fathersoccupation),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),

        // Mother Name and Occupation
        _buildSectionTitle(
            '${AppLocalizations.of(context).mother} ${AppLocalizations.of(context).name}'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: motherNameController,
          hintText:
              '${AppLocalizations.of(context).mother} ${AppLocalizations.of(context).name}',
          prefixIcon: Icons.person,
        ),
        const SizedBox(height: 16),

        _buildSectionTitle(AppLocalizations.of(context).mothersoccupation),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),

        // Siblings Section
        _buildSiblingsSection(),
        const SizedBox(height: 16),

        // Family Current Living
        _buildSectionTitle(
            '${AppLocalizations.of(context).familycurrentliving}*'),
        const SizedBox(height: 8),
        CommonTextField(
          controller: familyCurrentlyLivingController,
          hintText: AppLocalizations.of(context).familycurrentliving,
          prefixIcon: Icons.home,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter family current living';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Family Home Town
        _buildSectionTitle(AppLocalizations.of(context).familyhometown),
        const SizedBox(height: 8),
        CommonTextField(
          controller: homeTownController,
          hintText: AppLocalizations.of(context).familyhometown,
          prefixIcon: Icons.location_city,
        ),
      ],
    );
  }

  Widget _buildSiblingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Siblings Details',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: appThemeMerunColor,
          ),
        ),
        const SizedBox(height: 16),

        // Brothers
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Brothers (Married)',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  _buildCounterWidget(marriedBrothers,
                      (value) => setState(() => marriedBrothers = value)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Brothers (Unmarried)',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  _buildCounterWidget(unmarriedBrothers,
                      (value) => setState(() => unmarriedBrothers = value)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Sisters
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sisters (Married)',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  _buildCounterWidget(marriedSisters,
                      (value) => setState(() => marriedSisters = value)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sisters (Unmarried)',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  _buildCounterWidget(unmarriedSisters,
                      (value) => setState(() => unmarriedSisters = value)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCounterWidget(int value, Function(int) onChanged) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: value > 0 ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove),
            iconSize: 20,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(value.toString(),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          IconButton(
            onPressed: () => onChanged(value + 1),
            icon: const Icon(Icons.add),
            iconSize: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return _buildSection(
      title: 'Location',
      icon: Icons.location_on,
      children: [
        // Current Location
        _buildSectionTitle('Current Location'),
        const SizedBox(height: 8),

        // Country
        CountryDropDownNew(
          canweshowany: false,
          hintText: AppLocalizations.of(context).country,
          selectedCountryId: selectedCountryId,
          onChanged: (String newvalue) {
            setState(() {
              selectedCountryId = newvalue;
            });
          },
        ),
        const SizedBox(height: 16),

        // State (if India)
        if (selectedCountryId == '1') ...[
          StateDropDownNew(
            canweshowany: false,
            selectedStateId: selectedStateId,
            onChanged: (String newValue) {
              setState(() {
                selectedStateId = "";
              });
              reFreshMethodForCurrentAddress(newValue);
            },
            countryId: selectedCountryId,
            hintText: '${AppLocalizations.of(context).state}*',
          ),
          const SizedBox(height: 16),
        ],

        // City (if specific states)
        if (selectedStateId.isNotEmpty &&
            (selectedStateId == '3193' || selectedStateId == '2') &&
            selectedCountryId == '1') ...[
          CitiesDropDownNew(
            canweshowany: false,
            placeholdertext: AppLocalizations.of(context).city,
            selectedCityId: selectedCityId,
            onChanged: (String newValue) {
              setState(() {
                selectedCityId = newValue;
              });
            },
            stateId: selectedStateId,
          ),
          const SizedBox(height: 16),
        ] else if (selectedCountryId.isNotEmpty &&
            selectedCountryId != '1') ...[
          CommonTextField(
            controller: addressController,
            hintText: '${AppLocalizations.of(context).address}*',
            prefixIcon: Icons.location_on,
            validator: (value) {
              if (selectedCountryId != '1' &&
                  (value == null || value.isEmpty)) {
                return 'Please enter address';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
        ],

        // Village and Pincode (if India)
        if (selectedCountryId == '1') ...[
          Row(
            children: [
              Expanded(
                child: CommonTextField(
                  controller: villageController,
                  hintText:
                      '${AppLocalizations.of(context).cityortownorvillage}*',
                  prefixIcon: Icons.location_city,
                  validator: (value) {
                    if (selectedCountryId == '1' &&
                        (value == null || value.isEmpty)) {
                      return 'Please enter city/town/village';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CommonTextField(
                  controller: pincodeController,
                  hintText: '${AppLocalizations.of(context).pincode}*',
                  prefixIcon: Icons.pin_drop,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  validator: (value) {
                    if (selectedCountryId == '1' &&
                        (value == null || value.isEmpty)) {
                      return 'Please enter pincode';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],

        // Permanent Address Checkbox
        Row(
          children: [
            Checkbox(
              value: isPermanentAddressSameAsCurrent,
              activeColor: appThemeMerunColor,
              onChanged: (newValue) {
                setState(() {
                  isPermanentAddressSameAsCurrent = newValue ?? false;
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
                    prVillageController.clear();
                    prPincodeController.clear();
                    prAddressController.clear();
                  }
                });
              },
            ),
            Expanded(
              child: Text(
                AppLocalizations.of(context).permanentaddresssameascurrent,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Permanent Address (if different)
        if (!isPermanentAddressSameAsCurrent) ...[
          _buildSectionTitle('Permanent Location'),
          const SizedBox(height: 8),
          _buildPermanentAddressSection(),
        ],
      ],
    );
  }

  Widget _buildPermanentAddressSection() {
    return Column(
      children: [
        // PR Country
        CountryDropDownNew(
          canweshowany: false,
          selectedCountryId: selectedPRCountryId,
          hintText: AppLocalizations.of(context).country,
          onChanged: (String newValue) {
            setState(() {
              selectedPRCountryId = newValue;
            });
          },
        ),
        const SizedBox(height: 16),

        // PR State (if India)
        if (selectedPRCountryId == '1') ...[
          StateDropDownNew(
            canweshowany: false,
            hintText: '${AppLocalizations.of(context).state}*',
            selectedStateId: selectedPRStateId,
            onChanged: (String newValue) {
              setState(() {
                selectedPRStateId = "";
              });
              reFreshMethod(newValue);
            },
            countryId: selectedPRCountryId,
          ),
          const SizedBox(height: 16),
        ],

        // PR City (if specific states)
        if (selectedPRStateId.isNotEmpty &&
            (selectedPRStateId == '3193' || selectedPRStateId == '2') &&
            selectedPRCountryId == '1') ...[
          CitiesDropDownNew(
            canweshowany: false,
            placeholdertext: AppLocalizations.of(context).city,
            selectedCityId: selectedPRCityId,
            onChanged: (String newValue) {
              setState(() {
                selectedPRCityId = newValue;
              });
            },
            stateId: selectedPRStateId,
          ),
          const SizedBox(height: 16),
        ] else if (selectedPRCountryId.isNotEmpty &&
            selectedPRCountryId != '1') ...[
          CommonTextField(
            controller: prAddressController,
            hintText: '${AppLocalizations.of(context).address}*',
            prefixIcon: Icons.location_on,
          ),
          const SizedBox(height: 16),
        ],

        // PR Village and Pincode (if India)
        if (selectedPRCountryId == '1') ...[
          Row(
            children: [
              Expanded(
                child: CommonTextField(
                  controller: prVillageController,
                  hintText:
                      '${AppLocalizations.of(context).cityortownorvillage}*',
                  prefixIcon: Icons.location_city,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CommonTextField(
                  controller: prPincodeController,
                  hintText: '${AppLocalizations.of(context).pincode}*',
                  prefixIcon: Icons.pin_drop,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildSubmitSection() {
    return Column(
      children: [
        // Already EPP User Section
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Column(
            children: [
              Text(
                AppLocalizations.of(context).alreadyeppuser,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: appThemeMerunColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _showLoginDialog(context),
                child: const Text('Click to Sync',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Submit Button
        Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [appThemeMerunColor, appThemeMerunColor.withOpacity(0.8)],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: appThemeMerunColor.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                if (registrationForm.currentState?.validate() ?? false) {
                  // Handle form submission
                  _submitForm();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Please fill all required fields')),
                  );
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.send, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      AppLocalizations.of(context).submit,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Helper Methods
  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: appThemeMerunColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: appThemeMerunColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: appThemeMerunColor,
      ),
    );
  }

  OutlineInputBorder _buildEnabledBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
  }

  OutlineInputBorder _buildFocusedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: appThemeMerunColor, width: 2),
    );
  }

  Widget _buildGenderSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedGender,
          items: gendersList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedGender = newValue;
              });
            }
          },
          icon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
        ),
      ),
    );
  }

  Widget _buildMaritalStatusSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedMaritalStatus,
          items: maritalStatusList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedMaritalStatus = newValue;
              });
            }
          },
          icon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
        ),
      ),
    );
  }

  Widget _buildComplexionSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedComplexion,
          items: selfComplexionsList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedComplexion = newValue;
              });
            }
          },
          icon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
        ),
      ),
    );
  }

  Widget _buildPhysicalStatusSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedPhysicalStatus,
          items: physicalStatusList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedPhysicalStatus = newValue;
              });
            }
          },
          icon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
        ),
      ),
    );
  }

  Widget _buildCurrencySelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDropDownItemModel>(
          isExpanded: true,
          value: selectedCurrencyID,
          items: currencyList.map((MyDropDownItemModel item) {
            return DropdownMenuItem<MyDropDownItemModel>(
              value: item,
              child: Text(item.label),
            );
          }).toList(),
          onChanged: (MyDropDownItemModel? newValue) {
            if (newValue != null) {
              setState(() {
                selectedCurrencyID = newValue;
                incomewidgetKey += 1;
                selectedAnnualIncomeId = '';
              });
            }
          },
          icon: Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor),
        ),
      ),
    );
  }

  void _calculateAge() {
    if (dateOfBirthController.text.length > 3) {
      DateTime birthday =
          DateFormat('dd-MMMM-yyyy').parse(dateOfBirthController.text);
      DateDuration ageDuration = AgeCalculator.age(birthday);
      ageController.text =
          '${ageDuration.years} ${AppLocalizations.of(context).yrs}';
    }
  }

  void _submitForm() {
    // Handle form submission logic here
    debugPrint('Form submitted successfully');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration submitted successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PPSingletonClass.instance.userLanguageCode == 'en'
                    ? Image.asset('assets/eplogormbg.png')
                    : Image.asset('assets/eptelugulogoremovebg.png'),
                const SizedBox(height: 16),
                CommonTextField(
                  controller: usernameController,
                  hintText: AppLocalizations.of(context).profileidmobilenumber,
                  prefixIcon: Icons.person,
                  maxLength: 10,
                ),
                const SizedBox(height: 16),
                CommonTextField(
                  controller: eppUserpasswordController,
                  hintText: AppLocalizations.of(context).enterpassword,
                  prefixIcon: Icons.lock,
                  obscureText: hidePassword,
                  suffixIcon:
                      hidePassword ? Icons.visibility : Icons.visibility_off,
                  onTap: () => setState(() => hidePassword = !hidePassword),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes().forgotPassword);
                  },
                  child: Text(
                    AppLocalizations.of(context).forgotidpassword,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const EventsPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appThemeMerunColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    AppLocalizations.of(context).sync,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
