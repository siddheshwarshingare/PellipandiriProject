// import 'package:flutter/material.dart';
// import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
// import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
// import 'package:pellipandiri/constants/appconstants.dart';
// import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

// import 'package:pellipandiri/views/beforelogin/quicksearch/quicksearchprofileslistscreen.dart';

// import 'package:pellipandiri/l10n/app_localizations.dart';
// //AppLocalizations.of(context).yes,

// class QuickSearchScreen extends StatefulWidget {
//   const QuickSearchScreen({super.key});

//   @override
//   State<QuickSearchScreen> createState() => _QuickSearchScreenState();
// }

// class _QuickSearchScreenState extends State<QuickSearchScreen> {
//   final quickSearchForm = GlobalKey<FormState>();

//   int selectedMinAge = 21;

//   int selectedMaxAge = 60;

//   int offset = 0;
//   int limitPerPage = 5;

//   late MyDropDownItemModel selectedGender;
//   List<MyDropDownItemModel> gendersList = [];
//   String? currentLanguage; // Track the current language

//   String selectedReligionId = '';
//   String selectedCasteId = '';
//   String selectedSubCasteId = '';

//   @override
//   void initState() {
//     super.initState();
//     _updateGendersList('en'); // Initialize with default language
//     selectedGender = gendersList.first; // Default to the first item
//     currentLanguage = 'en';
//     debugPrint('Quick Search Screen');
//   }

//   void _updateGendersList(String lang) {
//     gendersList = [
//       MyDropDownItemModel(
//         'M',
//         (lang == 'en') ? 'Male' : 'పురుషుడు',
//       ),
//       MyDropDownItemModel(
//         'F',
//         (lang == 'en') ? 'Female' : 'స్త్రీ',
//       ),
//     ];
//     setState(() {
//       selectedGender = gendersList.first;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
// // Detect the current language from AppLocalizations
//     String newLang = AppLocalizations.of(context).localeName;

//     // Update gendersList if language has changed
//     if (newLang != currentLanguage) {
//       _updateGendersList(newLang);
//       currentLanguage = newLang;
//     }

