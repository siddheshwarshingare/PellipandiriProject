import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/getcountrystatecitymodel.dart';
import 'package:pellipandiri/models/getrasiresponsemodel.dart';
import 'package:pellipandiri/models/getreligionscastesmodels.dart';
import 'dart:convert';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:multi_dropdown/multi_dropdown.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/views/afterlogin/profile/castemultiselction.dart';
import 'package:pellipandiri/views/afterlogin/profile/denominationmultiselection.dart';
import 'package:pellipandiri/views/sidemenu/sidemenuwidget.dart';

//AppLocalizations.of(context).yes,
// String lang = PPSingletonClass.instance.userLanguageCode;
final List<DropdownItem> assetsList = [
  DropdownItem(
    label: (lang == 'te') ? 'సొంతిల్లు' : 'Owns a House',
    value: '1',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'సొంత కారు' : 'Owns a car',
    value: '2',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'స్థిరాస్తులు' : 'Owns lands',
    value: '3',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఇతరులు' : 'Others',
    value: '4',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఏమీ లేవు' : 'None',
    value: '5',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Any' : 'ఏదైనా',
    value: '',
  ),
];
final List<DropdownItem> assetsListt = [
  DropdownItem(
    label: (lang == 'te') ? 'వివాహం కాలేదు' : 'Unmarried',
    value: '1',
  ),
  DropdownItem(
    label:
        (lang == 'te') ? 'వితంతువు/ భార్యను కోల్పోయిన వారు' : 'Widow/Widower',
    value: '2',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'విడాకులు అయ్యాయి (డైవర్సీ)' : 'Divorcee',
    value: '3',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఇతరులు' : 'Awaiting Divorcee',
    value: '4',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఏమీ లేవు' : 'None',
    value: '5',
  ),
];

final List<DropdownItem> selfAssetsList = [
  DropdownItem(
    label: (lang == 'te') ? 'సొంతిల్లు' : 'Owns a House',
    value: '1',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'సొంత కారు' : 'Owns a car',
    value: '2',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'స్థిరాస్తులు' : 'Owns lands',
    value: '3',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఇతరులు' : 'Others',
    value: '4',
  ),
  DropdownItem(
    label: (lang == 'te') ? 'ఏమీ లేవు' : 'None',
    value: '5',
  ),
];

final List<DropdownItem> hobbiesList = [
  DropdownItem(
    label: (lang == 'en') ? 'Movies' : 'సినిమాలు',
    value: '1',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Sports' : 'క్రీడలు',
    value: '2',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Music' : 'మ్యూజిక్‌',
    value: '3',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Driving' : 'డ్రైవింగ్',
    value: '4',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Coocking' : 'కుకింగ్‌',
    value: '5',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Gardening' : 'గార్డెనింగ్‌',
    value: '6',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Shopping' : 'షాపింగ్',
    value: '7',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Painting' : 'పెయింటింగ్',
    value: '8',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Fitness' : 'ఫిట్‌నెస్',
    value: '9',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Travelling' : 'ట్రావెల్‌',
    value: '10',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Other' : 'ఇతర',
    value: '11',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Any' : 'ఏదైనా',
    value: '',
  ),
];

final List<DropdownItem> selfHobbiesList = [
  DropdownItem(
    label: (lang == 'en') ? 'Movies' : 'సినిమాలు',
    value: '1',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Sports' : 'క్రీడలు',
    value: '2',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Music' : 'మ్యూజిక్‌',
    value: '3',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Driving' : 'డ్రైవింగ్',
    value: '4',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Coocking' : 'కుకింగ్‌',
    value: '5',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Gardening' : 'గార్డెనింగ్‌',
    value: '6',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Shopping' : 'షాపింగ్',
    value: '7',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Painting' : 'పెయింటింగ్',
    value: '8',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Fitness' : 'ఫిట్‌నెస్',
    value: '9',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Travelling' : 'ట్రావెల్‌',
    value: '10',
  ),
  DropdownItem(
    label: (lang == 'en') ? 'Other' : 'ఇతర',
    value: '11',
  ),
];

final List<DropdownItem> grievanceIssuesList = [
  DropdownItem(
    value: '1',
    label: (lang == 'te')
        ? 'సంబంధిత వెబ్‌సైట్ యొక్క నిబంధనలు & షరతులు మరియు/లేదా గోప్యతా విధానాన్ని ఉల్లంఘిస్తున్నప్పుడు కంటెంట్ వ్యక్తిగత డేటాను బహిర్గతం చేస్తుంది.'
        : 'The content exposes personal data while violating Terms & Conditions and/or Privacy Policy of concerned website.',
  ),
  DropdownItem(
    value: '2',
    label: (lang == 'te')
        ? 'కంటెంట్ స్థూలంగా హానికరమైనది, వేధించేది, దూషించేది, పరువు నష్టం కలిగించేది, అశ్లీలమైనది, అశ్లీలమైనది మరియు/లేదా చట్టవిరుద్ధమైనది.'
        : 'The content is grossly harmful, harassing, blasphemous, defamatory, obscene, pornographic and/or unlawful in any manner.',
  ),
  DropdownItem(
    value: '3',
    label: (lang == 'te')
        ? 'కంటెంట్ భారతదేశం యొక్క ఐక్యత, సమగ్రత, రక్షణ, భద్రత లేదా సార్వభౌమత్వాన్ని మరియు/లేదా విదేశీ రాష్ట్రాలతో స్నేహపూర్వక సంబంధాలను బెదిరిస్తుంది.'
        : 'The content threatens the unity, integrity, defence, security or sovereignty of India and/or friendly relations with foreign states.',
  ),
  DropdownItem(
    value: '4',
    label: (lang == 'te')
        ? 'కంటెంట్ పేటెంట్, ట్రేడ్‌మార్క్, కాపీరైట్ లేదా ఇతర యాజమాన్య హక్కులను ఉల్లంఘిస్తుంది.'
        : 'The content infringes a patent, trademark, copyright or other proprietary rights.',
  ),
  DropdownItem(
    value: '5',
    label: (lang == 'te')
        ? 'కంటెంట్ మనీలాండరింగ్ లేదా జూదాన్ని ప్రోత్సహిస్తుంది.'
        : 'The content encourages money laundering or gambling.',
  ),
  DropdownItem(
    value: '6',
    label: (lang == 'te')
        ? 'కంటెంట్ సాఫ్ట్‌వేర్ వైరస్‌లను లేదా ఏదైనా కంప్యూటర్ వనరు యొక్క కార్యాచరణకు హాని కలిగించేలా రూపొందించబడిన ఏదైనా ఇతర కంప్యూటర్ కోడ్‌ను హోస్ట్ చేస్తుంది.'
        : 'The content hosts software viruses or any other computer code designed to harm the functionality of any computer resource.',
  ),
  DropdownItem(
    value: '7',
    label: (lang == 'te')
        ? 'కంటెంట్ మైనర్‌లకు ఏ విధంగా అయినా హాని చేస్తుంది.'
        : 'The content harms minors in any way.',
  ),
  DropdownItem(
    value: '8',
    label: (lang == 'te') ? 'ఇతర' : 'Other',
  ),
];

final List<MyDropDownItemModel> deleteAccountReaonsList = [
  MyDropDownItemModel(
    '1',
    lang == 'en'
        ? 'Marriage fixed through Eenadupellipandiri.net'
        : 'ఈనాడు పెళ్లిపందిరి ద్వారా వివాహం నిశ్చయం అయింది',
  ),
  MyDropDownItemModel(
    '2',
    lang == 'en'
        ? 'Marriage fixed through other matrimonial sites'
        : 'ఇతర మ్యాట్రిమోనియల్ సైట్ల ద్వారా వివాహం నిశ్చయం అయింది',
  ),
  MyDropDownItemModel(
    '3',
    lang == 'en'
        ? 'Marriage fixed through other media/sources'
        : 'తెలిసిన వ్యక్తులు /  మధ్యవర్తుల ద్వారా వివాహం నిశ్చయం అయింది',
  ),
  MyDropDownItemModel(
    '4',
    lang == 'en'
        ? 'Presently not interested in marriage'
        : 'ప్రస్తుతం పెళ్లిపై ఆసక్తి లేదు',
  ),
  MyDropDownItemModel(
    '5',
    lang == 'en' ? 'Personal reasons' : 'వ్యక్తిగత కారణాలు',
  ),
  MyDropDownItemModel(
    '6',
    lang == 'en'
        ? 'Not getting response'
        : 'ప్రాఫైల్‌కు తగిన స్పందనలు రావడం లేదు',
  ),
  MyDropDownItemModel(
    '7',
    lang == 'en' ? 'Duplicate profile' : 'డూప్లికేట్ ప్రొఫైల్',
  ),
  MyDropDownItemModel(
    '8',
    lang == 'en' ? 'Other reasons' : 'ఇతర కారణాలు',
  ),
];
final List<MyDropDownItemModel> leavemessageIssuesList = [
  MyDropDownItemModel(
    'Login',
    (lang == 'te') ? 'లాగిన్' : 'Login',
  ),
  MyDropDownItemModel(
    'Registration',
    (lang == 'te') ? 'రిజిస్ట్రేషన్' : 'Registration',
  ),
  MyDropDownItemModel(
    'Document Verification',
    (lang == 'te') ? 'డాక్యుమెంట్ వెరిఫికేషన్' : 'Document Verification',
  ),
  MyDropDownItemModel(
    'Packages',
    (lang == 'te') ? 'ప్యాకేజీలు' : 'Packages',
  ),
  MyDropDownItemModel(
    'Contact details',
    (lang == 'te') ? 'కాంటాక్ట్ వివరాలు' : 'Contact details',
  ),
  MyDropDownItemModel(
    'Photos',
    (lang == 'te') ? 'ఫోటోలు' : 'Photos',
  ),
  MyDropDownItemModel(
    'Edit Profile',
    (lang == 'te') ? 'ప్రొఫైల్ని సవరించండి (ఎడిట్)' : 'Edit Profile',
  ),
  MyDropDownItemModel(
    'Delete Profile',
    (lang == 'te') ? 'ప్రొఫైల్‌ను తొలగించండి' : 'Delete Profile',
  ),
  MyDropDownItemModel(
    'Express Interest',
    (lang == 'te') ? 'ఆసక్తిని వ్యక్తపరచండి' : 'Express Interest',
  ),
  MyDropDownItemModel(
    'Personalised Messages',
    (lang == 'te') ? 'వ్యక్తిగత సందేశాలు' : 'Personalised Messages',
  ),
  MyDropDownItemModel(
    'Others',
    (lang == 'te') ? 'ఇతరులు' : 'Others',
  ),
];

