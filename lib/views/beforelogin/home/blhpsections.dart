// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/models/homeblresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/horizontalimagelistview.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/viewcomponents/underlinetestwidget.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';
import 'package:pellipandiri/views/freeregistration/freeregistrationscreen.dart';
import 'package:pellipandiri/views/sidemenu/package/packagesnewscreen.dart';

import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:youtube_player_flutter/youtube_player_flutter.dart';

//AppLocalizations.of(context).yes,
class BLoginHomePageSection1 extends StatefulWidget {
  final List<String> carouselImagesList;
  final bool isLoading;
  const BLoginHomePageSection1({
    super.key,
    required this.carouselImagesList,
    this.isLoading = false,
  });

  @override
  State<BLoginHomePageSection1> createState() => _BLoginHomePageSection1State();
}

class _BLoginHomePageSection1State extends State<BLoginHomePageSection1> {
  Widget _buildCarouselShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: MediaQuery.of(context).size.width <= 480 ? 256 : 350,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        widget.isLoading
            ? _buildCarouselShimmer()
            : HorizontalImagesListView(
                imagesList: widget.carouselImagesList,
              ),
        Positioned(
          bottom: -10.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PPTextButton(
                  titleText: AppLocalizations.of(context).freeregistration,
                  onClick: () {
                    debugPrint('Free Registration tapped');
                    Navigator.of(context).pushNamed(
                      AppRoutes().freeRegistration,
                    );
                  }),
              PPTextButton(
                titleText: AppLocalizations.of(context).quicksearch,
                onClick: () {
                  debugPrint('Quick Search tapped');
                  Navigator.of(context).pushNamed(
                    AppRoutes().quickSearch,
                  );
                },
              ),
            ],
          ),
        )
      ],
    );
  }
}

class BLoginHomePageFeaturedProfiles extends StatefulWidget {
  final List<FeaturedProfile> featuredProfiles;
  final bool isLoading;
  const BLoginHomePageFeaturedProfiles({
    super.key,
    required this.featuredProfiles,
    this.isLoading = false,
  });

  @override
  State<BLoginHomePageFeaturedProfiles> createState() =>
      _BLoginHomePageFeaturedProfilesState();
}

