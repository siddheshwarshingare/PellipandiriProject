import 'package:flutter/material.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/profile/basicinfoform.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilesections.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class EditProfileScreen extends StatefulWidget {
  final int? firstIndex;
  const EditProfileScreen({
    super.key,
    this.firstIndex,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  int selectedButtonIndex = 0;
  static final List<Widget> profileSections = <Widget>[
    const EditProfileSectionForm(),
    const EditPartnerPreferenceSection(),
    const UploadEditPhotosSection(),
    const UploadEditIDProofSection(),
    const UploadEditHoroscopeSection(),
  ];

  @override
  void initState() {
    super.initState();
    debugPrint('LifeStyle Details Form');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      selectedButtonIndex = widget.firstIndex!;
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("************${PPSingletonClass.instance.userLanguageCode}");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: titleWithDecorationBottom(
          context,
          // 'My Profile',
          AppLocalizations.of(context).myprofile,
        ),
      ),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            children: [
              SizedBox(
                height: 72.0,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  children: [
                    PPCSTextButton(
                      titleText: AppLocalizations.of(context).editprofile,
                      isSelected: selectedButtonIndex == 0,
                      onClick: () {
                        debugPrint('Edit Profile tapped');
                        setState(() {
                          selectedButtonIndex = 0;
                        });
                      },
                    ),
                    PPCSTextButton(
                      titleText:
                          AppLocalizations.of(context).editpartnerpreference,
                      isSelected: selectedButtonIndex == 1,
                      onClick: () {
                        debugPrint('Edit Partner Preference tapped');
                        setState(() {
                          selectedButtonIndex = 1;
                        });
                      },
                    ),
                    PPCSTextButton(
                      isSelected: selectedButtonIndex == 2,
                      titleText: AppLocalizations.of(context).uploadeditphotos,
                      onClick: () {
                        debugPrint('Upload / EditPhotos tapped');
                        setState(() {
                          selectedButtonIndex = 2;
                        });
                      },
                    ),
                    PPCSTextButton(
                      isSelected: selectedButtonIndex == 3,
                      titleText: AppLocalizations.of(context).uploadeditidproof,
                      onClick: () {
                        debugPrint('Upload / Edit ID Proof tapped');
                        setState(() {
                          selectedButtonIndex = 3;
                        });
                      },
                    ),
                    PPCSTextButton(
                      isSelected: selectedButtonIndex == 4,
                      titleText:
                          AppLocalizations.of(context).uploadedithoroscope,
                      onClick: () {
                        debugPrint('Upload / Edit Horoscope tapped');
                        setState(() {
                          selectedButtonIndex = 4;
                        });
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: profileSections.elementAt(selectedButtonIndex),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
