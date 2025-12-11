import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/models/searchprofilesresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';

// Function to normalize image URL
String getImageUrl(String imgUrl) {
  print('🔍 Original URL: $imgUrl');

  // If it's a relative path (starts with "photo_horo"), add full S3 base URL
  if (imgUrl.startsWith('photo_horo')) {
    String fullUrl =
        'https://pellipandiri-new-bucket.s3.ap-south-1.amazonaws.com/$imgUrl';
    print('✅ Normalized FULL URL: $fullUrl');
    return fullUrl;
  }

  // If it's already a full URL but has "Photo", convert to "Medium"
  if (imgUrl.contains('Photo') && imgUrl.contains('s3')) {
    String normalizedUrl = imgUrl.replaceAll('/Photo/', '/Medium/');
    print('✅ Converted Photo→Medium: $normalizedUrl');
    return normalizedUrl;
  }

  // Return as-is if already correct
  print('✅ URL unchanged: $imgUrl');
  return imgUrl;
}

// Helper function to check if addon should be highlighted
bool shouldHighlightAddon(String addon) {
  return addon == '1' || addon == '2' || addon == '3' || addon == '4';
}

// <CHANGE> Created stateful widget for animated elevation/shadow
class AnimatedProfileCard extends StatefulWidget {
  final BuildContext context;
  final String name;
  final String imgUrl;
  final String profileId;
  final String regId;
  final String job;
  final String caste;
  final String age;
  final String gender;
  final String status;
  final String locationName;
  final String addon;
  final String memberstatus;
  final String photoprivacy;

  const AnimatedProfileCard({
    super.key,
    required this.context,
    required this.name,
    required this.imgUrl,
    required this.profileId,
    required this.regId,
    required this.job,
    required this.caste,
    required this.age,
    required this.gender,
    required this.status,
    required this.locationName,
    required this.addon,
    required this.memberstatus,
    required this.photoprivacy,
  });

  @override
  State<AnimatedProfileCard> createState() => _AnimatedProfileCardState();
}

class _AnimatedProfileCardState extends State<AnimatedProfileCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    // <CHANGE> Setup animation controller for pulsing elevation effect
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true); // Repeat animation back and forth

    // <CHANGE> Define elevation animation from large (out) to small (in)
    _elevationAnimation = Tween<double>(
      begin: 15.0, // Maximum elevation (out)
      end: 2.0, // Minimum elevation (in)
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedUrl = getImageUrl(widget.imgUrl);
    final bool isHighlighted = shouldHighlightAddon(widget.addon);

    print('Original URL: ${widget.imgUrl}');
    print('Normalized Image Url: $normalizedUrl');
    print('Addon value: ${widget.addon}, Is Highlighted: $isHighlighted');

    // <CHANGE> Use AnimatedBuilder for continuous elevation animation
    return AnimatedBuilder(
      animation: _elevationAnimation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8.0),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color // Peach/golden highlight
                : const Color(0xFFFFF4E6), // Light cream background
            borderRadius: BorderRadius.circular(16),
            // <CHANGE> Fixed gold border without color animation
            border: isHighlighted
                ? Border.all(
                    color: const Color.fromARGB(
                        255, 0, 255, 13), // Solid gold border
                    width: 3.0,
                  )
                : null,
            // <CHANGE> Animated shadow that pulses in and out
            boxShadow: isHighlighted
                ? [
                    BoxShadow(
                      color: const Color.fromARGB(255, 118, 223, 126)
                          .withOpacity(0.6),
                      blurRadius: _elevationAnimation.value * 2,
                      spreadRadius: _elevationAnimation.value / 2,
                      offset: const Offset(0, 0),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 118, 223, 126)
                          .withOpacity(0.6),
                      blurRadius: _elevationAnimation.value * 1.5,
                      spreadRadius: _elevationAnimation.value / 3,
                      offset: const Offset(0, 0),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              // Left side image
              Stack(
                children: [
                  Container(
                    width: 150,
                    height: 180,
                    decoration: BoxDecoration(
                      // <CHANGE> Fixed gold border for image
                      border: Border.all(
                        color: Colors.black,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      // <CHANGE> Added pulsing shadow to image container
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.network(
                              normalizedUrl,
                              fit: BoxFit.fill,
                              errorBuilder: (_, __, ___) => Image.asset(
                                widget.gender == 'M'
                                    ? 'assets/male.png'
                                    : 'assets/female.png',
                                fit: BoxFit.fill,
                              ),
                              headers: {"referer": ApiConstants.referVal},
                            )),
                      ],
                    ),
                  ),
                  // Premium logo at top-left (outside the blur)
                  if (widget.memberstatus == '139')
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Image.asset(
                        'assets/premiumlogot.png',
                        width: 50,
                        height: 50,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 5),
              // Right side maroon info card
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4E6),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF8C1D40), // Maroon background
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            widget.profileId,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF8C1D40), // Maroon background
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              _infoRow(AppLocalizations.of(context).caste,
                                  widget.caste, 26),
                              _infoRow(AppLocalizations.of(context).age,
                                  widget.age, 38),
                              _infoRow(AppLocalizations.of(context).job,
                                  widget.job, 39),
                              _infoRow(AppLocalizations.of(context).location,
                                  widget.locationName, 8),
                              const SizedBox(height: 6),
                              widget.status == "0"
                                  ? _lockedButton(context)
                                  : _viewProfileButton(
                                      context, widget.regId, widget.profileId),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Updated function to return AnimatedProfileCard for highlighted profiles