class _BLoginHomePageFeaturedProfilesState
    extends State<BLoginHomePageFeaturedProfiles> {
  UserModel loggedInUser = UserModel();

  Widget _buildFeaturedProfileShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            width: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          );
        },
      ),
    );
  }

  Widget buildProfileItem(FeaturedProfile profile) {
    return GestureDetector(
      onTap: () async {
        debugPrint('On clikc');
        String registeredId =
            await SecureStorageService().getValueForKey(registrationIdKey);
        debugPrint('*** \n registeredId ===> $registeredId \n');
        if (registeredId.isNotEmpty) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) => MembersInfoScreen(
                regId: profile.regid,
                profileId: profile.profileId,
              ),
            ),
          );
        } else {
          // ❌ User not logged in → show alert first
          showDialog(
            context: context,
            builder: (BuildContext ctx) {
              return Dialog(
                insetPadding: const EdgeInsets.symmetric(horizontal: 32),
                backgroundColor: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: appThemeMerunColor.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Gradient Header with Icon
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          gradient: LinearGradient(
                            colors: [
                              appThemeMerunColor.withOpacity(0.8),
                              appThemeMerunColor,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.3),
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Icon(Icons.login,
                                  color: Colors.white, size: 32),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "Login Required",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.1,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 20),
                        child: Text(
                          "To view ${profile.profileId}'s profile, please login first.",
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.grey[900],
                                    height: 1.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      // Buttons
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24.0, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Cancel
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: appThemeMerunColor,
                                  side: BorderSide(
                                      color: appThemeMerunColor, width: 2),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () {
                                  Navigator.of(ctx).pop();
                                },
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            // Login
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: appThemeMerunColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  elevation: 6,
                                  shadowColor:
                                      appThemeMerunColor.withOpacity(0.7),
                                ),
                                onPressed: () {
                                  Navigator.of(ctx).pop();
                                  Navigator.of(context).pushNamed(
                                    AppRoutes().login,
                                    arguments: {
                                      "redirectRegId": profile.regid,
                                      "redirectProfileId": profile.profileId,
                                    },
                                  );
                                },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.8,
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Padding(
          //   // Image shape is rounded
          //   padding: const EdgeInsets.all(8.0), // Adjust the padding as needed
          //   child: ClipRRect(
          //     borderRadius: BorderRadius.circular(60),
          //     child:
          //     //int.parse(loggedInUser.memberStatus ?? '0') > 0?
          //     Image.network(
          //       profile.thumbnailpath ?? '',
          //       width: 120,
          //       height: 120,
          //       fit: BoxFit.fill,
          //       errorBuilder: (context, error, stackTrace) {
          //         debugPrint('Error in loading image $error');
          //         return Center(
          //           child: ClipRRect(
          //             borderRadius: BorderRadius.circular(60),
          //             child: Container(
          //               width: 120,
          //               height: 120,
          //               color: Colors.grey[
          //                   300], // Background color for the icon container
          //               child: const Icon(
          //                 Icons.person,
          //                 size: 60,
          //                 color: Colors.blue, // Color of the error icon
          //               ),
          //             ),
          //           ),
          //         );
          //       },
          //       headers: {"referer": ApiConstants.referVal},
          //     )
          //     //:const SizedBox()
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: Image.network(
                profile.path ?? '',
                width: 120,
                height: 120,
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) {
                  debugPrint('Error in loading image: $error');

                  Widget defaultImage;
                  if (profile.gender == 'M') {
                    defaultImage = Image.asset(
                      'assets/male.png', // Ensure the path is correct and image exists
                      width: 120,
                      height: 120,
                      fit: BoxFit.fill,
                    );
                  } else if (profile.gender == 'F') {
                    defaultImage = Image.asset(
                      'assets/female.png', // Ensure the path is correct and image exists
                      width: 120,
                      height: 120,
                      fit: BoxFit.fill,
                    );
                  } else {
                    defaultImage = Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.grey[300],
                    );
                  }

                  return Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Container(
                        width: 120,
                        height: 120,
                        color: Colors.grey[
                            300], // Background color for the icon container
                        child: defaultImage,
                      ),
                    ),
                  );
                },
                headers: {"referer": ApiConstants.referVal},
              ),
            ),
          ),

          //int.parse(loggedInUser.memberStatus ?? '0') > 0?
          Text(
            profile.profileId,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: appThemeMerunColor,
                fontSize: 11),
          )
          //:const SizedBox()
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              AppLocalizations.of(context).featuredprofiles,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: appThemeMerunColor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          const SizedBox(
            height: 4.0,
          ),
          SizedBox(
            height: 152.0,
            child: widget.isLoading
                ? _buildFeaturedProfileShimmer()
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.featuredProfiles.length,
                    itemBuilder: (context, index) =>
                        buildProfileItem(widget.featuredProfiles[index]),
                  ),
          ),
        ],
      ),
    );
  }
}

class BLoginHomeWhyEenaduPellipandiri extends StatefulWidget {
  const BLoginHomeWhyEenaduPellipandiri({super.key});

  @override
  State<BLoginHomeWhyEenaduPellipandiri> createState() =>
      _BLoginHomeWhyEenaduPellipandiriState();
}

