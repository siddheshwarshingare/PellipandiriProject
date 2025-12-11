import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).faqsfull,
import 'package:url_launcher/url_launcher.dart';

class FraudAlertTipsScreen extends StatefulWidget {
  const FraudAlertTipsScreen({super.key});

  @override
  State<FraudAlertTipsScreen> createState() => _FraudAlertTipsScreenState();
}

class _FraudAlertTipsScreenState extends State<FraudAlertTipsScreen> {
  @override
  Widget build(BuildContext context) {
    String? encodeQueryParameters(Map<String, String> params) {
      return params.entries
          .map((MapEntry<String, String> e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&');
    }

    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'reportfraud@eenadupellipandiri.net',
      query: encodeQueryParameters(<String, String>{
        'subject': 'Fraud Alert',
      }),
    );

    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: titleWithDecorationBottom(
                    context,
                    // 'Fraud Alert Tips',
                    AppLocalizations.of(context).fraudalerttips,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            // '''Eenadu Pellipandiri verifies every users mobile number, and also ensures that every user profile undergoes double check screening by our team. ''',
                            AppLocalizations.of(context).epverifys,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n${AppLocalizations.of(context).fraudalerttipeswhilewedoourbesttoidentify}.''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            //thememberiscautionedaboutsomeofthepossiblefraudulentactivities
                            '''\n\n${AppLocalizations.of(context).thememberiscautionedaboutsomeofthepossiblefraudulentactivities}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            //
                            //
                            '''\n > ${AppLocalizations.of(context).memberentersfalseinfoabouteducationetc}.
> ${AppLocalizations.of(context).asksformoney_or_bankaccountdetailsforwhateverreason}.
> ${AppLocalizations.of(context).harassesormisbehavesoverphonechatmail}.
> ${AppLocalizations.of(context).hidetheirrealidentityandhesitatetocomeonvideocallchat}.
> ${AppLocalizations.of(context).usuallycallsfromdifferentphonenumbers}.
> ${AppLocalizations.of(context).asksformeetinginprivateplaces}.
> ${AppLocalizations.of(context).tellssomefalsestoriesandasksyoutogetmarriedquickly}.
> ${AppLocalizations.of(context).afraudstermaynothaveapropersocialmediaprofileorhaveaveryfewfriendsonsocialmedia}.
''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n${AppLocalizations.of(context).inthismodernerafruadtip}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        //
                        text:
                            '''\n\n${AppLocalizations.of(context).checkouttheverifiedprofiles} :''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n      ${AppLocalizations.of(context).weprovideverifiedbadgeforverifiedprofilestip}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n ${AppLocalizations.of(context).dobackgroundchecks}:''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n    ${AppLocalizations.of(context).evenifyouarecomfortableandcompatiblewiththepersonmakesuretomeetthepersonfacetofacetip}  ''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n ${AppLocalizations.of(context).avoidsharinganypersonaldetails}:''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n  ${AppLocalizations.of(context).itsalwaysbetternottosharepersonalorintimatefamilydetailstip}    ''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n ${AppLocalizations.of(context).avoidsharinganyaccountrelatedinformationorentertainanyrequestformoney} :''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n${AppLocalizations.of(context).ifanypersonasksyouforyouraccounttip}.''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n ${AppLocalizations.of(context).keepyourfamilywellinformed} :''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n     ${AppLocalizations.of(context).itsalwaysbettertokeepyourfamilyinvolvedtip}.''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n ${AppLocalizations.of(context).alwaysmeetatapublicplace} :''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: appThemeMerunColor,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n      ${AppLocalizations.of(context).afterverifyingthedetailstip}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text:
                            '''\n\n**${AppLocalizations.of(context).ifanyonefoundbehavingsuspicioustip}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: HexColor('F50B0B'),
                                ),
                      ),
                      TextSpan(
                        text: ''' reportfraud@eenadupellipandiri.net''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal,
                                ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => launchUrl(emailLaunchUri),
                      ),
                      TextSpan(
                        text:
                            //
                            '''\n\n ** ${AppLocalizations.of(context).theministryofhomeaffairstip}''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                      TextSpan(
                        text: ''' www.cybercrime.gov.in''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal,
                                ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => launchUrl(
                                Uri(
                                    scheme: 'https',
                                    host: 'www.cybercrime.gov.in',
                                    path: '/'),
                                mode: LaunchMode.externalApplication,
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