Widget alSearchProfileCard(
    {required BuildContext context,
    required String name,
    required String imgUrl,
    required String profileId,
    required String regId,
    required String job,
    required String caste,
    required String age,
    required String gender,
    required String pstatus,
    required String locationName,
    required String addon,
    String photoprivacy = '',
    String memberstatus = ''}) {
  final bool isHighlighted = shouldHighlightAddon(addon);

  // Return animated widget for highlighted profiles
  if (isHighlighted) {
    return AnimatedProfileCard(
      context: context,
      name: name,
      imgUrl: imgUrl,
      profileId: profileId,
      regId: regId,
      job: job,
      caste: caste,
      age: age,
      gender: gender,
      status: pstatus,
      locationName: locationName,
      addon: addon,
      memberstatus: memberstatus,
      photoprivacy: photoprivacy,
    );
  }

  // Regular profile card without animation
  final normalizedUrl = getImageUrl(imgUrl);

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8.0),
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF4E6), // Light cream background
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        // Left side image

        Stack(
          children: [
            // Main profile image container
            Container(
              width: 150,
              height: 180,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2.0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Actual image (blurred if photoprivacy == 3)
                    Image.network(
                      imgUrl,
                      fit: BoxFit.cover,
                      headers: {"referer": ApiConstants.referVal},
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                            color: Colors
                                .grey[300]); // optional loading placeholder
                      },
                      errorBuilder: (_, __, ___) => Image.asset(
                        gender == 'M' ? 'assets/male.png' : 'assets/female.png',
                        fit: BoxFit.cover,
                      ),
                    ),

                    // Blur + Lock overlay when photoprivacy == 3
                    if (photoprivacy == "3") ...[
                      // Blur effect
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                        child: Container(
                          color: Colors.black.withOpacity(
                              0.4), // semi-transparent dark overlay
                        ),
                      ),
                      // Lock icon in center
                      Center(
                        child: Icon(
                          Icons.lock_outline,
                          color: appThemeYellowBgColor,
                          size: 50,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Premium logo at top-left (outside the blur)
            if (memberstatus == '139')
              Positioned(
                top: 0,
                left: 0,
                child: Image.asset(
                  'assets/premiumlogot.png',
                  width: 50,
                  height: 50,
                ),
              ),

            // Optional: You can add a small lock badge in top-right for consistency
            if (photoprivacy == 3)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(Icons.lock, color: Colors.white, size: 20),
                ),
              ),
          ],
        ),
        const SizedBox(width: 5),
        // Right side maroon info card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4E6),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C1D40), // Maroon background
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                      profileId,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF8C1D40), // Maroon background
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        _infoRow(AppLocalizations.of(context).caste, caste, 26),
                        _infoRow(AppLocalizations.of(context).age, age, 38),
                        _infoRow(AppLocalizations.of(context).job, job, 39),
                        _infoRow(AppLocalizations.of(context).location,
                            locationName, 8),
                        const SizedBox(height: 6),
                        pstatus == "0"
                            ? _lockedButton(context)
                            : _viewProfileButton(context, regId, profileId),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _infoRow(String label, String value, int width) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          width: width.toDouble(),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              ": $value",
              style: const TextStyle(
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _lockedButton(BuildContext context) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      border: Border.all(
        color: appThemeYellowBgColor,
        width: 2.0,
      ),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.lock_outline, size: 16, color: Colors.white),
        SizedBox(width: 4),
        Text(
          AppLocalizations.of(context).private,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}