class _BLoginHomeWhyEenaduPellipandiriState
    extends State<BLoginHomeWhyEenaduPellipandiri> {
  Widget whyEenaduCard(
    String reason, {
    String iconName = 'assets/applogo.png',
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      shadowColor: Colors.grey,
      elevation: 8.0,
      color: HexColor('FDF5E6'),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            (!iconName.contains('eenaduLogo'))
                ? Container(
                    width: 72.0,
                    height: 72.0,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(36),
                      ),
                      border: Border.all(
                        color: appThemeYellowBgColor,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                      // image: DecorationImage(
                      //   image: AssetImage("assets/ellipse.png"),
                      //    fit: BoxFit.contain,
                      // ),
                    ),
                    child: Center(
                      child: Image.asset(
                        iconName,
                        width: 40.0,
                        height: 40.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                : Center(
                    child: Image.asset(
                      iconName,
                      width: 72.0,
                      height: 72.0,
                      fit: BoxFit.contain,
                    ),
                  ),
            Text(
              reason,
              textAlign: TextAlign.center,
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
      color: HexColor('FDF5E6'),

      elevation: 2.0,
      // color: HexColor('FDF5E6'),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.all(
                  Radius.circular(100),
                ),
                border: Border.all(
                  color: appThemeYellowBgColor,
                  width: 2,
                  style: BorderStyle.solid,
                ),
                // image: DecorationImage(
                //   image: AssetImage("assets/ellipse.png"),
                //    fit: BoxFit.contain,
                // ),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconName,
                  semanticsLabel: 'My SVG Image',
                  width: 40.0,
                  height: 40.0,
                  colorFilter: ColorFilter.mode(
                    appThemeMerunColor, // Using your custom MaterialColor
                    BlendMode.srcIn, // Ensures the color is applied correctly
                  ),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 12.0,
          ),
          Center(
            // child: Image.asset(
            //   'assets/whyeenadupellipandiri.png',
            //   height: 40,
            // ),
            child: titleWithDecorationBottom(
              context,
              AppLocalizations.of(context).whyeenadupellipandiri,
            ),
          ),
          CustomScrollView(
            shrinkWrap: true,
            primary: false,
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.all(4),
                sliver: SliverGrid.count(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount:
                      MediaQuery.sizeOf(context).width <= 480 ? 2 : 3,
                  children: <Widget>[
                    whyEenaduCard(
                      // '50+ years of Eenadu Brand Legacy and Trust',
                      AppLocalizations.of(context)
                          .fiftyyearsofeenadubrandlegacyandtrust,

                      iconName: 'assets/eenaduLogo.png',
                    ),
                    whyEenaduCard(
                      AppLocalizations.of(context)
                          .exclusiveparichayavedikaevents,
                      iconName: 'assets/houseuser.png',
                    ),
                    whyEenaduCard(
                      AppLocalizations.of(context)
                          .highverifiedprofileswithhighestsuccessrateofmatchmaking,
                      // 'High Verified Profiles with Highest Success Rate of matchmaking',
                      iconName: 'assets/usercheck.png',
                    ),
                    // whyEenaduCard(
                    //   // 'Affordable Packages with Dedicated Personalized Services',
                    //   AppLocalizations.of(context)
                    //       .affordablepackageswithdedicatedpersonalizedservices,
                    //   iconName: 'assets/moneycheckalt.png',
                    // ),
                    customSvgandLabelWidgetH(
                      AppLocalizations.of(context)
                          .affordablepackageswithdedicatedpersonalizedservices,
                      // 'Send personalized messages',
                      iconName: 'assets/instagram.svg',
                      context: context,
                    ),
                    whyEenaduCard(
                      // 'Secure & Confidential',
                      AppLocalizations.of(context).secureconfidential,
                      iconName: 'assets/verifieduser.png',
                    ),
                    whyEenaduCard(
                      // 'Offline Centers Support',
                      AppLocalizations.of(context).offlinecenterssupport,
                      iconName: 'assets/officebuildingmarker.png',
                    ),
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

class BLoginHomePagePackages extends StatefulWidget {
  const BLoginHomePagePackages({super.key});

  @override
  State<BLoginHomePagePackages> createState() => _BLoginHomePagePackagesState();
}

class _BLoginHomePagePackagesState extends State<BLoginHomePagePackages> {
  Widget packageCard({
    String packageName = '',
    packageIndex = 0,
    String iconName = 'assets/applogo.png',
    String bghexcolor = 'ffffff',
  }) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => PackagesScreen(
              packageIndexProvided: packageIndex,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: HexColor(bghexcolor),
                borderRadius: const BorderRadius.all(
                  Radius.circular(12),
                ),
              ),
              child: Center(
                child: Image.asset(
                  iconName,
                  width: 80.0,
                  height: 80.0,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Text(
              packageName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: appThemeMerunColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Center(
            child: underLineText(
              context,
              AppLocalizations.of(context).eenadupellipandiripackages,
            ),
          ),
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Row(
            children: [
              Expanded(
                child: packageCard(
                  packageName: AppLocalizations.of(context).regular,
                  iconName: 'assets/rings.png',
                  bghexcolor: 'FFA507',
                  packageIndex: 0,
                ),
              ),
              Expanded(
                child: packageCard(
                  packageName: AppLocalizations.of(context).personalised,
                  iconName: 'assets/palaki.png',
                  bghexcolor: 'CC3333',
                  packageIndex: 1,
                ),
              ),
              Expanded(
                child: packageCard(
                  packageName: AppLocalizations.of(context).parichayavedika,
                  iconName: 'assets/dool.png',
                  bghexcolor: 'A8CD1B',
                  packageIndex: 2,
                ),
              ),
            ],
          )
          // SizedBox(
          //   height: 156,
          //   child: ListView(scrollDirection: Axis.horizontal, children: [
          //     packageCard(
          //       packageName: AppLocalizations.of(context).regular,
          //       iconName: 'assets/rings.png',
          //       bghexcolor: 'FFA507',
          //       packageIndex: 0,
          //     ),
          //     packageCard(
          //       packageName: AppLocalizations.of(context).personalised,
          //       iconName: 'assets/palaki.png',
          //       bghexcolor: 'CC3333',
          //       packageIndex: 1,
          //     ),
          //     packageCard(
          //       packageName: AppLocalizations.of(context).parichayavedika,
          //       iconName: 'assets/dool.png',
          //       bghexcolor: 'A8CD1B',
          //       packageIndex: 2,
          //     ),
          //   ]),
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: <Widget>[
          //     packageCard(
          //       packageName: AppLocalizations.of(context).regular,
          //       iconName: 'assets/rings.png',
          //       bghexcolor: 'FFA507',
          //       packageIndex: 0,
          //     ),
          //     packageCard(
          //       packageName: AppLocalizations.of(context).personalised,
          //       iconName: 'assets/palaki.png',
          //       bghexcolor: 'CC3333',
          //       packageIndex: 1,
          //     ),
          //     packageCard(
          //       packageName: AppLocalizations.of(context).parichayavedika,
          //       iconName: 'assets/dool.png',
          //       bghexcolor: 'A8CD1B',
          //       packageIndex: 2,
          //     ),
          //   ],
          // )
        ],
      ),
    );
  }
}

class BLoginHomePageSucessStories extends StatefulWidget {
  final List<SuccessStoryProfile> successStoryProfiles;
  const BLoginHomePageSucessStories({
    super.key,
    required this.successStoryProfiles,
  });

  @override
  State<BLoginHomePageSucessStories> createState() =>
      _BLoginHomePageSucessStoriesState();
}

class _BLoginHomePageSucessStoriesState
    extends State<BLoginHomePageSucessStories> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: underLineText(
                context, AppLocalizations.of(context).successstories),
          ),
          SizedBox(
            height: 220.0,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.successStoryProfiles.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 2.0,
                    ),
                    child: successStoryCard(
                      widget.successStoryProfiles[index].attachPhotoThumbnail ??
                          '',
                      // 'https://media.istockphoto.com/id/1321754984/photo/attractive-happy-north-indian-couple-in-traditional-dress.webp?b=1&s=170667a&w=0&k=20&c=M-0Y8a3LK6Y_SuiuPgH34Ix6wItESkJ4Ro1bVKFiIWQ=',
                      widget.successStoryProfiles[index].groomName ?? '',
                      widget.successStoryProfiles[index].groomProfileid ?? '',
                      widget.successStoryProfiles[index].brideName ?? '',
                      widget.successStoryProfiles[index].brideProfileid ?? '',
                      context,
                    ),
                  );
                }),
          ),
          Center(
            child: PPTextButton(
                titleText: AppLocalizations.of(context).viewmorestories,
                onClick: () {
                  debugPrint('Tapped view more stories');
                  Navigator.of(context).pushNamed(
                    AppRoutes().successStoriesList,
                  );
                }),
          ),
        ],
      ),
    );
  }
}

