import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/sidemenu/help/fraudform.dart';
import 'package:pellipandiri/views/sidemenu/help/grievanceform.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
// AppLocalizations.of(context).name

class ReportFraudScreen extends StatefulWidget {
  const ReportFraudScreen({super.key});

  @override
  State<ReportFraudScreen> createState() => _ReportFraudScreenState();
}

class _ReportFraudScreenState extends State<ReportFraudScreen> {
  int selectedIndex = 0;
  void updateSelection(int index) {
    debugPrint('updateSelection $index');
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: titleWithDecorationBottom(
                    context,
                    AppLocalizations.of(context).reportfraudgrievance,
                    // 'Report Fraud /  Grievance',
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PPCTextButton(
                      titleText: AppLocalizations.of(context).reportfraud,
                      onClick: () => updateSelection(0),
                      titleColor: (selectedIndex == 0)
                          ? appThemeYellowBgColor
                          : appThemeMerunColor,
                      borderColor: (selectedIndex == 0)
                          ? appThemeMerunColor
                          : appThemeYellowBgColor,
                      bgColor: (selectedIndex == 0)
                          ? appThemeMerunColor
                          : appThemeYellowBgColor,
                    ),
                    PPCTextButton(
                      titleText: AppLocalizations.of(context).reportgrievance,
                      onClick: () => updateSelection(1),
                      titleColor: (selectedIndex == 1)
                          ? appThemeYellowBgColor
                          : appThemeMerunColor,
                      borderColor: (selectedIndex == 1)
                          ? appThemeMerunColor
                          : appThemeYellowBgColor,
                      bgColor: (selectedIndex == 1)
                          ? appThemeMerunColor
                          : appThemeYellowBgColor,
                    ),
                  ],
                ),
                (selectedIndex == 0)
                    ? const ReportFraudFormWidget()
                    : const ReportGrievanceFormWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