String _getPreferredImageUrl(SearchProfileModel profile) {
  // Case 1: Real photo exists → use mediumpath (it's the optimized one)
  if (profile.mediumpath != null &&
      profile.mediumpath!.isNotEmpty &&
      profile.mediumpath!.startsWith('photo_horo')) {
    return getImageUrl(profile.mediumpath!); // This will convert to full S3 URL
  }

  // Case 2: Fallback to full-size path if medium is not a real photo
  if (profile.path != null &&
      profile.path!.isNotEmpty &&
      profile.path!.contains('photo_horo')) {
    return getImageUrl(profile.path!);
  }

  // Case 3: Default image (already full URL) - return as-is
  if (profile.mediumpath != null &&
      profile.mediumpath!.contains('female.jpg')) {
    return profile.mediumpath!;
  }

  if (profile.path != null && profile.path!.contains('female.jpg')) {
    return profile.path!;
  }

  // Final fallback
  return profile.gender == 'M' ? 'assets/male.png' : 'assets/female.png';
}

Widget _viewProfileButton(
    BuildContext context, String regId, String profileId) {
  return GestureDetector(
    onTap: () async {
      String registeredId =
          await SecureStorageService().getValueForKey(registrationIdKey);
      if (registeredId.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MembersInfoScreen(
              regId: regId,
              profileId: profileId,
            ),
          ),
        );
      } else {
        Navigator.of(context).pushNamed(AppRoutes().login);
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black38),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 16, color: Colors.black),
          SizedBox(width: 4),
          Text(
            AppLocalizations.of(context).viewprofile,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  );
}

class ALSearchResultsScreen extends StatelessWidget {
  final List<SearchProfileModel> profileList;

  const ALSearchResultsScreen({super.key, required this.profileList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SafeArea(
          child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Text(
                  AppLocalizations.of(context).searchprofiles,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: appThemeMerunColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
            profileList.isNotEmpty
                ? Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        debugPrint(
                            'Profile is  sdfdfd${profileList[index].profileName}');
                        debugPrint(
                            'profilelist mediumpath===>>>${profileList[index].mediumpath}');
                        debugPrint(
                            'profilelist path===>>>${profileList[index].path}');
                        return alSearchProfileCard(
                            context: context,
                            regId: profileList[index].registerId ?? '',
                            imgUrl: _getPreferredImageUrl(profileList[index]),
                            name: profileList[index].profileName ?? '',
                            age: (profileList[index].age ?? '').isNotEmpty
                                ? '${profileList[index].age} ${AppLocalizations.of(context).yrs}'
                                : '',
                            job: profileList[index].occupation ?? '',
                            caste: profileList[index].casteName ?? '',
                            profileId: profileList[index].profileId ?? '',
                            pstatus: profileList[index].pstatus ?? '',
                            locationName: profileList[index].locationName ?? '',
                            gender: profileList[index].gender ?? '',
                            memberstatus: profileList[index].memberstatus ?? '',
                            photoprivacy: profileList[index].photoprivacy ?? '',
                            addon: profileList[index].adons_id ?? '');
                      },
                      itemCount: profileList.length,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      )),
    );
  }
}