class BLoginHomePageBeginJourneyWithUs extends StatefulWidget {
  const BLoginHomePageBeginJourneyWithUs({super.key});

  @override
  State<BLoginHomePageBeginJourneyWithUs> createState() =>
      _BLoginHomePageBeginJourneyWithUsState();
}

class _BLoginHomePageBeginJourneyWithUsState
    extends State<BLoginHomePageBeginJourneyWithUs> {
  Widget journyWithUsFeatures(
    String reason,
    String assetName,
  ) {
    return Container(
      height: 66,
      width: 350,
      margin: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 16.0,
      ),
      padding: const EdgeInsets.all(12.0),
      decoration: const BoxDecoration(
        // color: appThemeYellowBgColor,
        image: DecorationImage(
          image: AssetImage(
            "assets/vectorleftarrow.png",
          ),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(6),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              reason,
              // textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: appThemeMerunColor,
                  ),
            ),
          ),
          Image.asset(
            assetName,
            width: 40.0,
            height: 40.0,
          ),
          const SizedBox(
            width: 40.0,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 656.0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: underLineText(
                context, AppLocalizations.of(context).beginyourjourneywithus),
          ),
          SizedBox(
            height: MediaQuery.sizeOf(context).width <= 480 ? 24.0 : 14.0,
          ),
          // Expanded(
          //   child: ListView.builder(
          //       scrollDirection: Axis.vertical,
          //       itemCount: 5,
          //       shrinkWrap: true,
          //       itemBuilder: (context, index) {
          //         return Padding(
          //           padding: const EdgeInsets.symmetric(
          //             horizontal: 6.0,
          //             vertical: 2.0,
          //           ),
          //           child: journyWithUsFeatures(
          //             'Surya Durga',
          //           ),
          //         );
          //       }),
          // ),
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/rectanglebg.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                journyWithUsFeatures(
                  // 'Register Your Profile for free.',
                  AppLocalizations.of(context).registeryourprofileforfree,
                  'assets/addresscard.png',
                ),
                journyWithUsFeatures(
                  AppLocalizations.of(context).verifyactivateyourprofile,
                  'assets/usercheck.png',
                ),
                journyWithUsFeatures(
                  AppLocalizations.of(context)
                      .upgradetopackagesforbetterbenefits,
                  'assets/inboxarrowup.png',
                ),
                journyWithUsFeatures(
                  // 'Connect with Preferred Matches.',
                  AppLocalizations.of(context).connectwithpreferredmatches,
                  'assets/peoplesharp.png',
                ),
                journyWithUsFeatures(
                  // 'Find your Life Partner.',
                  AppLocalizations.of(context).findyourlifepartner,
                  'assets/accountheart.png',
                ),
              ],
            ),
          ),
          Center(
            child: PPTextButton(
                titleText: AppLocalizations.of(context).registerforfree,
                onClick: () {
                  debugPrint('Register for free tapped');
                  // Navigator.of(context).pushNamed(
                  //   AppRoutes().freeRegistration,
                  // );
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const FreeRegistrationScreen()));
                }),
          ),
        ],
      ),
    );
  }
}

