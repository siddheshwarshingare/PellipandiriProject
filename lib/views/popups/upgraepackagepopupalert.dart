import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class UpgradeYourPackagePopupAlert extends StatelessWidget {
  final int remaingDays;
  const UpgradeYourPackagePopupAlert({
    super.key,
    required this.remaingDays,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint(
        "55555555555555555555555555555555555555555555555============$remaingDays");
    return Padding(
      padding: const EdgeInsets.only(top: 150),
      child: AlertDialog(
        contentPadding: const EdgeInsets.all(0.0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(16.0),
          ),
        ),
        content: SizedBox(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 48.0,
                color: HexColor('FEA506'),
                child: Center(
                  child: Text(
                    // 'Upgrade to Paid Membership',
                    // PPSingletonClass.instance.afterLoginHomeData.
                    AppLocalizations.of(context).renewalalert,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Container(
                  color: HexColor('D9D9D9'),
                  padding: const EdgeInsets.all(6.0),
                  margin: const EdgeInsets.all(8.0),
                  child: Text(
                    remaingDays >= 1 && remaingDays <= 7
                        ? AppLocalizations.of(context)
                            .yourpackageisabouttoexpirerenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities
                        : AppLocalizations.of(context)
                            .yourpackagehasexpiredrenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities,
                  )),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText: AppLocalizations.of(context).upgrade,
                  onClick: () {
                    debugPrint('Lets upgrade paid');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const PackagesScreen(),
                      ),
                    );
                  },
                  titleColor: Colors.white,
                  borderColor: appThemeMerunColor,
                  bgColor: appThemeMerunColor,
                ),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    AppLocalizations.of(context).close,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.normal,
                          color: Colors.grey,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