final List<LanguageModel> motherTongueLanguagesList = [
  // {"lang_id": "63", "lang_name": "Urdu"},
  LanguageModel(
    langId: '15',
    langName: (lang == 'en') ? 'English' : 'ఇంగ్లీషు',
  ),
  // {"lang_id": "61", "lang_name": "Telugu"},
  LanguageModel(
    langId: '22',
    langName: (lang == 'en') ? 'Hindi' : 'హిందీ',
  ),
  LanguageModel(
    langId: '61',
    langName: (lang == 'te') ? 'తెలుగు' : 'Telugu',
  ),
  // {"lang_id": "22", "lang_name": "Hindi"},
  LanguageModel(
    langId: '63',
    langName: (lang == 'en') ? 'Urdu' : 'ఉర్దూ',
  ),
  // {"lang_id": "15", "lang_name": "English"},
  LanguageModel(
    langId: '99',
    langName: (lang == 'en') ? 'Others' : 'ఇతరులు',
  ),
  // {"lang_id": "73", "lang_name": "Others"},
];

final List<DropdownItem> mtLanguagesList = [
  // {"lang_id": "63", "lang_name": "Urdu"},
  DropdownItem(
    value: '15',
    label: (lang == 'en') ? 'English' : 'ఇంగ్లీషు',
  ),
  // {"lang_id": "61", "lang_name": "Telugu"},
  DropdownItem(
    value: '22',
    label: (lang == 'en') ? 'Hindi' : 'హిందీ',
  ),
  DropdownItem(
    value: '61',
    label: (lang == 'te') ? 'తెలుగు' : 'Telugu',
  ),
  // {"lang_id": "22", "lang_name": "Hindi"},
  DropdownItem(
    value: '63',
    label: (lang == 'en') ? 'Urdu' : 'ఉర్దూ',
  ),
  // {"lang_id": "15", "lang_name": "English"},
  DropdownItem(
    value: '99',
    label: (lang == 'en') ? 'Others' : 'ఇతరులు',
  ),
  // {"lang_id": "73", "lang_name": "Others"},
];

final List<MyDropDownItemModel> complexionsList = [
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

final List<MyDropDownItemModel> selfComplexionsList = [
  MyDropDownItemModel(
    '',
    (lang == 'en') ? 'Please select' : 'దయచేసి ఎంచుకోండి',
  ),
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
final List<MyDropDownItemModel> gendersList = [
  MyDropDownItemModel(
    '',
    (lang == 'en') ? 'Select' : 'దయచేసి ఎంచుకోండి',
  ),
  MyDropDownItemModel(
    'M',
    (lang == 'en') ? 'Male' : 'పురుషుడు',
  ),
  MyDropDownItemModel(
    'F',
    (lang == 'en') ? 'Female' : 'స్త్రీ',
  ),
];
final List<MyDropDownItemModel> registerByList = [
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

final List<MyDropDownItemModel> maritalStatusList = [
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

final List<MyDropDownItemModel> currencyList = [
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
final List<MyDropDownItemModel> bloodGroupsList = [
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
    'O-',
    (lang == 'en') ? 'O-' : 'ఓ నెగెటివ్ (O-)',
  ),
  MyDropDownItemModel(
    'Don',
    (lang == 'en') ? '''Don't Know''' : 'తెలియదు',
  ),
];

final List<MyDropDownItemModel> bodyTypeList = [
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

final List<MyDropDownItemModel> selfBodyTypeList = [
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

final List<MyDropDownItemModel> physicalStatusList = [
  MyDropDownItemModel(
    'N',
    (lang == 'en') ? 'Normal' : 'సాధారణం',
  ),
  MyDropDownItemModel(
    'D',
    (lang == 'en') ? 'Differently Abled' : 'అంగవైకల్యం',
  ),
];

final List<MyDropDownItemModel> employementStatusList = [
  MyDropDownItemModel(
    'Working',
    (lang == 'en') ? 'Working' : 'ఉద్యోగి',
  ),
  MyDropDownItemModel(
    'notworking',
    (lang == 'en') ? 'Not Working' : 'ఉద్యోగం చేయడం లేదు',
  ),
];

final List<MyDropDownItemModel> familyTypeList = [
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

final List<MyDropDownItemModel> selfFamilyTypeList = [
  MyDropDownItemModel(
    'Nuclear Family',
    (lang == 'en') ? 'Nuclear Family' : 'చిన్న కుటుంబం',
  ),
  MyDropDownItemModel(
    'Joint Family',
    (lang == 'en') ? 'Joint Family' : 'ఉమ్మడి కుటుంబం',
  ),
];

final List<MyDropDownItemModel> foodHabitsListStepFour = [
  MyDropDownItemModel(
    'Vegetarian',
    (lang == 'en') ? 'Vegitarian' : 'శాకాహారం',
  ),
  MyDropDownItemModel(
    'Vegan',
    (lang == 'en') ? 'Vegan' : 'వీగన్',
  ),
  MyDropDownItemModel(
    'Eggitarian',
    (lang == 'en') ? 'Eggetarian' : 'ఎగ్‌టేరియన్',
  ),
  MyDropDownItemModel(
    'Non-Vegitarian',
    (lang == 'en') ? 'Non-Vegitarian' : 'మాంసాహారి',
  ),
  MyDropDownItemModel(
    'Occasionally Non-Veg',
    (lang == 'en') ? 'Occasionally Non-Vegitarian' : 'మాంసాహారం (అప్పుడప్పుడు)',
  ),
];
final List<MyDropDownItemModel> foodHabitsList = [
  MyDropDownItemModel(
    'Any',
    (lang == 'en') ? 'Any' : 'ఏదైనా',
  ),
  MyDropDownItemModel(
    'Vegetarian',
    (lang == 'en') ? 'Vegitarian' : 'శాకాహారం',
  ),
  MyDropDownItemModel(
    'Vegan',
    (lang == 'en') ? 'Vegan' : 'వీగన్',
  ),
  MyDropDownItemModel(
    'Eggitarian',
    (lang == 'en') ? 'Eggetarian' : 'ఎగ్‌టేరియన్',
  ),
  MyDropDownItemModel(
    'Non-Vegitarian',
    (lang == 'en') ? 'Non-Vegitarian' : 'మాంసాహారి',
  ),
  MyDropDownItemModel(
    'Occasionally Non-Veg',
    (lang == 'en') ? 'Occasionally Non-Vegitarian' : 'మాంసాహారం (అప్పుడప్పుడు)',
  ),
];

final List<MyDropDownItemModel> smokeList = [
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
    (lang == 'en') ? 'Any' : 'Any',
  ),
];

final List<MyDropDownItemModel> selfSmokeList = [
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
];

final List<MyDropDownItemModel> drinkList = [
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

final List<MyDropDownItemModel> selfDrinkList = [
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
];

final List<MyDropDownItemModel> interestOnPetsList = [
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

final List<MyDropDownItemModel> selfInterestOnPetsList = [
  MyDropDownItemModel(
    'no',
    (lang == 'en') ? 'No' : 'ఆసక్తి  లేదు',
  ),
  MyDropDownItemModel(
    'yes',
    (lang == 'en') ? 'Yes' : 'ఆసక్తి ఉంది',
  ),
];

final List<MyDropDownItemModel> residentStatusList = [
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

final List<MyDropDownItemModel> otherContactPersonRelationshipsList = [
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
    (lang == 'en') ? 'Grand Parents' : 'తాత/నానమ్మ/అమ్మమ్మ(గ్రాండ్‌పేరెంట్స్‌)',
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
//Yes - 1 , No - 0
// List<MyDropDownItemModel> doshaTypesList = [
//   MyDropDownItemModel(
//     (lang == 'te')
//         ? 'మాంగ్లిక్'
//         : 'OptManglik',
//     'F',
//   ),
//   MyDropDownItemModel(
//     (lang == 'te') ? 'మంగల్' : 'Mangal',
//     'F',
//   ),
//   MyDropDownItemModel(
//     (lang == 'te')
//         ? 'కుజ దోషం'
//         : 'Kuja Dosha',
//     'F',
//   ),
// ];

List<MyDropDownItemModel> doshaValues = [
  MyDropDownItemModel(
    '0',
    (lang == 'en') ? 'No' : 'లేదు',
  ),
  MyDropDownItemModel(
    '1',
    (lang == 'en') ? 'Yes' : 'అవును',
  ),
];

class MyDropDownItemModel {
  final String value;
  final String label;

  MyDropDownItemModel(this.value, this.label);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MyDropDownItemModel && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
  @override
  String toString() => label;
}

class DropDownOption extends StatelessWidget {
  final String titleLabel;
  final MyDropDownItemModel selectedValue;
  final String errorMessage;
  final List<MyDropDownItemModel> valuesList;
  final void Function(MyDropDownItemModel) onChanged;

  const DropDownOption({
    super.key,
    required this.titleLabel,
    required this.selectedValue,
    required this.valuesList,
    required this.errorMessage,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Ensure unique values list
    final uniqueValuesList = valuesList.toSet().toList();

    // Determine valid selected value
    final validSelectedValue = uniqueValuesList.contains(selectedValue)
        ? selectedValue
        : uniqueValuesList.isNotEmpty
            ? uniqueValuesList[0]
            : null;

    // Dropdown arrow icon
    Icon arrowIcon = Icon(
      Icons.keyboard_arrow_down,
      color: appThemeMerunColor,
    );

    return DropdownButtonFormField<MyDropDownItemModel>(
      padding: const EdgeInsets.symmetric(
        // vertical: 2.0,
        horizontal: 4.0,
      ),
      isExpanded: true,
      selectedItemBuilder: (BuildContext context) {
        return valuesList.map<Widget>((MyDropDownItemModel item) {
          return Text(item.label, overflow: TextOverflow.ellipsis);
        }).toList();
      },
      borderRadius: const BorderRadius.all(Radius.circular(20.0)),
      validator: ((value) {
        if (value == null) {
          return errorMessage;
        }
        return null;
      }),
      icon: arrowIcon,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.normal,
          ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(20.0),
          ),
        ),
        label: Text(
          titleLabel,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.normal,
              ),
        ),
      ),
      initialValue: validSelectedValue,
      onChanged: (MyDropDownItemModel? newvalue) {
        if (newvalue != null) {
          onChanged(newvalue);
        }
      },
      items: uniqueValuesList.map<DropdownMenuItem<MyDropDownItemModel>>(
          (MyDropDownItemModel item) {
        return DropdownMenuItem<MyDropDownItemModel>(
          value: item,
          child: Text(
            item.label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        );
      }).toList(),
    );
  }
}

class GenderDropdownFormField extends StatefulWidget {
  final String loggedInGender;

  const GenderDropdownFormField({super.key, required this.loggedInGender});

  @override
  GenderDropdownFormFieldState createState() => GenderDropdownFormFieldState();
}

class GenderDropdownFormFieldState extends State<GenderDropdownFormField> {
  final _formKey = GlobalKey<FormState>();
  String? selectedGender;
  List<String> filteredGendersList = [];

  @override
  void initState() {
    super.initState();
    // Filter the list based on the logged-in gender
    filteredGendersList = PPSingletonClass.instance.userLanguageCode == "en"
        ? widget.loggedInGender == "M"
            ? ["Bride"]
            : ["Groom"]
        : widget.loggedInGender == "M"
            ? ["వధువు"]
            : ["వరుడు"];
  }

  @override
  Widget build(BuildContext context) {
    // debugPrint("####################################${widget.loggedInGender}");
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).lookingfor,
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20))),
              ),
              icon: (Icon(
                Icons.keyboard_arrow_down,
                color: appThemeMerunColor,
              )),
              initialValue: selectedGender,
              items: filteredGendersList
                  .map((gender) => DropdownMenuItem<String>(
                        value: gender,
                        child: Text(
                          gender,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.normal,
                                  ),
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                        ),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedGender = value;
                });
              },
              validator: (value) =>
                  value == null ? 'Please select a gender' : null,
            ),
            // Continue with other form fields as necessary
          ],
        ),
      ),
    );
  }
}

