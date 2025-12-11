import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

// AppLocalizations.of(context).aboutus
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    AppLocalizations.of(context).aboutus,
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
                /* 
                We look forward to provide service for you to find your suitable and preferred partner. We will always do our best to understand and evaluate your preferences, which will help us in effective matchmaking delivery seamless service. \n For any Queries / Clarification Please Contact us in the Below Mentioned Details
                            */
                underLineText(
                    context, AppLocalizations.of(context).eenadupellipandiri),
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: AppLocalizations.of(context)
                            .eenadupellipandiriisaninitiativeofeenadutoprovideadedicatedmatrimonyservice,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                //Needs to add paragraph
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: AppLocalizations.of(context)
                            .eenadupellipandiricomeswithexcellentuser,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                    ],
                  ),
                ),
                /*
                Eenadu Pellipandiri comes with excellent user-friendly features and navigation which assures members a hassle-free tour through the Portal and Mobile Applications for profile-searching. Prospective brides and grooms have the opportunity to leverage our platform to gain both national and international visibility for their profiles, offering them a faster and sustained search experience along with a multitude of benefits. Beside Eenadu Pellipandiri ensures stringent security and honour of privacy for all profiles. Aimed at providing the ideal platform for the right match, the portal offers attractive paid packages for members to upgrade and avail access to profiles of their choice.The first step in choosing your perfect life partner.
                 */
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                Text(
                  // 'Join the family and Begin your journey at Eenadu Pellipandiri',
                  AppLocalizations.of(context)
                      .jointhefamilyandbeginyourjourneyateenadupellipandiri,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                ),
                Center(
                  child: PPCTextButton(
                    titleText: 'Register for Free',
                    onClick: () {
                      debugPrint('Register free tapped');
                      Navigator.of(context).pushNamed(
                        AppRoutes().freeRegistration,
                      );
                    },
                    titleColor: appThemeYellowBgColor,
                    borderColor: appThemeYellowBgColor,
                    bgColor: appThemeMerunColor,
                  ),
                ),
                underLineText(
                    context, AppLocalizations.of(context).eenadu_ramojigroup),
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            // ''' Eenadu is the largest circulated Telugu daily and one of the largest read newspapers in India. It always has been a pioneer in print journalism and identified with setting trends through innovations and technology. Eenadu’s consistent date with technology is aimed at generating efficient and timely delivery of products and services to its customers.\nThe daily currently has 23 editions from different parts of Andhra Pradesh, Telangana, New Delhi, Mumbai, Chennai, Bangalore and catering to all sections of the society. The wide reach has madeeenadu synonymous with Telugu language, culture and voice of people.  ''',
                            AppLocalizations.of(context)
                                .eenaduisthelargestcirculatedtelugudailyandoneofthelargestreadnewspapersinindia,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: kDefaultPadding,
                ),
                underLineText(
                    context, AppLocalizations.of(context).aboutramojigroup),
                const SizedBox(
                  height: kDefaultPadding / 2,
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            '''   ${AppLocalizations.of(context).ramojigroupisamultidimensionalbusinessconglomeratewithforayscoveringanarrayofbusinesssegmentswithahistoryofmorethanthreedecadesthegroupmadeaspecialmarkforitselfthroughinnovativeproductsandservicessettingindustrybenchmarksincustomersatisfaction}
1) ${AppLocalizations.of(context).printmedia_eenadu}
2) ${AppLocalizations.of(context).broadcastmedia_etvnetwork}
3) ${AppLocalizations.of(context).digitalmedia_etvbharat_eenadunet}
4) ${AppLocalizations.of(context).entertainmentinfrastructure_ramojifilmcity}
5) ${AppLocalizations.of(context).fmcgpriyafoods}
6) ${AppLocalizations.of(context).filmproduction_ushakironmovies}
7) ${AppLocalizations.of(context).filmdistribution_mayuridistributors}
8) ${AppLocalizations.of(context).hospitality_dolphingroupofhotels}
9) ${AppLocalizations.of(context).chitfund_margadarsichitfund}
10) ${AppLocalizations.of(context).retail_kalanjali}  ''',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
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