//     int selectedMinAges = (selectedGender == gendersList.first) ? 21 : 18;
//     List<String> agesList = List.generate(
//         (61 - selectedMinAges), (i) => (i + selectedMinAges).toString());
//     debugPrint('Ages List $agesList');
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         appBar: const PellipandiriAppBar(),
//         body: SafeArea(
//           child: SingleChildScrollView(
//             keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Form(
//                 key: quickSearchForm,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(
//                         width: double.infinity,
//                         child: Image.asset(
//                           "assets/freeregistrationbg.png",
//                           fit: BoxFit.fill,
//                         )),
//                     Center(
//                       child: underLineText(
//                         context,
//                         AppLocalizations.of(context).quicksearch,
//                       ),
//                     ),
//                     DropDownOption(
//                         titleLabel: AppLocalizations.of(context).lookingfor,
//                         errorMessage: AppLocalizations.of(context).pleaseselect,
//                         selectedValue: selectedGender,
//                         valuesList: gendersList,
//                         onChanged: (MyDropDownItemModel newValue) {
//                           setState(() {
//                             selectedGender = newValue;
//                           });
//                         }),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16.0,
//                       ),
//                       child: Text(
//                         AppLocalizations.of(context).age,
//                         style:
//                             Theme.of(context).textTheme.titleMedium?.copyWith(
//                                   fontWeight: FontWeight.normal,
//                                 ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: kDefaultPadding / 2,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width * 0.47,
//                           child: StringsDropDownWidget(
//                             selectedValue: selectedMinAge.toString(),
//                             titleLabel:
//                                 '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
//                             valuesList: agesList,
//                             errorMessage:
//                                 AppLocalizations.of(context).pleaseselect,
//                             onChanged: (String? newValue) {
//                               if (newValue != null) {
//                                 selectedMinAge = int.parse(newValue);
//                                 if (mounted) {
//                                   setState(() {});
//                                 }
//                               }
//                             },
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width * 0.47,
//                           child: StringsDropDownWidget(
//                             selectedValue: selectedMaxAge.toString(),
//                             titleLabel:
//                                 '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
//                             valuesList: agesList,
//                             errorMessage:
//                                 AppLocalizations.of(context).pleaseselect,
//                             onChanged: (String? newValue) {
//                               if (newValue != null) {
//                                 setState(() {
//                                   selectedMaxAge = int.parse(newValue);
//                                 });
//                               }
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: kDefaultPadding,
//                     ),
//                     ReligionSelectionWidget(onSelection: (
//                       religionId,
//                       casteId,
//                       subCasteId,
//                       religionName,
//                       casteName,
//                       subCastename,
//                     ) {
//                       selectedCasteId = casteId;
//                       selectedReligionId = religionId;
//                       selectedSubCasteId = subCasteId;
//                       debugPrint(
//                         'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId',
//                       );
//                       setState(() {});
//                       // if (mounted) {
//                       //   setState(() {});
//                       // }
//                     }),
//                     const SizedBox(
//                       height: kDefaultPadding,
//                     ),
//                     Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextButton.icon(
//                           icon: const Icon(
//                             Icons.search,
//                             color: Colors.white,
//                           ),
//                           style: ButtonStyle(
//                             backgroundColor: WidgetStateProperty.all(
//                               appThemeMerunColor,
//                             ),
//                             shape:
//                                 WidgetStateProperty.all<RoundedRectangleBorder>(
//                               RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8.0),
//                                 side: BorderSide(
//                                   color: appThemeMerunColor,
//                                   width: 1,
//                                   style: BorderStyle.solid,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           onPressed: () {
//                             debugPrint(
//                                 'Search profile tapped quick search screen');
//                             debugPrint('jhfsgvjddfkhkfhhf$selectedSubCasteId');
//                             if (quickSearchForm.currentState!.validate()) {
//                               Navigator.of(context).push(
//                                 MaterialPageRoute<void>(
//                                   builder: (BuildContext context) =>
//                                       QuickSearchProfileListScreen(
//                                     gender: selectedGender,
//                                     minAge: selectedMinAge,
//                                     maxAge: selectedMaxAge,
//                                     religionId: selectedReligionId,
//                                     casteId: selectedCasteId,
//                                     denominationId: selectedSubCasteId,
//                                   ),
//                                 ),
//                               );
//                             }
//                             // if (quickSearchForm.currentState!.validate()) {
//                             //   if (((selectedCasteId == '') &&
//                             //       (selectedReligionId == '20'))) {
//                             //     Navigator.of(context).push(
//                             //       MaterialPageRoute<void>(
//                             //         builder: (BuildContext context) =>
//                             //             QuickSearchProfileListScreen(
//                             //           gender: selectedGender,
//                             //           minAge: selectedMinAge,
//                             //           maxAge: selectedMaxAge,
//                             //           religionId: selectedReligionId,
//                             //           casteId: selectedCasteId,
//                             //           denominationId: selectedSubCasteId,
//                             //         ),
//                             //       ),
//                             //     );
//                             //   }
//                             //   if ((selectedCasteId == '')) {
//                             //     Navigator.of(context).push(
//                             //       MaterialPageRoute<void>(
//                             //         builder: (BuildContext context) =>
//                             //             QuickSearchProfileListScreen(
//                             //           gender: selectedGender,
//                             //           minAge: selectedMinAge,
//                             //           maxAge: selectedMaxAge,
//                             //           religionId: selectedReligionId,
//                             //           casteId: selectedCasteId,
//                             //           denominationId: selectedSubCasteId,
//                             //         ),
//                             //       ),
//                             //     );
//                             //   } else {
//                             //     Navigator.of(context).push(
//                             //       MaterialPageRoute<void>(
//                             //         builder: (BuildContext context) =>
//                             //             QuickSearchProfileListScreen(
//                             //           gender: selectedGender,
//                             //           minAge: selectedMinAge,
//                             //           maxAge: selectedMaxAge,
//                             //           religionId: selectedReligionId,
//                             //           casteId: selectedCasteId,
//                             //           denominationId: selectedSubCasteId,
//                             //         ),
//                             //       ),
//                             //     );
//                             //   }
//                             // } else {
//                             //   debugPrint(
//                             //     'else selectedCasteId $selectedCasteId',
//                             //   );
//                             // }
//                           },
//                           label: Text(
//                             AppLocalizations.of(context).search,
//                             textAlign: TextAlign.center,
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .titleMedium
//                                 ?.copyWith(
//                                   fontWeight: FontWeight.bold,
//                                   color: appThemeYellowBgColor,
//                                 ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//New code with ui

import 'package:flutter/material.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/beforelogin/quicksearch/quicksearchprofileslistscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class QuickSearchScreen extends StatefulWidget {
  const QuickSearchScreen({super.key});

  @override
  State<QuickSearchScreen> createState() => _QuickSearchScreenState();
}