final videoUrls = [
  "https://www.youtube.com/watch?v=c4m7AnF0BhE",
  "https://www.youtube.com/watch?v=j19rk5cTor8",
  "https://www.youtube.com/watch?v=ZHIGvS2zjC8"
];

class YouTubeAdd extends StatefulWidget {
  const YouTubeAdd({super.key});

  @override
  State<YouTubeAdd> createState() => _YouTubeAddState();
}

class _YouTubeAddState extends State<YouTubeAdd> with WidgetsBindingObserver {
  late PageController _pageController;
  late List<YoutubePlayerController> _controllers;
  bool _isMuted = true;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // Add observer for app lifecycle
    _pageController = PageController(viewportFraction: 1);
    _controllers = videoUrls.map((url) {
      final videoId = YoutubePlayer.convertUrlToId(url);
      return YoutubePlayerController(
        initialVideoId: videoId!,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: true,
          disableDragSeek: true,
        ),
      );
    }).toList();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Remove observer
    _pageController.dispose();
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // App lifecycle handling (for background/foreground detection)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      // Pause the video and mute when app is in background
      _controllers[_currentIndex].pause();
      _controllers[_currentIndex].mute();
    }
    super.didChangeAppLifecycleState(state);
  }

  void _toggleSound() {
    setState(() {
      _isMuted = !_isMuted;
      if (_isMuted) {
        _controllers[_currentIndex].mute();
      } else {
        _controllers[_currentIndex].unMute();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, right: 22, left: 22, bottom: 11),
      child: Column(
        children: [
          const SizedBox(
            height: kDefaultPadding / 2,
          ),
          Center(
            child: underLineText(
              context,
              AppLocalizations.of(context).videocommercialgallery,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              height: MediaQuery.sizeOf(context).width <= 480 ? 200 : 400,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: _controllers.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                        for (int i = 0; i < _controllers.length; i++) {
                          if (i == index) {
                            _controllers[i].play();
                            _controllers[i].mute(); // Mute initially
                          } else {
                            _controllers[i].pause();
                          }
                        }
                      });
                    },
                    itemBuilder: (context, index) {
                      return VisibilityDetector(
                        key: Key("video_$index"),
                        onVisibilityChanged: (visibilityInfo) {
                          if (visibilityInfo.visibleFraction == 0) {
                            // If the video is no longer visible (scroll out), pause it
                            _controllers[index].pause();
                            _controllers[index].mute();
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 0.0),
                            child: YoutubePlayer(
                              controller: _controllers[index],
                              showVideoProgressIndicator: true,
                              progressIndicatorColor: Colors.amber,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      _isMuted ? Icons.volume_off : Icons.volume_up,
                      color: Colors.white,
                    ),
                    onPressed: _toggleSound,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _controllers.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentIndex == index ? Colors.blue : Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// final videoUrls = [
//   "https://www.youtube.com/watch?v=c4m7AnF0BhE",
//   "https://www.youtube.com/watch?v=c4m7AnF0BhE",
//   "https://www.youtube.com/watch?v=c4m7AnF0BhE"
// ];

// class YouTubeAdd extends StatefulWidget {
//   const YouTubeAdd({super.key});

//   @override
//   State<YouTubeAdd> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<YouTubeAdd> {
//   late final YoutubePlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     // Convert the video URL to a video ID
//     final videoId = YoutubePlayer.convertUrlToId(videoUrls[0]);
//     if (videoId != null) {
//       // Initialize the controller with the video ID
//       _controller = YoutubePlayerController(
//         initialVideoId: videoId,
//         flags: const YoutubePlayerFlags(
//             autoPlay: true, mute: false), // Set mute to false for sound
//       );
//     } else {
//       throw Exception("Invalid video URL");
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose of the controller
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(14.0),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(14),
//         child: Column(
//           children: [
//             // Display the YouTube player
//             YoutubePlayer(
//               controller: _controller,
//               showVideoProgressIndicator: true,
//               progressIndicatorColor: Colors.amber,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
