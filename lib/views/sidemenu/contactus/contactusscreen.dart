import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/sidemenu/contactus/contactusitem.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: titleWithDecorationBottom(
                  context,
                  AppLocalizations.of(context).contactus,
                ),
              ),
              /* 
              We look forward to provide service for you to find your suitable and preferred partner. We will always do our best to understand and evaluate your preferences, which will help us in effective matchmaking delivery seamless service. \n For any Queries / Clarification Please Contact us in the Below Mentioned Details
                          */
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                child: Text(
                  AppLocalizations.of(context)
                      .welookforwardtoprovideserviceforyoutofindyoursuitableandpreferredpartnerwewillalwaysdoourbesttounderstandandevaluateyourpreferenceswhichwillhelpusineffectivematchmakingdeliveryseamlessservice,
                  // ''' We look forward to provide service for you to find your suitable and preferred partner. We will always do our best to understand and evaluate your preferences, which will help us in effective matchmaking delivery seamless service. \n \n For any Queries / Clarification Please Contact us in the Below Mentioned Details ''',
                  maxLines: null,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              ContactUsItemCard(
                titleString: AppLocalizations.of(context).contactus,
                infoString: AppLocalizations.of(context).contactsusnumbernote,
                iconPath: 'assets/headset.png',
                bgColorCode: 0xffFFC71D,
              ),
              ContactUsItemCard(
                titleString: AppLocalizations.of(context).emailid,
                infoString: AppLocalizations.of(context).contactsusnote,
                iconPath: 'assets/envelope.png',
                bgColorCode: 0xffFF1D6A,
              ),
              ContactUsItemCard(
                titleString: AppLocalizations.of(context).registeredaddress,
                infoString: AppLocalizations.of(context)
                    .eenadupellipandiricorporateofficeaddress,
                iconPath: 'assets/officebuildingmarkerwhite.png',
                bgColorCode: 0xff7F68EE,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