class _QuickSearchScreenState extends State<QuickSearchScreen>
    with SingleTickerProviderStateMixin {
  final quickSearchForm = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  int selectedMinAge = 21;
  int selectedMaxAge = 60;
  int offset = 0;
  int limitPerPage = 5;
  late MyDropDownItemModel selectedGender;
  List<MyDropDownItemModel> gendersList = [];
  String? currentLanguage;
  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _updateGendersList('en');
    selectedGender = gendersList.first;
    currentLanguage = 'en';
    _animationController.forward();
    debugPrint('Quick Search Screen');
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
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
    String newLang = AppLocalizations.of(context).localeName;
    if (newLang != currentLanguage) {
      _updateGendersList(newLang);
      currentLanguage = newLang;
    }

    int selectedMinAges = (selectedGender == gendersList.first) ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - selectedMinAges), (i) => (i + selectedMinAges).toString());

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
                    appThemeMerunColor.withOpacity(0.8),
                    appThemeMerunColor,
                  ],
                ),
              ),
            ),

            // Top wave decoration
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Stack(
                children: [
                  Image.asset(
                    "assets/freeregistrationbg.png",
                    fit: BoxFit.fill,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.4),
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ],
              ),
            ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Custom App Bar
                  _buildCustomAppBar(),

                  // Main content
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 110),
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
                          child: _buildSearchForm(),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        // Optional: Add a translucent background for elevation effect
        color: Colors.transparent,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          ),

          const SizedBox(width: 48), // to balance the Row with IconButton
        ],
      ),
    );
  }

  Widget _buildSearchForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: quickSearchForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            // _buildHeaderSection(),
            // const SizedBox(height: 32),
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                decoration: BoxDecoration(
                  border: Border.all(color: appThemeMerunColor, width: 1.2),
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Text(
                  AppLocalizations.of(context).quicksearch,
                  style: TextStyle(
                    color: appThemeMerunColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Looking for section
            _buildLookingForSection(),
            const SizedBox(height: 24),

            // Age range section
            _buildAgeRangeSection(),
            const SizedBox(height: 24),

            // Religion selection section
            _buildReligionSection(),
            const SizedBox(height: 32),

            // Search button
            _buildSearchButton(),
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
            appThemeMerunColor.withOpacity(0.1),
            Colors.purple.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: appThemeMerunColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_rounded,
            size: 48,
            color: appThemeMerunColor,
          ),
          const SizedBox(height: 12),
          Text(
            'Find Your Perfect Match',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: appThemeMerunColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Search for profiles based on your preferences',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLookingForSection() {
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
              Icon(
                Icons.person_search,
                color: appThemeMerunColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context).lookingfor,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: appThemeMerunColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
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
                    child: Text(
                      item.label,
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }).toList(),
                onChanged: (MyDropDownItemModel? newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedGender = newValue;
                    });
                  }
                },
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: appThemeMerunColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgeRangeSection() {
    int selectedMinAges = (selectedGender == gendersList.first) ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - selectedMinAges), (i) => (i + selectedMinAges).toString());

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
              Icon(
                Icons.cake_outlined,
                color: appThemeMerunColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context).age,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: appThemeMerunColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedMinAge.toString(),
                          items: agesList.map((String age) {
                            return DropdownMenuItem<String>(
                              value: age,
                              child: Text(age),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                selectedMinAge = int.parse(newValue);
                              });
                            }
                          },
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: appThemeMerunColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedMaxAge.toString(),
                          items: agesList.map((String age) {
                            return DropdownMenuItem<String>(
                              value: age,
                              child: Text(age),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() {
                                selectedMaxAge = int.parse(newValue);
                              });
                            }
                          },
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: appThemeMerunColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReligionSection() {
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
              Icon(
                Icons.account_balance,
                color: appThemeMerunColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Religion & Caste',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: appThemeMerunColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ReligionSelectionWidget(
            onSelection: (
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
                  'selectedReligionId $selectedReligionId selectedCasteId $selectedCasteId selectedSubCasteId $selectedSubCasteId');
              setState(() {});
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            appThemeMerunColor,
            appThemeMerunColor.withOpacity(0.8),
          ],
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
            debugPrint('Search profile tapped quick search screen');
            debugPrint('selectedSubCasteId: $selectedSubCasteId');
            if (quickSearchForm.currentState!.validate()) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (BuildContext context) =>
                      QuickSearchProfileListScreen(
                    gender: selectedGender,
                    minAge: selectedMinAge,
                    maxAge: selectedMaxAge,
                    religionId: selectedReligionId,
                    casteId: selectedCasteId,
                    denominationId: selectedSubCasteId,
                  ),
                ),
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context).search,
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
    );
  }
}