class StringsDropDownWidget extends StatelessWidget {
  final String titleLabel;
  final String? selectedValue;
  final String errorMessage;
  final List<String> valuesList;
  final void Function(String?)? onChanged;
  final Icon? customIcon;
  final String? hintText;

  const StringsDropDownWidget({
    super.key,
    required this.titleLabel,
    required this.selectedValue,
    required this.valuesList,
    this.errorMessage = '',
    required this.onChanged,
    this.customIcon,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    final icon = customIcon ??
        Icon(Icons.keyboard_arrow_down, color: appThemeMerunColor);

    return DropdownButtonFormField<String>(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      isExpanded: true,
      selectedItemBuilder: (BuildContext context) {
        return valuesList.map<Widget>((String item) {
          return Text(item, overflow: TextOverflow.ellipsis);
        }).toList();
      },
      borderRadius: const BorderRadius.all(Radius.circular(20.0)),
      validator: (value) => value == null ? errorMessage : null,
      icon: icon,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.normal,
          ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
        ),
        label: Text(
          titleLabel,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.normal,
              ),
        ),
        hintText: hintText,
      ),
      initialValue: valuesList.contains(selectedValue) ? selectedValue : null,
      onChanged: onChanged,
      items: valuesList.map<DropdownMenuItem<String>>((String item) {
        assert(() {
          debugPrint(
              'Dropdown Selected String Value $selectedValue and Dropdown Value $item');
          return true;
        }());
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        );
      }).toList(),
    );
  }
}

class ReligionsDropDown extends StatefulWidget {
  final void Function(ReligionModel) onChanged;
  final ReligionModel? selectedOption;
  final bool canweshowany;
  const ReligionsDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    this.canweshowany = true,
  });

  @override
  State<ReligionsDropDown> createState() => _ReligionsDropDownState();
}

class _ReligionsDropDownState extends State<ReligionsDropDown> {
  List<ReligionModel> religionsList = [];
  final ApiService apiService = ApiService();

