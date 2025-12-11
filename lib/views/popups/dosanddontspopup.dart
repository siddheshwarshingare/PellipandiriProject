import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/sidemenu/help/faqsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class DonsAndDontsImagePopUp extends StatelessWidget {
  const DonsAndDontsImagePopUp({super.key});
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16.0,
        horizontal: 6.0,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            underLineText(context,
            //  textColor: appThemeMerunColor,
                AppLocalizations.of(context).dosanddontsforuploadingphotos),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            expSectionContent(
              AppLocalizations.of(context)
                  .profileswithoutpicturesdonotgetmuchresponsesnote,
            ),
               underLineText(
              context,
              AppLocalizations.of(context).dos,
              //  textColor: appThemeMerunColor,
            ),
            underLineTextt(
                context, AppLocalizations.of(context).uploadimagesdosnotes),
            Image.asset(
              'assets/dospic.png',
              height: 114.0,
            ),
            // expSectionContent(AppLocalizations.of(context).dos),
            underLineText(
              context,
              AppLocalizations.of(context).donts,
              //  textColor: appThemeMerunColor,
            ),
            Image.asset(
              'assets/dontspic.png',
              height: 114.0,
            ),
            expSectionContent(
              AppLocalizations.of(context).uploadimagesdontsnotes,
            ),
          ],
        ),
      ),
    );
  }
}

class DonsAndDontsIDProofPopUp extends StatelessWidget {
  const DonsAndDontsIDProofPopUp({super.key});
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16.0,
        horizontal: 6.0,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(8.0),
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            underLineText(context,
                AppLocalizations.of(context).dosanddontstouploadidproof),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            expSectionContent(
              AppLocalizations.of(context).idproofdosanddontsnote,
            ),
            underLineText(context, AppLocalizations.of(context).dos),
            expSectionContent(
              AppLocalizations.of(context).idproofdosnote,
            ),
            underLineText(
              context,
              AppLocalizations.of(context).donts,
            ),
            expSectionContent(
              AppLocalizations.of(context).idproofdontsnote,
            ),
          ],
        ),
      ),
    );
  }
}
