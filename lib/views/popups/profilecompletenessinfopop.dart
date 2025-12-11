import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
//AppLocalizations.of(context).yes,

class HomepagePopupsWidget extends StatefulWidget {
  final List<Widget> popUpsList;
  const HomepagePopupsWidget({
    super.key,
    required this.popUpsList,
  });

  @override
  State<HomepagePopupsWidget> createState() => _HomepagePopupsWidgetState();
}

class _HomepagePopupsWidgetState extends State<HomepagePopupsWidget> {
  int spopUpIndex = 0;

  void updatePopupIndex(bool upIndex) {
    debugPrint('updatePopupIndex');
    setState(() {
      spopUpIndex = upIndex ? (spopUpIndex + 1) : (spopUpIndex - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // const SizedBox(height: 100),
        widget.popUpsList.elementAt(spopUpIndex),
        (widget.popUpsList.length > 1)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  (spopUpIndex > 0)
                      ? Row(
                          children: [
                            (PPCTextButton(
                              titleText: "",
                              onClick: () {
                                // updatePopupIndex(false);
                              },
                              titleColor: Colors.transparent,
                              borderColor: Colors.transparent,
                              bgColor: Colors.transparent,
                            )),
                            (PPCTextButton(
                              titleText: AppLocalizations.of(context).previous,
                              onClick: () {
                                updatePopupIndex(false);
                              },
                              titleColor: appThemeMerunColor,
                              borderColor: appThemeYellowBgColor,
                              bgColor: appThemeYellowBgColor,
                            )),
                          ],
                        )
                      : SizedBox.fromSize(),
                  (spopUpIndex < (widget.popUpsList.length - 1))
                      ? Row(
                          children: [
                            (PPCTextButton(
                              titleText: AppLocalizations.of(context).next,
                              onClick: () {
                                updatePopupIndex(true);
                              },
                              titleColor: appThemeMerunColor,
                              borderColor: appThemeYellowBgColor,
                              bgColor: appThemeYellowBgColor,
                            )),
                            (PPCTextButton(
                              titleText: "",
                              onClick: () {
                                // updatePopupIndex(false);
                              },
                              titleColor: Colors.transparent,
                              borderColor: Colors.transparent,
                              bgColor: Colors.transparent,
                            )),
                          ],
                        )
                      : SizedBox.fromSize(),
                ],
              )
            : SizedBox.fromSize()
      ],
    );
  }
}

class ProfileCompletenessInfoPopup extends StatefulWidget {
  final AfterLoginHomeData afterLoginHomeData;
  final UserModel userModel;
  const ProfileCompletenessInfoPopup({
    super.key,
    required this.afterLoginHomeData,
    required this.userModel,
  });

  @override
  State<ProfileCompletenessInfoPopup> createState() =>
      _ProfileCompletenessInfoPopupState();
}

Widget completenessPercentage(
  String title,
  String value,
  BuildContext context,
) {
  return Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
          maxLines: 2,
        ),
      ),
      const Spacer(),
      Text(
        '$value%',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.normal,
              color: Colors.black,
            ),
      )
    ],
  );
}

class _ProfileCompletenessInfoPopupState
    extends State<ProfileCompletenessInfoPopup> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      // contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 48.0,
              color: HexColor('FEA506'),
              child: Center(
                child: Text(
                  // 'Complete Your Profile',
                  AppLocalizations.of(context).completeyourprofile,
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
                AppLocalizations.of(context).completeprofilenote,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
              ),
            ),
            const SizedBox(
              height: kDefaultPadding / 2,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: Text(
                //profilecompleteness
                '${AppLocalizations.of(context).profilecompleteness} -${widget.afterLoginHomeData.profileComplete?.totalprogress}%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: LinearPercentIndicator(
                lineHeight: 4.0,
                animation: true,
                percent:
                    (widget.afterLoginHomeData.profileComplete?.totalprogress ??
                            0) /
                        100,
                backgroundColor: Colors.yellow.shade200,
                progressColor: appThemeMerunColor,
              ),
            ),
            const SizedBox(
              height: kDefaultPadding,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  completenessPercentage(
                    '1. ${AppLocalizations.of(context).basicinformation}',
                    '${widget.afterLoginHomeData.profileComplete?.basicpercent}',
                    context,
                  ),
                  completenessPercentage(
                    '2. ${AppLocalizations.of(context).educationalandemploymentinfo}',
                    '${widget.afterLoginHomeData.profileComplete?.edupercent}',
                    context,
                  ),
                  completenessPercentage(
                    '3. ${AppLocalizations.of(context).familyinfo}',
                    '${widget.afterLoginHomeData.profileComplete?.familypercent}',
                    context,
                  ),
                  completenessPercentage(
                    '4. ${AppLocalizations.of(context).socioreligiouslocationinfo}',
                    '${widget.afterLoginHomeData.profileComplete?.sociopercent}',
                    context,
                  ),
                  completenessPercentage(
                    '5. ${AppLocalizations.of(context).lifestyleinterestscontactinfo}',
                    '${widget.afterLoginHomeData.profileComplete?.lifepercent}',
                    context,
                  ),
                  completenessPercentage(
                    '6. ${AppLocalizations.of(context).partnerpreferences}',
                    '${widget.afterLoginHomeData.profileComplete?.partnerpercent}',
                    context,
                  ),
                  completenessPercentage(
                    '7. ${AppLocalizations.of(context).photosanddocumentsuploading}',
                    '${widget.afterLoginHomeData.profileComplete?.uploadpercent}',
                    context,
                  ),
                  const SizedBox(
                    height: kDefaultPadding,
                  ),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          AppLocalizations.of(context).close,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey,
                                  ),
                        ),
                                         ),
                                          PPCTextButton(
                    titleText: AppLocalizations.of(context).update,
                    onClick: () {
                      debugPrint('Lets goto profile page for update');
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              const EditProfileScreen(
                            firstIndex: 0,
                          ),
                        ),
                      );
                    },
                    titleColor: Colors.white,
                    borderColor: appThemeMerunColor,
                    bgColor: appThemeMerunColor,
                  ),
                 
                     ],
                   ),
                 
                  // const SizedBox(
                  //   height: kDefaultPadding,
                  // ),
                 
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
