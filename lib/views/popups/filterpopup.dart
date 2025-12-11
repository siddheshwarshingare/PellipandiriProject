import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppdropdownfield.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class GenderAgeReligionFilterPopup extends StatefulWidget {
  final void Function(
    MyDropDownItemModel gender,
    int minAge,
    int maxAge,
    String religionId,
    String casteId,
    String subCasteId,
  ) onSelection;
  const GenderAgeReligionFilterPopup({
    super.key,
    required this.onSelection,
  });

  @override
  State<GenderAgeReligionFilterPopup> createState() =>
      _GenderAgeReligionFilterPopupState();
}

class _GenderAgeReligionFilterPopupState
    extends State<GenderAgeReligionFilterPopup> {
  final quickSearchForm = GlobalKey<FormState>();

  MyDropDownItemModel selectedGender = gendersList.first;

  String selectedReligionId = '';
  String selectedCasteId = '';
  String selectedSubCasteId = '';

  int selectedMinAge = 21;

  int selectedMaxAge = 35;

  @override
  Widget build(BuildContext context) {
    // selectedMinAge = (selectedGender == gendersList.first) ? 21 : 18;
    List<String> agesList = List.generate(
        (61 - selectedMinAge), (i) => (i + selectedMinAge).toString());

    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: quickSearchForm,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: titleWithDecorationBottom(
                    context,
                    AppLocalizations.of(context).filter,
                  ),
                ),
                DropDownOption(
                    titleLabel: AppLocalizations.of(context).lookingfor,
                    selectedValue: selectedGender,
                    errorMessage: AppLocalizations.of(context).pleaseselect,
                    valuesList: gendersList,
                    onChanged: (MyDropDownItemModel newValue) {
                      selectedGender = newValue;
                    }),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                  ),
                  child: Text(
                    AppLocalizations.of(context).age,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
                StringsDropDownWidget(
                  selectedValue: selectedMinAge.toString(),
                  titleLabel:
                      '${AppLocalizations.of(context).min} ${AppLocalizations.of(context).age}',
                  valuesList: agesList,
                  errorMessage: AppLocalizations.of(context).pleaseselect,
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      selectedMinAge = int.parse(newValue);
                      if (mounted) {
                        setState(() {});
                      }
                    }
                  },
                ),
                StringsDropDownWidget(
                  selectedValue: selectedMaxAge.toString(),
                  titleLabel:
                      '${AppLocalizations.of(context).max} ${AppLocalizations.of(context).age}',
                  valuesList: agesList,
                  errorMessage: AppLocalizations.of(context).pleaseselect,
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        selectedMaxAge = int.parse(newValue);
                      });
                    }
                  },
                ),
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
                const SizedBox(
                  height: kDefaultPadding,
                ),
                Center(
                  child: PPCTextButton(
                    bgColor: appThemeMerunColor,
                    borderColor: appThemeMerunColor,
                    titleColor: appThemeYellowBgColor,
                    titleText: AppLocalizations.of(context).submit,
                    onClick: () {
                      debugPrint('Submit tapped in filter popup');
                      Navigator.of(context).pop();
                      widget.onSelection(
                        selectedGender,
                        selectedMinAge,
                        selectedMaxAge,
                        selectedReligionId,
                        selectedCasteId,
                        selectedSubCasteId,
                      );
                    },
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
