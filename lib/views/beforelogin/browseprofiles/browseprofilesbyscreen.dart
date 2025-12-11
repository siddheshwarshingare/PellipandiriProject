import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/beforelogin/browseprofiles/browseprofilesresultsscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class BrowseProfileByScreen extends StatefulWidget {
  const BrowseProfileByScreen({super.key});

  @override
  State<BrowseProfileByScreen> createState() => _BrowseProfileByScreenState();
}

class BrowseProfileFilterChipModel {
  String label;
  String searchKey;
  String searchValue;
  bool isSelected;

  BrowseProfileFilterChipModel(
    this.label,
    this.isSelected,
    this.searchKey,
    this.searchValue,
  );
}

class _BrowseProfileByScreenState extends State<BrowseProfileByScreen> {
  MyDropDownItemModel selectedGender = gendersList.first;
  int selectedMinAge = 18;
  int selectedMaxAge = 60;
  String searchkey = '';
  String searchvalue = '';
  String selectedReligionId = '1';
  String selectedCasteId = '';

  List<Widget> generateFilterChipsList(
    List<BrowseProfileFilterChipModel> chipsList,
  ) {
    List<Widget> chips = [];
    for (int i = 0; i < chipsList.length; i++) {
      Widget item = Padding(
        padding: const EdgeInsets.only(
          left: 4,
          right: 4,
        ),
        child: FilterChip(
          checkmarkColor: Colors.grey,
          label: Text(chipsList[i].label),
          side: BorderSide(width: 1.5, color: Colors.grey.shade50),
          labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.normal,
              ),
          backgroundColor: Colors.white,
          selected: chipsList[i].isSelected,
          selectedColor: Colors.white,
          onSelected: (bool value) {
            setState(() {
              chipsList[i].isSelected = value;
              searchkey = chipsList[i].searchKey;
              searchvalue = chipsList[i].searchValue;
            });
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) => BrowseProfilesResultsScreen(
                  searchkey: searchkey,
                  searchvalue: searchvalue,
                  gender: selectedGender,
                  minAge: selectedMinAge,
                  maxAge: selectedMaxAge,
                  religionId: (chipsList[i].searchKey == '1')
                      ? searchvalue
                      : selectedReligionId,
                  casteId: selectedCasteId,
                ),
              ),
            );
          },
        ),
      );
      chips.add(item);
    }
    return chips;
  }

  @override
  void initState() {
    super.initState();
    debugPrint('Browse Profiles By');
  }

  @override
  Widget build(BuildContext context) {
    final List<BrowseProfileFilterChipModel> religionChipsList = [
      BrowseProfileFilterChipModel(
        AppLocalizations.of(context).hindu,
        false,
        '1',
        '1',
      ),
      BrowseProfileFilterChipModel(
        AppLocalizations.of(context).christian,
        false,
        '1',
        '3',
      ),
      BrowseProfileFilterChipModel(
        AppLocalizations.of(context).muslim,
        false,
        '1',
        '2',
      ),
      BrowseProfileFilterChipModel(
        AppLocalizations.of(context).others,
        false,
        '1',
        'others',
      ),
    ];

    final List<BrowseProfileFilterChipModel> casteChipsList = [
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).kamma, false, '2', '124'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).kapu, false, '2', '126'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).padmashali, false, '2', '201'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).reddy, false, '2', '221'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).brahmin, false, '2', '27'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).aryavysya, false, '2', '11'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mudiraj, false, '2', '186'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).yadava, false, '2', '291'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mala, false, '2', '614'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).othercastes, false, '2', 'others'),
    ];

    final List<BrowseProfileFilterChipModel> regionChipsList = [
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).andhrapradesh, false, '3', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).telangana, false, '3', '3193'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).karnataka, false, '3', '17'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).tamilnadu, false, '3', '31'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).otherstates, false, '3', 'others'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).usa, false, '4', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).canada, false, '4', '5'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).australia, false, '4', '6'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).othercountries, false, '4', 'others'),
    ];

    final List<BrowseProfileFilterChipModel> professionsChipsList = [
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).itsoftwareengineer, false, '5', '103'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).business, false, '5', '15'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).governmentemployee, false, '5', '44'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).doctor, false, '5', '31'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).police, false, '5', '104'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).banker, false, '5', '12'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).accountant, false, '5', '3'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).lawyer, false, '5', '54'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).otherprofessions, false, '3', 'others'),
    ];

    final List<BrowseProfileFilterChipModel> qualificationsChipsList = [
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).btech, false, '6', '1'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mba, false, '6', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).degree, false, '6', '1'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mtech, false, '6', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mca, false, '6', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).msmd, false, '6', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mbbsbds, false, '6', '3'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).postgraduation, false, '6', '2'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).mpharmacy, false, '6', '3'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).ca, false, '6', '1'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).others, false, '6', '11'),
    ];

    final List<BrowseProfileFilterChipModel> subRegionChipsList = [
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).hyderabad, false, '7', '12'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).vijayawada, false, '7', '35'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).visakhapatnam, false, '7', '36'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).tirupati, false, '7', 'others'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).rajamahendravaram, false, '7', '28'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).guntur, false, '7', '11'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).khammam, false, '7', '15'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).warangal, false, '7', '37'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).bengaluru, false, '7', '249'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).chennai, false, '7', '513'),
      BrowseProfileFilterChipModel(
          AppLocalizations.of(context).othercities, false, '7', ''),
    ];

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        children: [
          const SizedBox(
            height: kDefaultPadding,
          ),
          Center(
            child: underLineText(
              context,
              AppLocalizations.of(context).browsematrimonialprofilesby,
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).religion,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              religionChipsList,
            ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).caste,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              casteChipsList,
            ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).region,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              regionChipsList,
            ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).profession,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              professionsChipsList,
            ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).qualification,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              qualificationsChipsList,
            ),
          ),
          PPCTextButton(
            titleText: AppLocalizations.of(context).citydistrict,
            onClick: null,
            titleColor: appThemeMerunColor,
            borderColor: appThemeYellowBgColor,
            bgColor: appThemeYellowBgColor,
          ),
          Wrap(
            spacing: 8,
            direction: Axis.horizontal,
            children: generateFilterChipsList(
              subRegionChipsList,
            ),
          ),
        ],
      ),
    );
  }
}
