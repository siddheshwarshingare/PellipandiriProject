import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/afterlogin/verifyemailmobile/verifyemailscreen.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class UploadPhotosPopup extends StatelessWidget {
  const UploadPhotosPopup({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 150.0),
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
                    AppLocalizations.of(context).uploadphoto,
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
                child: Text(AppLocalizations.of(context).uploadphotopopupnote),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              Center(
                child: PPCTextButton(
                  titleText: AppLocalizations.of(context).uploadphoto,
                  onClick: () {
                    debugPrint('Lets upload photos');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const EditProfileScreen(
                          firstIndex: 2,
                        ),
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

class UploadIDProofPopup extends StatelessWidget {
  const UploadIDProofPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 150.0),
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
                    AppLocalizations.of(context).uploadidproofs,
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
                child:
                    Text(AppLocalizations.of(context).uploadidproofpopupnote),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText:
                      AppLocalizations.of(context).uploadanderifydocuments,
                  onClick: () {
                    debugPrint('Lets verify documents');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const EditProfileScreen(
                          firstIndex: 3,
                        ),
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

class VerifyEmailPopup extends StatelessWidget {
  const VerifyEmailPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 150.0),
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
                    AppLocalizations.of(context).verifyyouremail,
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
                child: Text(AppLocalizations.of(context).verifyemailpopupnote),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText:
                      '${AppLocalizations.of(context).verify} ${AppLocalizations.of(context).emailid}',
                  onClick: () {
                    debugPrint('Lets verify emailid');
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const VerifyEmailScreen(),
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

class UpgradeToPaidMembershipPopup extends StatelessWidget {
  const UpgradeToPaidMembershipPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 130.0),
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
                    AppLocalizations.of(context).upgradetopaidmembership,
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
                    '${AppLocalizations.of(context).youarecurrentlyonfreeplan}.${AppLocalizations.of(context).upgradetopackagesforbetterbenefits}.  ${AppLocalizations.of(context).chooseyourpackagefromthebelow}'),
              ),
              const SizedBox(
                height: kDefaultPadding / 2,
              ),
              Center(
                child: PPCTextButton(
                  titleText: AppLocalizations.of(context).upgradebuynow,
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