  Future<void> getReligions() async {
    debugPrint('Prefered language ==== $lang');
    try {
      EasyLoading.show();
      var params = {"religion": "", "lang": (lang == "te") ? "tel" : "en"};
      // final authKey = getHmacHashInBase64FromString(params);
      Response baseResponse = await apiService.post(
        ApiConstants.getreligionmaster,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      ReligionsResponseModel successResponse = ReligionsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint(
            'Success Response, do we need to show any ${widget.canweshowany}');
        List<ReligionModel> datalist = successResponse.data ?? [];
        if (!widget.canweshowany) {
          int anyIndex =
              datalist.indexWhere((element) => element.valueId == '12');
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          religionsList = datalist;
          if (mounted) {
            setState(() {});
          }
        } else {
          religionsList = datalist;
          if (mounted) {
            setState(() {});
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Religions Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) => getReligions());
  }

  @override
  Widget build(BuildContext context) {
    return (religionsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).religion,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (ReligionModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: religionsList
                .map<DropdownMenuItem<ReligionModel>>((ReligionModel value) {
              return DropdownMenuItem<ReligionModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.labelName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Caste
class CastesDropDown extends StatefulWidget {
  final void Function(CasteModel) onChanged;
  final bool canweshowany;
  final String religionId;
  final String selectedCasteId;
  const CastesDropDown({
    super.key,
    required this.onChanged,
    required this.religionId,
    required this.selectedCasteId,
    this.canweshowany = true,
  });

  @override
  State<CastesDropDown> createState() => _CastesDropDownState();
}

class _CastesDropDownState extends State<CastesDropDown> {
  CasteModel? selectedCaste;
  final ApiService apiService = ApiService();
  List<CasteModel> castesList = [];

  Future<void> getCastesList() async {
    try {
      EasyLoading.show();
      var params = {
        "religion_id": (widget.religionId == '12') ? '12' : '1',
        "lang": (lang == "te") ? "tel" : "en"
      };
      final authKey = getHmacHashInBase64FromJSON(params);
      Response baseResponse = await apiService.post(
        ApiConstants.getcastemaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      CasteResponseModel successResponse = CasteResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<CasteModel> newcastesList = successResponse.data ?? [];
          int anyIndex =
              newcastesList.indexWhere((element) => element.casteId == 'Any');
          if (anyIndex >= 0) {
            newcastesList.removeAt(anyIndex);
          }
          debugPrint('New Castes List length is ${newcastesList.length}');
          if (mounted) {
            setState(() {
              castesList = newcastesList;
            });
          }
        } else {
          debugPrint('Castes List length is ${successResponse.data?.length}');
          if (mounted) {
            setState(() {
              castesList = successResponse.data ?? [];
            });
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Castes Dropdown Selected Caste ${widget.selectedCasteId}');
    WidgetsBinding.instance.addPostFrameCallback((_) => getCastesList());
    // Future.delayed(Duration.zero, () {
    //   getCastesList();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return (castesList.isNotEmpty)
        ? GestureDetector(
            onTap: () async {
              final selected = await showDialog<CasteModel>(
                context: context,
                builder: (context) {
                  TextEditingController searchController =
                      TextEditingController();
                  List<CasteModel> filteredList = List.from(castesList);

                  return StatefulBuilder(
                    builder: (context, setState) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        title: Text(AppLocalizations.of(context).caste),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: searchController,
                              decoration: const InputDecoration(
                                hintText: 'Search caste',
                                prefixIcon: Icon(Icons.search),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  filteredList = castesList
                                      .where((caste) => (caste.casteName ?? '')
                                          .toLowerCase()
                                          .contains(value.toLowerCase()))
                                      .toList();
                                });
                              },
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 300,
                              width: double.maxFinite,
                              child: ListView.builder(
                                itemCount: filteredList.length,
                                itemBuilder: (context, index) {
                                  final item = filteredList[index];
                                  return ListTile(
                                    title: Text(item.casteName ?? ''),
                                    onTap: () {
                                      Navigator.of(context).pop(item);
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );

              if (selected != null) {
                setState(() {
                  selectedCaste = selected;
                });
                widget.onChanged(selected);
              }
            },
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context).caste,
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(22.0)),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      selectedCaste?.casteName ?? 'Select',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.normal,
                            fontSize: 14.0,
                          ),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: Colors.black),
                ],
              ),
            ),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Sub-Religion
class DenominationsDropDown extends StatefulWidget {
  final void Function(SubCasteModel) onChanged;
  final String religionId;
  final bool canweshowany;
  final bool showdeno;
  const DenominationsDropDown({
    super.key,
    required this.onChanged,
    required this.religionId,
    this.canweshowany = true,
    this.showdeno = true,
  });

  @override
  State<DenominationsDropDown> createState() => _DenominationsDropDownState();
}

class _DenominationsDropDownState extends State<DenominationsDropDown> {
  final ApiService apiService = ApiService();

  List<SubCasteModel> subCastesList = [];
  SubCasteModel? selectedOption;

  Future<void> getSubCastesList() async {
    try {
      EasyLoading.show();
      var params = {
        "status": widget.religionId,
        "lang": (lang == "te") ? "tel" : "en"
      };
      final authKey = getHmacHashInBase64FromJSON(params);
      Response baseResponse = await apiService.post(
        ApiConstants.getdenominationmaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      DenominationsResponseModel successResponse =
          DenominationsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<SubCasteModel> newcastesList = successResponse.data ?? [];
          int anyIndex = newcastesList
              .indexWhere((element) => element.denominationId == '36');
          if (anyIndex >= 0) {
            newcastesList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              subCastesList = newcastesList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              subCastesList = successResponse.data ?? [];
            });
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Denominations Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSubCastesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (subCastesList.isNotEmpty)
        ? (widget.religionId == '2' || widget.showdeno == true)
            ? DropdownButtonFormField(
                // isExpanded: true,
                padding: const EdgeInsets.symmetric(
                  vertical: 2.0,
                  horizontal: 4.0,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(20.0)),
                // validator: ((value) {
                //   if (value == null) {
                //     return (widget.religionId == '3')
                //         ? AppLocalizations.of(context).pleaseselect
                //         : AppLocalizations.of(context).pleaseselect;
                //   }
                //   return null;
                // }),
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: appThemeMerunColor,
                ),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20.0),
                    ),
                  ),
                  label: Text(
                    (widget.religionId == '3')
                        ? AppLocalizations.of(context).denomination
                        : AppLocalizations.of(context).subsect,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
                initialValue: selectedOption,
                onChanged: (SubCasteModel? newValue) {
                  setState(() {
                    selectedOption = newValue!;
                    widget.onChanged(selectedOption!);
                  });
                },
                items: subCastesList.map<DropdownMenuItem<SubCasteModel>>(
                    (SubCasteModel value) {
                  return DropdownMenuItem<SubCasteModel>(
                    value: value,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                      ),
                      child: Text(
                        value.denomination ?? '',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                ),
                      ),
                    ),
                  );
                }).toList(),
              )
            : const SizedBox()
        : const Center(
            child: Text(''),
          );
  }
}

//City
class CitiesDropDown extends StatefulWidget {
  final void Function(CityModel) onChanged;
  final String stateId;
  final String hinttext;
  final bool canweshowany;
  const CitiesDropDown({
    super.key,
    required this.onChanged,
    required this.stateId,
    required this.hinttext,
    required this.canweshowany,
  });

  @override
  State<CitiesDropDown> createState() => _CitiesDropDownState();
}

class _CitiesDropDownState extends State<CitiesDropDown> {
  CityModel? selectedOption;
  List<CityModel> valuesList = [];
  final ApiService apiService = ApiService();

  Future<void> getOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "state_id": widget.stateId,
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'eng' : 'tel'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getcity,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCityResponseModel successResponse = GetCityResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<CityModel> filteredList = successResponse.data ?? [];
          int anyIndex =
              filteredList.indexWhere((element) => element.cityId == '99999');
          if (anyIndex >= 0) {
            filteredList.removeAt(anyIndex);
          }
          if (mounted) {
            setState(() {
              valuesList = filteredList;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              valuesList = successResponse.data ?? [];
            });
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('City Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              // vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hinttext,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: selectedOption,
            onChanged: (CityModel? newValue) {
              setState(() {
                selectedOption = newValue!;
                widget.onChanged(selectedOption!);
              });
            },
            items:
                valuesList.map<DropdownMenuItem<CityModel>>((CityModel value) {
              return DropdownMenuItem<CityModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.cityName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//State
class StateDropDown extends StatefulWidget {
  final void Function(StateModel) onChanged;
  final String countryId;
  final StateModel? selectedState;
  final String hintText;
  final bool isOnlyTeluguStates;
  final bool canweshowany;
  const StateDropDown({
    super.key,
    required this.onChanged,
    required this.countryId,
    required this.selectedState,
    required this.hintText,
    this.isOnlyTeluguStates = false,
    required this.canweshowany,
  });

  @override
  State<StateDropDown> createState() => _StateDropDownState();
}

class _StateDropDownState extends State<StateDropDown> {
  List<StateModel> valuesList = [];
  final ApiService apiService = ApiService();

  Future<void> getOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "country_id": widget.countryId,
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'eng' : 'tel'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.statemaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStatesResponseModel successResponse = GetStatesResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        List<StateModel> allStatesList = successResponse.data ?? [];
        List<StateModel> teluguStatesList = (successResponse.data ?? [])
            .where((element) =>
                (element.stateId == '2' || element.stateId == '3193'))
            .toList();

        if (!widget.canweshowany) {
          List<StateModel> filteredStatesList = allStatesList;
          int anyIndex = filteredStatesList
              .indexWhere((element) => element.stateId == '9999');
          if (anyIndex >= 0) {
            filteredStatesList.removeAt(anyIndex);
          }
          valuesList =
              widget.isOnlyTeluguStates ? teluguStatesList : filteredStatesList;
          if (mounted) {
            setState(() {});
          }
        } else {
          valuesList =
              widget.isOnlyTeluguStates ? teluguStatesList : allStatesList;
          if (mounted) {
            setState(() {});
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('States Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Validate selectedState before rendering DropdownButtonFormField
    final StateModel? selectedValue =
        valuesList.contains(widget.selectedState) ? widget.selectedState : null;

    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField<StateModel>(
            initialValue: selectedValue, // Use the validated selected value
            onChanged: (StateModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: valuesList.map((StateModel value) {
              return DropdownMenuItem<StateModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Text(
                    value.stateName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            validator: (value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            },
            padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Country
class CountryDropDown extends StatefulWidget {
  final void Function(CountryModel) onChanged;
  final String hintText;
  final CountryModel? selectedCountry;
  final bool canweshowany;
  const CountryDropDown({
    super.key,
    required this.onChanged,
    required this.selectedCountry,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<CountryDropDown> createState() => _CountryDropDownState();
}

class _CountryDropDownState extends State<CountryDropDown> {
  List<CountryModel> valuesList = [];
  final ApiService apiService = ApiService();

  Future<void> getCountryOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "country_id": "",
        "lang": (lang == 'en') ? 'eng' : "tel"
        // (ApiConstants.languageId == "eng") ? ApiConstants.languageId : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.countrymaster,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetCountriesResponseModel successResponse =
          GetCountriesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Country Dropdown Success Response');
        if (!widget.canweshowany) {
          List<CountryModel> datalist = successResponse.data ?? [];
          int anyIndex =
              datalist.indexWhere((element) => element.countryId == '999');
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          valuesList = datalist;
          if (mounted) {
            setState(() {});
          }
        } else {
          valuesList = successResponse.data ?? [];
          if (mounted) {
            setState(() {
              widget.onChanged(valuesList[1]);
            });
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Country Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getCountryOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (valuesList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedCountry,
            onChanged: (CountryModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: valuesList
                .map<DropdownMenuItem<CountryModel>>((CountryModel value) {
              return DropdownMenuItem<CountryModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.countryName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Rasi's
class RasisDropDown extends StatefulWidget {
  final void Function(RasiModel) onChanged;
  final RasiModel? selectedOption;
  final String hintText;
  const RasisDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    required this.hintText,
  });

  @override
  State<RasisDropDown> createState() => _RasisDropDownState();
}

class _RasisDropDownState extends State<RasisDropDown> {
  List<RasiModel> rasisList = [];
  final ApiService apiService = ApiService();

  Future<void> getRasis() async {
    try {
      EasyLoading.show();
      var params = {
        "rasi_id": "",
        "lang": ApiConstants.languageId,
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getrasi,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetRasiResponseModel successResponse = GetRasiResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        rasisList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Rasis Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getRasis();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (rasisList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            // validator: ((value) {
            //   if (value == null) {
            //     return AppLocalizations.of(context).pleaseselect;
            //   }
            //   return null;
            // }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (RasiModel? newValue) {
              widget.onChanged(newValue!);
            },
            items:
                rasisList.map<DropdownMenuItem<RasiModel>>((RasiModel value) {
              return DropdownMenuItem<RasiModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.raasi ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Star's
class StarsDropDown extends StatefulWidget {
  final void Function(StarModel) onChanged;
  final StarModel? selectedOption;
  const StarsDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
  });

  @override
  State<StarsDropDown> createState() => _StarsDropDownState();
}

class _StarsDropDownState extends State<StarsDropDown> {
  List<StarModel> rasisList = [];
  final ApiService apiService = ApiService();

  Future<void> getStars() async {
    try {
      EasyLoading.show();
      var params = {
        "star_id": "",
        "lang": ApiConstants.languageId,
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getstar,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetStarsResponseModel successResponse = GetStarsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        rasisList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Stars Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getStars();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (rasisList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
                // vertical: 2.0,
                // horizontal: 2.0,
                ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            // validator: ((value) {
            //   if (value == null) {
            //     return AppLocalizations.of(context).pleaseselect;
            //   }
            //   return null;
            // }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).star,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (StarModel? newValue) {
              widget.onChanged(newValue!);
            },
            items:
                rasisList.map<DropdownMenuItem<StarModel>>((StarModel value) {
              return DropdownMenuItem<StarModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.star ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Income Type's
class IncomeTypesDropDown extends StatefulWidget {
  final void Function(IncomeTypeModel) onChanged;
  final IncomeTypeModel? selectedOption;
  final String hintText;
  final String incomeType;
  final bool canweshowany;
  final List<IncomeTypeModel>? externalIncomeList;

  const IncomeTypesDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    required this.hintText,
    required this.incomeType,
    required this.canweshowany,
    this.externalIncomeList,
  });

  @override
  State<IncomeTypesDropDown> createState() => _IncomeTypesDropDownState();
}

class _IncomeTypesDropDownState extends State<IncomeTypesDropDown> {
  List<IncomeTypeModel> incomeTypesList = [];
  final ApiService apiService = ApiService();

  Future<void> getIncomeTypeOptions() async {
    debugPrint('getIncomeTypeOptions ${widget.incomeType}');
    try {
      EasyLoading.show();
      var params = {
        "incometype": widget.incomeType,
        "lang":
            (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getincome,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetIncomeTypesResponseModel successResponse =
          GetIncomeTypesResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<IncomeTypeModel> datalist = successResponse.data ?? [];
          int anyIndex =
              datalist.indexWhere((element) => element.incomeId == '999');
          if (anyIndex >= 0) {
            datalist.removeAt(anyIndex);
          }
          incomeTypesList = datalist;
          if (mounted) {
            setState(() {});
          }
        } else {
          incomeTypesList = successResponse.data ?? [];
          if (mounted) {
            setState(() {
              widget.onChanged(incomeTypesList.first);
            });
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('incometypes Dropdown');

    if (widget.externalIncomeList != null &&
        widget.externalIncomeList!.isNotEmpty) {
      // Use the externally provided income list
      incomeTypesList = widget.externalIncomeList!;
      if (widget.canweshowany && incomeTypesList.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            widget.onChanged(incomeTypesList.first);
          }
        });
      }
    } else {
      // Fetch income list from API
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getIncomeTypeOptions();
      });
    }
  }

  @override
  void didUpdateWidget(IncomeTypesDropDown oldWidget) {
    super.didUpdateWidget(oldWidget);

    debugPrint('didUpdateWidget called in IncomeTypesDropDown');

    // Update income list if external list changes
    if (widget.externalIncomeList != null &&
        widget.externalIncomeList!.isNotEmpty &&
        (widget.externalIncomeList != oldWidget.externalIncomeList ||
            widget.key != oldWidget.key)) {
      debugPrint(
          'Updating income list from external source, items: ${widget.externalIncomeList!.length}');
      setState(() {
        incomeTypesList = widget.externalIncomeList!;
      });
    }

    // Also update if income type changes
    if (widget.incomeType != oldWidget.incomeType) {
      debugPrint(
          'Income type changed from ${oldWidget.incomeType} to ${widget.incomeType}');
      if (widget.externalIncomeList == null ||
          widget.externalIncomeList!.isEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          getIncomeTypeOptions();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return (incomeTypesList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (IncomeTypeModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: incomeTypesList.map<DropdownMenuItem<IncomeTypeModel>>(
                (IncomeTypeModel value) {
              return DropdownMenuItem<IncomeTypeModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.income ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Working Employee Dropdown
class WorkingEmployeeDropDown extends StatefulWidget {
  final void Function(WorkingEmployeeModel) onChanged;
  final WorkingEmployeeModel? selectedOption;
  final String employementStatus;
  final String hintText;
  final bool canweshowany;
  const WorkingEmployeeDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    required this.employementStatus,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<WorkingEmployeeDropDown> createState() =>
      _WorkingEmployeeDropDownState();
}

class _WorkingEmployeeDropDownState extends State<WorkingEmployeeDropDown> {
  WorkingEmployeeModel? selectedOption;
  List<WorkingEmployeeModel> employeementsList = [];
  final ApiService apiService = ApiService();

  Future<void> getJobsList() async {
    try {
      EasyLoading.show();
      var params = {
        "Working": widget.employementStatus.replaceAll(' ', ''),
        "lang":
            PPSingletonClass.instance.userLanguageCode == 'en' ? 'en' : 'tel'
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.workingemployee,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetWorkingEmployeeResponseModel successResponse =
          GetWorkingEmployeeResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (widget.canweshowany) {
          debugPrint(
              "1111111111111111111111111111111*******************************");
          List<WorkingEmployeeModel> dataList = successResponse.data ?? [];
          int anyIndex =
              dataList.indexWhere((element) => element.occupationId == '98');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
          employeementsList = dataList;
          if (mounted) {
            setState(() {});
          }
          if (employeementsList.isNotEmpty) {
            // Set the default value to the last item
            setState(() {
              selectedOption = employeementsList[60];
              widget.onChanged(selectedOption!); // Notify parent widget
            });
          }
        } else {
          debugPrint("1111111111111111111111111111111");
          employeementsList = successResponse.data ?? [];
          if (mounted) {
            setState(() {});
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Occupation Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getJobsList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (employeementsList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              // vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (WorkingEmployeeModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: employeementsList
                .map<DropdownMenuItem<WorkingEmployeeModel>>(
                    (WorkingEmployeeModel value) {
              return DropdownMenuItem<WorkingEmployeeModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.occupation ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//heights Dropdown
class HeightDropDown extends StatefulWidget {
  final void Function(HeightModel) onChanged;
  final HeightModel? selectedOption;
  final String placeholdertext;
  const HeightDropDown({
    super.key,
    required this.onChanged,
    required this.placeholdertext,
    required this.selectedOption,
  });

  @override
  State<HeightDropDown> createState() => _HeightDropDownState();
}

class _HeightDropDownState extends State<HeightDropDown> {
  final ApiService apiService = ApiService();

  List<HeightModel> heightsList = [];

  Future<void> getheights() async {
    try {
      EasyLoading.show();
      debugPrint(
          "************************************${PPSingletonClass.instance.userLanguageCode}");
      var params = {
        "height_id": "",
        "lang":
            PPSingletonClass.instance.userLanguageCode == "te" ? "tel" : "eng"
      };
      final authKey = getHmacHashInBase64FromJSON(params);

      Response baseResponse = await apiService.post(
        ApiConstants.height,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetHeightsResponseModel successResponse =
          GetHeightsResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        heightsList = successResponse.data ?? [];
        if (mounted) {
          setState(() {
            // if (widget.placeholdertext == 'Min Height*') {
            //   widget.onChanged(heightsList.first);
            // } else {
            //   widget.onChanged(heightsList[18]);
            // }
          });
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

  @override
  void initState() {
    super.initState();
    debugPrint('Heights Dropdown');
    debugPrint(
        "**************************************${widget.placeholdertext}}");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getheights();
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(
        'Selected height model is ${widget.selectedOption?.toJson()} ${widget.selectedOption?.toJson()}');
    return (heightsList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 2.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.placeholdertext,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (HeightModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: heightsList
                .map<DropdownMenuItem<HeightModel>>((HeightModel value) {
              return DropdownMenuItem<HeightModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2.0,
                  ),
                  child: Text(
                    value.height ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

//Mother Tongue Languages Dropdown

class MotherTongueLanguagesDropdown extends StatefulWidget {
  final void Function(LanguageModel) onChanged;
  final LanguageModel? selectedOption;
  final String hintText;
  final bool isFieldOptional;
  const MotherTongueLanguagesDropdown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    required this.hintText,
    this.isFieldOptional = false,
  });

  @override
  State<MotherTongueLanguagesDropdown> createState() =>
      _MotherTongueLanguagesDropdownState();
}

class _MotherTongueLanguagesDropdownState
    extends State<MotherTongueLanguagesDropdown> {
  @override
  void initState() {
    super.initState();
    debugPrint('Mother Tongue Languages Dropdown');
  }

  @override
  Widget build(BuildContext context) {
    return (motherTongueLanguagesList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: widget.isFieldOptional
                ? null
                : ((value) {
                    if (value == null) {
                      return AppLocalizations.of(context).pleaseselect;
                    }
                    return null;
                  }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (LanguageModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: motherTongueLanguagesList
                .map<DropdownMenuItem<LanguageModel>>((LanguageModel value) {
              return DropdownMenuItem<LanguageModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.langName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

class MultiSelectLanguagesDropDown extends StatefulWidget {
  final String titleLabel;
  final List<String> selectedValues;
  final String errorMessage;
  final void Function(List<String>) onChanged;

  const MultiSelectLanguagesDropDown({
    super.key,
    required this.titleLabel,
    required this.selectedValues,
    this.errorMessage = '',
    required this.onChanged,
  });

  @override
  State<MultiSelectLanguagesDropDown> createState() =>
      _MultiSelectLanguagesDropDownState();
}

class _MultiSelectLanguagesDropDownState
    extends State<MultiSelectLanguagesDropDown> {
  final MultiSelectController<LanguageModel> _controller =
      MultiSelectController<LanguageModel>();

  List<LanguageModel> languagesList = [];
  List<LanguageModel> selectedOptions = [];

  final ApiService apiService = ApiService();

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "languageid": "",
        "lang":
            PPSingletonClass.instance.userLanguageCode == "en" ? "en" : "tel"
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.getmothertongue,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetMotherTongueResponseModel successResponse =
          GetMotherTongueResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        // debugPrint('Success Response======================$languagesList');
        languagesList = successResponse.data ?? [];
        debugPrint(
            'Success Response======================${languagesList.toList()}');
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('MultiSelectLanguagesDropDown Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) => getDropdownOptions());
    // getDropdownOptions();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint(
      '***** Current options are $languagesList and selections are ${widget.selectedValues}',
    );
    selectedOptions = [];
    for (var element in widget.selectedValues) {
      LanguageModel? lang = languagesList.firstWhereOrNull((e) {
        return e.langName == element;
      });
      if (lang != null) {
        selectedOptions.add(lang);
      }
    }

    return languagesList.isNotEmpty
        ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.titleLabel,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                ),
                MultiDropdown<LanguageModel>(
                  items: languagesList.map((LanguageModel value) {
                    return DropdownItem(
                      label: value.langName,
                      value: value,
                    );
                  }).toList(),
                  controller: _controller,
                  enabled: true,
                  searchEnabled: true,
                  chipDecoration: const ChipDecoration(
                    backgroundColor: Colors.yellow,
                    wrap: true,
                    runSpacing: 2,
                    spacing: 10,
                  ),
                  fieldDecoration: FieldDecoration(
                    hintText: widget.selectedValues.isEmpty
                        ? AppLocalizations.of(context).pleaseselect
                        : widget.selectedValues.join(', '),
                    hintStyle:
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.normal,
                            ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  dropdownDecoration: const DropdownDecoration(
                    marginTop: 2,
                    maxHeight: 500,
                    header: Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        'Select languages from the list',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  dropdownItemDecoration: DropdownItemDecoration(
                    selectedIcon:
                        const Icon(Icons.check_box, color: Colors.green),
                    disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return widget.errorMessage;
                    }
                    return null;
                  },
                  onSelectionChange: (selectedItems) {
                    debugPrint("sureaj: $selectedItems");
                    widget
                        .onChanged(selectedItems.map((e) => e.langId).toList());
                  },
                ),
              ],
            ),
          )
        : const SizedBox.shrink();
  }
}

//Educations Dropdown
class EducationsDropDown extends StatefulWidget {
  final void Function(String) onChanged;
  final String selectedOptionId;
  final String placeholdertext;
  final bool canweshowany;
  const EducationsDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOptionId,
    required this.placeholdertext,
    this.canweshowany = true,
  });

  @override
  State<EducationsDropDown> createState() => _EducationsDropDownState();
}

class _EducationsDropDownState extends State<EducationsDropDown> {
  EducationModel? selectedOption;
  List<EducationModel> optionsList = [];
  final ApiService apiService = ApiService();
  bool isLoading = true;

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "languageid": "",
        "lang": (lang == "en") ? "en" : "tel",
      };

      Response baseResponse = await apiService.post(
        ApiConstants.geteducationmaster,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetEducationsResponseModel successResponse =
          GetEducationsResponseModel.fromJson(
        jsonDecode(responseBody),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        List<EducationModel> dataList = successResponse.data ?? [];
        if (!widget.canweshowany) {
          int anyIndex =
              dataList.indexWhere((element) => element.eduId == '11');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
        }
        setState(() {
          optionsList = dataList;
          // Set selectedOption based on selectedOptionId or default to first
          selectedOption = optionsList.firstWhereOrNull(
                  (element) => element.eduId == widget.selectedOptionId) ??
              (optionsList.isNotEmpty ? optionsList.first : null);
          isLoading = false;
        });
        // Notify parent only if selectedOption is not null
        if (selectedOption != null) {
          widget.onChanged(selectedOption!.eduId!);
        }
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
        setState(() {
          isLoading = false;
        });
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Educations Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return (optionsList.isNotEmpty)
        ? DropdownButtonFormField<EducationModel>(
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.placeholdertext,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: selectedOption,
            onChanged: (EducationModel? newValue) {
              setState(() {
                selectedOption = newValue;
              });
              if (newValue != null) {
                widget.onChanged(newValue.eduId!);
              }
            },
            items: optionsList
                .map<DropdownMenuItem<EducationModel>>((EducationModel value) {
              return DropdownMenuItem<EducationModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.eduName ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text('No education options found'),
          );
  }
}

//Professions Dropdown
class ProfessionsDropDown extends StatefulWidget {
  final void Function(DisciplineModel) onChanged;
  final DisciplineModel? selectedOption;
  const ProfessionsDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
  });

  @override
  State<ProfessionsDropDown> createState() => _ProfessionsDropDownState();
}

class _ProfessionsDropDownState extends State<ProfessionsDropDown> {
  List<DisciplineModel> optionsList = [];
  final ApiService apiService = ApiService();

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {
        "disciplineid": "",
        "lang": ApiConstants.languageId,
      };
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.professions,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetDisciplineResponseModel successResponse =
          GetDisciplineResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        optionsList = successResponse.data ?? [];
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
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Professions Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (optionsList.isNotEmpty)
        ? DropdownButtonFormField(
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                AppLocalizations.of(context).profession,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (DisciplineModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: optionsList.map<DropdownMenuItem<DisciplineModel>>(
                (DisciplineModel value) {
              return DropdownMenuItem<DisciplineModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    value.discipline ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

// Occupations MultiSelect Dropdown
class OccupationsMultiSelectDropDown extends StatefulWidget {
  final void Function(List<String>) onChanged;
  final List<String> selectedOptionIds;
  final String hintText;
  final bool canweshowany;

  const OccupationsMultiSelectDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOptionIds,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<OccupationsMultiSelectDropDown> createState() =>
      _OccupationsMultiSelectDropDownState();
}

class _OccupationsMultiSelectDropDownState
    extends State<OccupationsMultiSelectDropDown> {
  List<OccupationModel> optionsList = [];
  List<OccupationModel> selectedOptions = [];
  final ApiService apiService = ApiService();

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {"occupationid": "", "lang": (lang == "en") ? "en" : "tel"};

      Response baseResponse = await apiService.post(
        ApiConstants.occupation,
        {"type": '', "Authkey": '', "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetOccupationModelResponseModel successResponse =
          GetOccupationModelResponseModel.fromJson(jsonDecode(responseBody));
      EasyLoading.dismiss();

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        List<OccupationModel> dataList = successResponse.data ?? [];

        if (!widget.canweshowany) {
          int anyIndex = dataList.indexWhere((e) => e.occupationId == '107');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
        }

        setState(() {
          optionsList = dataList;
        });
      } else {
        EasyLoading.showError(
            successResponse.errorDetails?.first.errorDescription ??
                "API Error");
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.selectedOptionIds.isNotEmpty && optionsList.isNotEmpty) {
      selectedOptions = optionsList
          .where((item) =>
              widget.selectedOptionIds.contains(item.occupationId ?? ''))
          .toList();
    }

    return (optionsList.isNotEmpty)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
            child: MultiSelectDialogField<OccupationModel>(
              items: optionsList
                  .map((e) =>
                      MultiSelectItem<OccupationModel>(e, e.occupation ?? ''))
                  .toList(),
              initialValue: selectedOptions,
              title: Text(widget.hintText),
              buttonText: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 1),
                borderRadius: BorderRadius.circular(22.0),
              ),
              buttonIcon: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: appThemeMerunColor,
              ),
              searchable: true,
              onConfirm: (List<OccupationModel> selected) {
                setState(() {
                  selectedOptions = selected;
                });
                widget.onChanged(
                    selected.map((e) => e.occupationId ?? '').toList());
              },
            ),
          )
        : const Center(child: Text(''));
  }
}

//Occupation Dropdown
class OccupationsDropDown extends StatefulWidget {
  final void Function(OccupationModel) onChanged;
  final OccupationModel? selectedOption;
  final String hintText;
  final bool canweshowany;
  const OccupationsDropDown({
    super.key,
    required this.onChanged,
    required this.selectedOption,
    required this.hintText,
    required this.canweshowany,
  });

  @override
  State<OccupationsDropDown> createState() => _OccupationsDropDownState();
}

class _OccupationsDropDownState extends State<OccupationsDropDown> {
  List<OccupationModel> optionsList = [];
  final ApiService apiService = ApiService();

  Future<void> getDropdownOptions() async {
    try {
      EasyLoading.show();
      var params = {"occupationid": "", "lang": (lang == "en") ? "en" : "tel"};
      // final authKey = getHmacHashInBase64FromString(params);

      Response baseResponse = await apiService.post(
        ApiConstants.occupation,
        {"type": '', "Authkey": '', "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      GetOccupationModelResponseModel successResponse =
          GetOccupationModelResponseModel.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (!widget.canweshowany) {
          List<OccupationModel> dataList = successResponse.data ?? [];
          int anyIndex =
              dataList.indexWhere((element) => element.occupationId == '107');
          if (anyIndex >= 0) {
            dataList.removeAt(anyIndex);
          }
          optionsList = dataList;
          if (mounted) {
            setState(() {});
          }
        } else {
          optionsList = successResponse.data ?? [];
          if (mounted) {
            setState(() {});
          }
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

  @override
  void initState() {
    super.initState();
    debugPrint('Occupations Dropdown');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getDropdownOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return (optionsList.isNotEmpty)
        ? DropdownButtonFormField(
            isExpanded: true,
            padding: const EdgeInsets.symmetric(
              // vertical: 2.0,
              horizontal: 4.0,
            ),
            borderRadius: const BorderRadius.all(Radius.circular(12.0)),
            validator: ((value) {
              if (value == null) {
                return AppLocalizations.of(context).pleaseselect;
              }
              return null;
            }),
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: appThemeMerunColor,
            ),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(20.0),
                ),
              ),
              label: Text(
                widget.hintText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ),
            initialValue: widget.selectedOption,
            onChanged: (OccupationModel? newValue) {
              widget.onChanged(newValue!);
            },
            items: optionsList.map<DropdownMenuItem<OccupationModel>>(
                (OccupationModel value) {
              return DropdownMenuItem<OccupationModel>(
                value: value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2.0,
                  ),
                  child: Text(
                    value.occupation ?? '',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              );
            }).toList(),
          )
        : const Center(
            child: Text(''),
          );
  }
}

// class ReligionSelectionWidget extends StatefulWidget {
//   final bool canWeShowAny;
//   final void Function(
//     String,
//     String,
//     String,
//     String,
//     String,
//     String,
//   ) onSelection;

//   const ReligionSelectionWidget({
//     super.key,
//     required this.onSelection,
//     this.canWeShowAny = false,
//   });

//   @override
//   State<ReligionSelectionWidget> createState() =>
//       _ReligionSelectionWidgetState();
// }

// class _ReligionSelectionWidgetState extends State<ReligionSelectionWidget> {
//   int casteWidgetKey = Random().nextInt(100);
//   int subCasteWidgetKey = Random().nextInt(1000) + 100;

//   ReligionModel? selectedReligion;
//   CasteModel? selectedCaste;

//   final casteController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     debugPrint(
//         'ReligionSelectionWidget, do we need to show any ${widget.canWeShowAny}');
//     return Column(
//       children: [
//         ReligionsDropDown(
//           canweshowany: widget.canWeShowAny,
//           onChanged: (ReligionModel religion) {
//             setState(() {
//               selectedReligion = religion;
//               debugPrint(
//                   'selectedReligion ${selectedReligion?.labelName} ${selectedReligion?.valueId}');
//               casteWidgetKey += 1;
//               subCasteWidgetKey += 1;
//             });
//             widget.onSelection(
//               selectedReligion!.valueId!,
//               '',
//               '',
//               selectedReligion!.labelName!,
//               '',
//               '',
//             );
//           },
//           selectedOption: selectedReligion,
//         ),
//         (selectedReligion?.valueId == '1' || selectedReligion?.valueId == '3')
//             ? CastesDropDown(
//                 canweshowany: widget.canWeShowAny,
//                 key: Key(casteWidgetKey.toString()),
//                 religionId: selectedReligion!.valueId!,
//                 selectedCasteId: selectedCaste?.casteId ?? '',
//                 onChanged: (CasteModel newValue) {
//                   setState(() {
//                     selectedCaste = newValue;
//                     debugPrint(
//                         'selectedCaste ${selectedCaste?.casteName} ${selectedCaste?.casteId}');
//                     subCasteWidgetKey += 1;
//                   });
//                   widget.onSelection(
//                     selectedReligion!.valueId!,
//                     selectedCaste!.casteId!,
//                     '',
//                     selectedReligion!.labelName!,
//                     selectedCaste!.casteName!,
//                     '',
//                   );
//                 })
//             // : (selectedReligion?.valueId == '20')
//             //     ? PPFormTextfield(948640
//             //         type: PPFormTextFieldType.custom,
//             //         hintText: AppLocalizations.of(context).caste,
//             //         controller: casteController,
//             //         enableBorder: enabeldBorder,
//             //         focusedBorder: focusedBorder,
//             //       )
//             : const SizedBox(),
//         (selectedReligion != null)
//             ? ((selectedReligion!.valueId! == '2'))
//                 ? DenominationsDropDown(
//                     canweshowany: widget.canWeShowAny,
//                     key: Key(subCasteWidgetKey.toString()),
//                     onChanged: (SubCasteModel subcaste) {
//                       debugPrint(
//                         'Selected Sub Caste ${subcaste.denomination} ${subcaste.denominationId}',
//                       );
//                       widget.onSelection(
//                         selectedReligion!.valueId!,
//                         selectedCaste!.casteId!,
//                         subcaste.denominationId!,
//                         selectedReligion!.labelName!,
//                         selectedCaste!.casteName!,
//                         subcaste.denomination!,
//                       );
//                       setState(() {});
//                     },
//                     religionId: selectedReligion!.valueId!,
//                   )
//                 : const SizedBox()
//             : const SizedBox(),
//       ],
//     );
//   }
// }

class ReligionSelectionWidget extends StatefulWidget {
  final bool canWeShowAny;
  final bool? showcaste;
  final bool? showdeno;

  final void Function(
    String,
    String,
    String,
    String,
    String,
    String,
  ) onSelection;

  const ReligionSelectionWidget({
    super.key,
    required this.onSelection,
    this.canWeShowAny = false,
    this.showcaste = false,
    this.showdeno = false,
  });

  @override
  State<ReligionSelectionWidget> createState() =>
      _ReligionSelectionWidgetState();
}

class _ReligionSelectionWidgetState extends State<ReligionSelectionWidget> {
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  ReligionModel? selectedReligion;
  CasteModel? selectedCaste;
  List<String>? selectedCasteIds = [];
  String selectedReligionId = '';
  String selectedDenominationSubsectId = '';

  final casteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    debugPrint(
        'ReligionSelectionWidget, do we need to show any ${widget.canWeShowAny}');
    return Column(
      children: [
        ReligionsDropDown(
          canweshowany: widget.canWeShowAny,
          onChanged: (ReligionModel? religion) {
            if (religion == null) return;
            setState(() {
              selectedReligion = religion;
              debugPrint(
                  'selectedReligion ${selectedReligion?.labelName} ${selectedReligion?.valueId}');
              casteWidgetKey += 1;
              subCasteWidgetKey += 1;
            });
            widget.onSelection(
              selectedReligion?.valueId ?? '',
              '',
              '',
              selectedReligion?.labelName ?? '',
              '',
              '',
            );
          },
          selectedOption: selectedReligion,
        ),
        SizedBox(
          height: kDefaultPadding,
        ),
        (selectedReligion != null && selectedReligion?.valueId != '20')
            //     (selectedReligion!.valueId == '1' ||
            //         selectedReligion!.valueId == '3') ||
            // (widget.showcaste == true && selectedReligion?.valueId == '2'))

            ? CastesDropDown(
                canweshowany: widget.canWeShowAny,
                key: Key(casteWidgetKey.toString()),
                religionId: selectedReligion?.valueId ?? '',
                selectedCasteId: selectedCaste?.casteId ?? '',
                onChanged: (CasteModel? newValue) {
                  if (newValue == null) return;
                  setState(() {
                    selectedCaste = newValue;
                    debugPrint(
                        'selectedCaste ${selectedCaste?.casteName} ${selectedCaste?.casteId}');
                    subCasteWidgetKey += 1;
                  });
                  widget.onSelection(
                    selectedReligion?.valueId ?? '',
                    selectedCaste?.casteId ?? '',
                    '',
                    selectedReligion?.labelName ?? '',
                    selectedCaste?.casteName ?? '',
                    '',
                  );
                },
              )
            : const SizedBox(),
        SizedBox(
          height: kDefaultPadding,
        ),
        (selectedReligion != null &&
                ((selectedReligion!.valueId == '2' ||
                        widget.showdeno == true) ||
                    selectedReligion!.valueId == '3'))
            ? DenominationsDropDown(
                canweshowany: widget.canWeShowAny,
                key: Key(subCasteWidgetKey.toString()),
                onChanged: (SubCasteModel? subcaste) {
                  if (subcaste == null) return;
                  debugPrint(
                    'Selected Sub Caste ${subcaste.denomination} ${subcaste.denominationId}',
                  );
                  widget.onSelection(
                    selectedReligion?.valueId ?? '',
                    selectedCaste?.casteId ?? '',
                    subcaste.denominationId ?? '',
                    selectedReligion?.labelName ?? '',
                    selectedCaste?.casteName ?? '',
                    subcaste.denomination ?? '',
                  );
                  setState(() {});
                },
                religionId: selectedReligion?.valueId ?? '',
              )
            : const SizedBox(),
      ],
    );
  }
}

class ReligionMultiSelectionWidget extends StatefulWidget {
  final bool canWeShowAny;
  final bool? showcaste;
  final bool? showdeno;

  final void Function(String, String, String, String, String, String,
      List<String>? selectCasteIds) onSelection;

  const ReligionMultiSelectionWidget({
    super.key,
    required this.onSelection,
    this.canWeShowAny = false,
    this.showcaste = false,
    this.showdeno = false,
  });

  @override
  ReligionSelectionWidgetStates createState() =>
      ReligionSelectionWidgetStates();
}

class ReligionSelectionWidgetStates
    extends State<ReligionMultiSelectionWidget> {
  int casteWidgetKey = Random().nextInt(100);
  int subCasteWidgetKey = Random().nextInt(1000) + 100;

  ReligionModel? selectedReligion;
  CasteModel? selectedCaste;
  List<String>? selectedCasteIds = [];
  String selectedReligionId = '';
  String selectedDenominationSubsectId = '';

  final casteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    debugPrint(
        'ReligionSelectionWidget, do we need to show any ${widget.canWeShowAny}');
    return Column(
      children: [
        ReligionsDropDown(
          canweshowany: widget.canWeShowAny,
          onChanged: (ReligionModel? religion) {
            if (religion == null) return;
            setState(() {
              selectedReligion = religion;
              debugPrint(
                  'selectedReligion ${selectedReligion?.labelName} ${selectedReligion?.valueId}');
              casteWidgetKey += 1;
              subCasteWidgetKey += 1;
            });
            widget.onSelection(selectedReligion?.valueId ?? '', '', '',
                selectedReligion?.labelName ?? '', '', '', selectedCasteIds);
          },
          selectedOption: selectedReligion,
        ),
        (selectedReligion != null && selectedReligion?.valueId != '20')
            //     (selectedReligion!.valueId == '1' ||
            //         selectedReligion!.valueId == '3') ||
            // (widget.showcaste == true && selectedReligion?.valueId == '2'))
            ? CastesMultiSelectionDropDown(
                key: Key(casteWidgetKey.toString()),
                onChanged: (List<String> newSelectedCasteIds) {
                  setState(() {
                    selectedCasteIds = newSelectedCasteIds;
                    selectedDenominationSubsectId = '';
                    subCasteWidgetKey += 1;
                  });
                  debugPrint('SELECTED CASTES: $selectedCasteIds');

                  // Trigger the onSelection callback with updated caste IDs
                  widget.onSelection(
                    selectedReligion?.valueId ?? '',
                    '',
                    selectedDenominationSubsectId,
                    selectedReligion?.labelName ?? '',
                    '',
                    '',
                    selectedCasteIds,
                  );
                },
                religionId: selectedReligionId,
                selectedCasteIds:
                    selectedCasteIds ?? [], // Ensure this is non-null
                canweshowany: true,
              )
            : const SizedBox(),
        // ? CastesDropDown(
        //     canweshowany: widget.canWeShowAny,
        //     key: Key(casteWidgetKey.toString()),
        //     religionId: selectedReligion?.valueId ?? '',
        //     selectedCasteId: selectedCaste?.casteId ?? '',
        //     onChanged: (CasteModel? newValue) {
        //       if (newValue == null) return;
        //       setState(() {
        //         selectedCaste = newValue;
        //         debugPrint(
        //             'selectedCaste ${selectedCaste?.casteName} ${selectedCaste?.casteId}');
        //         subCasteWidgetKey += 1;
        //       });
        //       widget.onSelection(
        //         selectedReligion?.valueId ?? '',
        //         selectedCaste?.casteId ?? '',
        //         '',
        //         selectedReligion?.labelName ?? '',
        //         selectedCaste?.casteName ?? '',
        //         '',
        //       );
        //     },
        //   )
        // : const SizedBox(),
        (selectedReligion != null &&
                ((selectedReligion!.valueId == '2' ||
                        widget.showdeno == true) ||
                    selectedReligion!.valueId == '3'))
            ? DenominationsMultiSelectionDropDown(
                canweshowany: widget.canWeShowAny,
                key: Key(subCasteWidgetKey.toString()),
                onChanged: (List<String> selectedDenominationIds) {
                  if (selectedDenominationIds.isEmpty) return;
                  debugPrint(
                      'Selected Denominations: $selectedDenominationIds');

                  // Assuming selectedDenominationIds contains valid IDs, update state accordingly
                  setState(() {
                    selectedCasteIds = selectedDenominationIds;
                  });

                  widget.onSelection(
                    selectedReligion?.valueId ?? '',
                    selectedCaste?.casteId ?? '',
                    selectedDenominationIds
                        .join(','), // Pass all selected denominations
                    selectedReligion?.labelName ?? '',
                    selectedCaste?.casteName ?? '',
                    selectedDenominationIds.join(
                        ','), // Ensure proper denomination names if needed
                    selectedCasteIds,
                  );
                },
                religionId: selectedReligion?.valueId ?? '',
                selectedDenominationIds:
                    selectedCasteIds ?? [], // Ensure the correct list is passed
              )

            // DenominationsDropDown(
            //     canweshowany: widget.canWeShowAny,
            //     key: Key(subCasteWidgetKey.toString()),
            //     onChanged: (SubCasteModel? subcaste) {
            //       if (subcaste == null) return;
            //       debugPrint(
            //         'Selected Sub Caste ${subcaste.denomination} ${subcaste.denominationId}',
            //       );
            //       widget.onSelection(
            //           selectedReligion?.valueId ?? '',
            //           selectedCaste?.casteId ?? '',
            //           subcaste.denominationId ?? '',
            //           selectedReligion?.labelName ?? '',
            //           selectedCaste?.casteName ?? '',
            //           subcaste.denomination ?? '',
            //           selectedCasteIds);
            //       setState(() {});
            //     },
            //     religionId: selectedReligion?.valueId ?? '',
            //   )
            : const SizedBox(),
      ],
    );
  }
}

class PPMultiSelectionDropdown extends StatelessWidget {
  final String titleLabel;
  final List<DropdownItem> multiselectedValues;
  final String errorMessage;
  final List<DropdownItem> valuesList;
  //final List<MyDropDownItemModel> valuesListt;
  final void Function(List<DropdownItem>) onChanged;

  PPMultiSelectionDropdown({
    super.key,
    required this.titleLabel,
    required this.multiselectedValues,
    required this.valuesList,
    this.errorMessage = '',
    required this.onChanged,
    //this.valuesListt = [],
  });

  final MultiSelectController<DropdownItem> _controller =
      MultiSelectController<DropdownItem>();
  @override
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FormField<List<DropdownItem>>(
        initialValue: multiselectedValues,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return errorMessage;
          }
          return null;
        },
        builder: (FormFieldState<List<DropdownItem>> state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titleLabel,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                    ),
              ),
              MultiDropdown<DropdownItem>(
                items: valuesList
                    .map((item) => DropdownItem<DropdownItem>(
                        value: item, label: item.label))
                    .toList(),
                controller: _controller,
                enabled: true,
                searchEnabled: true,
                chipDecoration: const ChipDecoration(
                  backgroundColor: Colors.yellow,
                  wrap: true,
                  runSpacing: 2,
                  spacing: 10,
                ),
                fieldDecoration: FieldDecoration(
                  hintText: multiselectedValues.isEmpty
                      ? AppLocalizations.of(context).pleaseselect
                      : multiselectedValues
                          .map((item) => item.label)
                          .join(', '),
                  hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                      ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.black87,
                    ),
                  ),
                ),
                dropdownDecoration: const DropdownDecoration(
                  marginTop: 2,
                  maxHeight: 500,
                  header: Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      'Select options from the list',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                dropdownItemDecoration: DropdownItemDecoration(
                  selectedIcon:
                      const Icon(Icons.check_box, color: Colors.green),
                  disabledIcon: Icon(Icons.lock, color: Colors.grey),
                ),
                onSelectionChange: (selectedItems) {
                  debugPrint("OnSelectionChange: $selectedItems");
                  onChanged(selectedItems);
                  state.didChange(selectedItems); // ← very important
                },
              ),
              if (state.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    state.errorText!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
