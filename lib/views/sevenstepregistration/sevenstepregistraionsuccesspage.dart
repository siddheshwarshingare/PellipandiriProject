import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
// AppLocalizations.of(context).aboutus

class SevenStepRegistrationSuccessPage extends StatelessWidget {
  final String profileId;
  final String name;
  const SevenStepRegistrationSuccessPage({
    super.key,
    required this.profileId,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: titleWithDecorationBottom(
            context, AppLocalizations.of(context).registration),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24.0,
            vertical: 120.0,
          ),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: appThemeMerunColor, width: 2.0),
                  borderRadius: BorderRadius.circular(12.0)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: ' ${AppLocalizations.of(context).dear} $name ',
                          style: GoogleFonts.lobster(
                            fontSize: 32.0,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text:
                              '\n ${AppLocalizations.of(context).eenadupellipandiri}',
                          style: GoogleFonts.poppins(
                            fontSize: 32.0,
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text:
                              '\n ${AppLocalizations.of(context).welcomesyou}',
                          style: GoogleFonts.lobster(
                            fontSize: 32.0,
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const TextSpan(
                          text: '\n',
                        ),
                        TextSpan(
                          text:
                              '\n ${AppLocalizations.of(context).yourprofilewassuccessfullyregisteredateenadupellipandiriwithprofileid} ',
                          style: GoogleFonts.poppins(
                            fontSize: 14.0,
                            color: HexColor('09752D'),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: profileId,
                          style: GoogleFonts.poppins(
                            fontSize: 16.0,
                            color: HexColor('F61111'),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' ${AppLocalizations.of(context).wishingyougoodluckforyourpartnersearch} \n \n',
                          style: GoogleFonts.poppins(
                            fontSize: 14.0,
                            color: HexColor('09752D'),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: ' శీఘ్రమేవ కల్యాణ ప్రాప్తిరస్తు ',
                          style: GoogleFonts.poiretOne(
                            fontSize: 24.0,
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PPCTextButton(
                    titleText: AppLocalizations.of(context).beginyourjourney,
                    onClick: () {
                      debugPrint('Lets begin journey started');
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes().login, (route) => false);
                    },
                    titleColor: Colors.white,
                    borderColor: HexColor('00821A'),
                    bgColor: HexColor('00821A'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
