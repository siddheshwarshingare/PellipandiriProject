import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/views/afterlogin/searchprofiles/searchprofilewidget.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class SearchProfileScreen extends StatefulWidget {
  const SearchProfileScreen({super.key});

  @override
  State<SearchProfileScreen> createState() => _SearchProfileScreenState();
}

class _SearchProfileScreenState extends State<SearchProfileScreen> {
  String selectedOption = PPSingletonClass.instance.userLanguageCode == 'en'
      ? 'By Profile Id'
      : 'ప్రొఫైల్‌ ఐడీ ఆధారంగా';

  List<String> optionsList = [
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'By Profile Id'
        : 'ప్రొఫైల్‌ ఐడీ ఆధారంగా',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By Star & Raasi'
        : 'రాశి & నక్షత్రం ఆధారంగా',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By Profession'
        : 'వృత్తి ఆధారంగా శోధించండి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By State & City'
        : 'రాష్ట్రం & నగరం వారీగా శోధించండి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By Annual Income'
        : 'వార్షిక ఆదాయం ద్వారా శోధించండి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By Education'
        : 'విద్యార్హత ఆధారంగా శోధించండి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Search By Community'
        : 'సామాజిక వర్గం ఆధారంగా శోధించండి',
    PPSingletonClass.instance.userLanguageCode == 'en'
        ? 'Advance Search'
        : 'అడ్వాన్స్ సెర్చ్',
  ];

  @override
  Widget build(BuildContext context) {
    debugPrint('selectedOption $selectedOption');
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: kDefaultPadding,
            ),
            Center(
              child: titleWithDecorationBottom(
                  context, AppLocalizations.of(context).search),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            StringsDropDownWidget(
              selectedValue: selectedOption,
              titleLabel: AppLocalizations.of(context).select,
              valuesList: optionsList,
              errorMessage: AppLocalizations.of(context).pleaseselect,
              onChanged: (String? newValue) {
                setState(() {
                  selectedOption = newValue!;
                  debugPrint(
                      'Selected Search Option is $selectedOption ${optionsList[7]}');
                });
              },
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            (selectedOption == optionsList[0])
                ? const SearchByProfileIdWidget()
                : const SizedBox(),
            (selectedOption == optionsList[1])
                ? const SearchByRaasiAndStarWidget()
                : const SizedBox(),
            (selectedOption == optionsList[2])
                ? const SearchByProfessionWidget()
                : const SizedBox(),
            (selectedOption == optionsList[3])
                ? const SearchByStateCityWidget()
                : const SizedBox(),
            (selectedOption == optionsList[4])
                ? const SearchByAnnualIncomeWidget()
                : const SizedBox(),
            (selectedOption == optionsList[5])
                ? const SearchByEducationWidget()
                : const SizedBox(),
            (selectedOption == optionsList[6])
                ? const SearchByCommunityWidget()
                : const SizedBox(),
            (selectedOption == optionsList[7])
                ? const SearchByAdvanceSearchWidget()
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
