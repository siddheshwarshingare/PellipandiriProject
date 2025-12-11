import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BenefitsofBuyingRegularMembershipPackageWidegt extends StatefulWidget {
  const BenefitsofBuyingRegularMembershipPackageWidegt({super.key});

  @override
  State<BenefitsofBuyingRegularMembershipPackageWidegt> createState() =>
      _BenefitsofBuyingRegularMembershipPackageWidegtState();
}

class _BenefitsofBuyingRegularMembershipPackageWidegtState
    extends State<BenefitsofBuyingRegularMembershipPackageWidegt> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        children: [
          Center(
            child: underLineText(
              context,
              AppLocalizations.of(context).benefitsofbuyingregularmembership,
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Text(
            AppLocalizations.of(context)
                .allregularpackageservicesareselfassisted,
            // 'All Regular package services are self-assisted. Search, Shortlist and Express interest and get contacted',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
          ),
          CustomScrollView(
            shrinkWrap: true,
            primary: false,
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.all(0.0),
                sliver: SliverGrid.count(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount:
                      MediaQuery.sizeOf(context).width <= 480 ? 2 : 4,
                  children: <Widget>[
                    customSvgandLabelWidgetH(
                      // 'Get genuine Profile suggestions',
                      AppLocalizations.of(context).getgenuineprofilesuggestions,
                      iconName: 'assets/personplus.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'Express Your Interest',
                      AppLocalizations.of(context).expressyourinterest,
                      iconName: 'assets/favorite.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      AppLocalizations.of(context).sendpersonalizedmessages,
                      // 'Send personalized messages',
                      iconName: 'assets/message.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'View contact details',
                      AppLocalizations.of(context).viewcontactdetails,
                      iconName: 'assets/call.svg',
                      //icon:(Icons.favorite),
                      context: context,
                    ),
                    // customIconandLabelWidgetH(
                    //   // 'Get genuine Profile suggestions',
                    //   AppLocalizations.of(context).getgenuineprofilesuggestions,
                    //   iconName: 'assets/userplus.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'Express Your Interest',
                    //   AppLocalizations.of(context).expressyourinterest,
                    //   iconName: 'assets/heart.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'Send personalized messages',
                    //   AppLocalizations.of(context).sendpersonalizedmessages,
                    //   iconName: 'assets/message.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   AppLocalizations.of(context)
                    //       .viewcontactdetails, // 'View contact details',
                    //   iconName: 'assets/phone.png',
                    //   context: context,
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//Benefits of Buying Personalized Membership
class BenefitsofBuyingPersonalizedMembershipPackageWidegt
    extends StatefulWidget {
  const BenefitsofBuyingPersonalizedMembershipPackageWidegt({super.key});

  @override
  State<BenefitsofBuyingPersonalizedMembershipPackageWidegt> createState() =>
      _BenefitsofBuyingPersonalizedMembershipPackageWidegtState();
}

class _BenefitsofBuyingPersonalizedMembershipPackageWidegtState
    extends State<BenefitsofBuyingPersonalizedMembershipPackageWidegt> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        children: [
          Center(
            child: underLineText(
              context,
              // 'Benefits of Buying Personalized Membership',
              AppLocalizations.of(context)
                  .benefitsofbuyingpersonalisedmembership,
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Text(
            // 'All regular membership features + Personalized services',
            AppLocalizations.of(context)
                .allregularmembershipfeaturespersonalizedservices,

            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
          ),
          CustomScrollView(
            shrinkWrap: true,
            primary: false,
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.all(0.0),
                sliver: SliverGrid.count(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount:
                      MediaQuery.sizeOf(context).width <= 480 ? 2 : 4,
                  children: <Widget>[
                    // SvgPicture.asset(
                    //   'assets/person.svg',
                    //   semanticsLabel: 'My SVG Image',
                    //   height: 100,
                    //   width: 70,
                    // ),
                    customSvgandLabelWidgetH(
                      // 'Dedicated Relationship Manager',
                      AppLocalizations.of(context).dedicatedrelationshipmanager,
                      iconName: 'assets/person1.svg',

                      context: context,
                    ),

                    customSvgandLabelWidgetH(
                      AppLocalizations.of(context).handpickedmatches,
                      // 'Handpicked Matches',
                      iconName: 'assets/checkbox.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      AppLocalizations.of(context).profilewritingservice,
                      // 'Profile Writing Service',
                      iconName: 'assets/edit.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'Profile Highlighter',
                      AppLocalizations.of(context).profilehighlighter,
                      iconName: 'assets/personcheck.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'Get genuine Profile suggestions',
                      AppLocalizations.of(context).getgenuineprofilesuggestions,
                      iconName: 'assets/personplus.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'Express Your Interest',
                      AppLocalizations.of(context).expressyourinterest,
                      iconName: 'assets/favorite.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      AppLocalizations.of(context).sendpersonalizedmessages,
                      // 'Send personalized messages',
                      iconName: 'assets/message.svg',
                      context: context,
                    ),
                    customSvgandLabelWidgetH(
                      // 'View contact details',
                      AppLocalizations.of(context).viewcontactdetails,
                      iconName: 'assets/call.svg',
                      //icon:(Icons.favorite),
                      context: context,
                    ),
                    // customIconandLabelWidgetH(
                    //   AppLocalizations.of(context).handpickedmatches,
                    //   // 'Handpicked Matches',
                    //   iconName: 'assets/addresscard.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   AppLocalizations.of(context).profilewritingservice,
                    //   // 'Profile Writing Service',
                    //   iconName: 'assets/user-check4.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'Profile Highlighter',
                    //   AppLocalizations.of(context).profilehighlighter,
                    //   iconName: 'assets/user-check5.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'Get genuine Profile suggestions',
                    //   AppLocalizations.of(context).getgenuineprofilesuggestions,
                    //   iconName: 'assets/userplus.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'Express Your Interest',
                    //   AppLocalizations.of(context).expressyourinterest,
                    //   iconName: 'assets/heart.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   AppLocalizations.of(context).sendpersonalizedmessages,
                    //   // 'Send personalized messages',
                    //   iconName: 'assets/message.png',
                    //   context: context,
                    // ),
                    // customIconandLabelWidgetH(
                    //   // 'View contact details',
                    //   AppLocalizations.of(context).viewcontactdetails,
                    //   iconName: 'assets/phone.png',
                    //   //icon:(Icons.favorite),
                    //   context: context,
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget customIconandLabelWidgetH(
  String reason, {
  String iconName = 'assets/applogo.png',
  //IconData? icon,
  required BuildContext context,
}) {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ),
    shadowColor: Colors.grey,
    elevation: 2.0,
    // color: HexColor('FDF5E6'),
    child: Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Center(
            child: Image.asset(
              iconName,
              width: 64.0,
              height: 64.0,
              fit: BoxFit.contain,
            ),
          ),
          //const Icon(Icons.favorite,color: Colors.red,size: 50,),
          Text(
            reason,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                ),
          ),
        ],
      ),
    ),
  );
}

Widget customSvgandLabelWidgetH(
  String reason, {
  String iconName = 'assets/applogo.png',
  //IconData? icon,
  required BuildContext context,
}) {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ),
    shadowColor: Colors.grey,
    elevation: 2.0,
    // color: HexColor('FDF5E6'),
    child: Padding(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Center(
            child: SvgPicture.asset(
              iconName,
              semanticsLabel: 'My SVG Image',
              width: 64.0,
              height: 64.0,
              colorFilter: ColorFilter.mode(
                appThemeMerunColor, // Using your custom MaterialColor
                BlendMode.srcIn, // Ensures the color is applied correctly
              ),
            ),
          ),
          //const Icon(Icons.favorite,color: Colors.red,size: 50,),
          Text(
            reason,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                ),
          ),
        ],
      ),
    ),
  );
}
