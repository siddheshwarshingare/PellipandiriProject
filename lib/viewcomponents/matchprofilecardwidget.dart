// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';
import 'package:pellipandiri/views/popups/addtofavoritepopup.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

class MatchProfileCardWidget extends StatefulWidget {
  final String imageUrl;
  final String regId;
  final String profileId;
  final String job;
  final String age;
  final String location;
  final bool isVerified;
  final int isLiked;
  final String actionButtonId;
  final String? gender;
  final bool isPremium;
  final bool afterLoginHomePageData;
  final Function(String, String) actionMethod;
  final Map<String, bool>? checkboxStates;
  final void Function(String profileId, bool isChecked)? onCheckboxChanged;
  final String? status;
  final bool? icChaged;
  final bool isLoading;

  const MatchProfileCardWidget({
    super.key,
    required this.imageUrl,
    required this.regId,
    required this.profileId,
    required this.job,
    required this.age,
    required this.location,
    required this.isLiked,
    required this.isVerified,
    this.actionButtonId = '0',
    required this.actionMethod,
    this.gender,
    this.isPremium = false,
    this.checkboxStates,
    this.onCheckboxChanged,
    this.afterLoginHomePageData = false,
    this.status,
    this.icChaged = false,
    this.isLoading = false,
  });

  @override
  MatchProfileCardWidgetState createState() => MatchProfileCardWidgetState();
}

class MatchProfileCardWidgetState extends State<MatchProfileCardWidget> {
  // ... existing code ...

  Widget _buildShimmerEffect(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // <CHANGE> use neutral shimmer colors and keep skeleton blocks aligned to the final layout
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 9),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // image skeleton
            Container(
              height: screenHeight * 0.42,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 8),
            // details skeleton block
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                vertical: screenHeight * 0.015,
                horizontal: screenWidth * 0.04,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  // <CHANGE> add 3 skeleton lines to hint at text rows
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 14,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// ... existing code ...
  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return _buildShimmerEffect(context);
    }

    bool isChecked = widget.checkboxStates?[widget.profileId] ?? false;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: () async {
        if (widget.status == '0') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('This is a private profile.'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }

        String registeredId =
            await SecureStorageService().getValueForKey(registrationIdKey);
        if (registeredId.isNotEmpty) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => MembersInfoScreen(
                action: widget.actionButtonId,
                regId: widget.regId,
                isVerified: widget.isVerified,
                profileId: widget.profileId,
                isPremium: widget.isPremium,
              ),
            ),
          );
        } else {
          Navigator.of(context).pushNamed(AppRoutes().login);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 9),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: Stack(
                // alignment: Alignment.center,
                children: [
                  Card(
                    child: SizedBox(
                      height: screenHeight * 0.42,
                      width: double.infinity,
                      // height: screenHeight * 0.35,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10)),
                        child: Image.network(
                          widget.imageUrl,
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Error in loading image $error');
                            Widget defaultImage;
                            if (widget.gender == 'M') {
                              defaultImage = Image.asset('assets/male.png',
                                  fit: BoxFit.fill);
                            } else if (widget.gender == 'F') {
                              defaultImage = Image.asset('assets/female.png',
                                  fit: BoxFit.fill);
                            } else {
                              defaultImage = Icon(
                                Icons.person,
                                size: screenHeight * 0.13,
                                color: Colors.grey[300],
                              );
                            }
                            return SizedBox(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: defaultImage,
                              ),
                            );
                          },
                          headers: {"referer": ApiConstants.referVal},
                        ),
                      ),
                    ),
                  ),
                  if (widget.isPremium)
                    ClipRRect(
                      borderRadius:
                          const BorderRadius.only(topLeft: Radius.circular(10)),
                      child: Container(
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/premiumlogot.png'),
                          ),
                        ),
                        width: screenWidth * 0.1,
                        height: screenWidth * 0.1,
                      ),
                    ),
                  // Positioned(
                  //   right: 1,
                  //   child: IconButton(
                  //     onPressed: () {
                  //       debugPrint('Like icon tapped');
                  //       if (widget.actionButtonId == '4') return;
                  //       showDialog(
                  //         context: context,
                  //         builder: (context) => AddToFavPopup(
                  //           fromRegId: PPSingletonClass
                  //               .instance.loggedInUser!.registerId!,
                  //           toRegId: widget.regId,
                  //         ),
                  //       );
                  //     },
                  //     icon: Icon(
                  //       size: screenWidth * 0.07,
                  //       widget.isLiked == 1
                  //           ? Icons.favorite
                  //           : Icons.favorite_outline,
                  //       color: Colors.pink,
                  //     ),
                  //   ),
                  // ),
                  Positioned(
                    bottom: 8,
                    left: 6,
                    child: widget.isVerified
                        ? Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(20),
                                  topRight: Radius.circular(20)),
                              color: Colors.green[700],
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Verified",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth * 0.035,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: screenWidth * 0.035,
                                ),
                              ],
                            ),
                          )
                        : SizedBox(),
                  ),
                  // if (widget.afterLoginHomePageData)
                  //   Positioned(
                  //     top: 4,
                  //     left: 4,
                  //     child: Transform.scale(
                  //       scale: 1,
                  //       child: Checkbox(
                  //         value: isChecked,
                  //         onChanged: (value) {
                  //           setState(() {
                  //             isChecked = value ?? false;
                  //             widget.checkboxStates?[widget.profileId] =
                  //                 isChecked;
                  //             widget.onCheckboxChanged
                  //                 ?.call(widget.profileId, isChecked);
                  //           });
                  //         },
                  //       ),
                  //     ),
                  //   ),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10)),
              child: Container(
                width: double.infinity,
                color: const Color(0xFFA86523),
                padding: EdgeInsets.symmetric(
                    vertical: screenHeight * 0.015,
                    horizontal: screenWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "• ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.045,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            widget.profileId,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Quicksand',
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.045,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Text(
                          "• ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.045,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            widget.age == '0'
                                ? 'Not Provided'
                                : '${widget.age} ${AppLocalizations.of(context).yrs}',
                            textAlign: TextAlign.start,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Quicksand',
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.045,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    // SizedBox(height: screenHeight * 0.01),
                    (widget.job.isNotEmpty)
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "• ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth * 0.045,
                                  color: Colors.white,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  widget.job,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Quicksand',
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth * 0.045,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(
                            height: 26,
                          ),
                    //  SizedBox(height: screenHeight * 0.01),
                    (widget.location.isNotEmpty)
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "• ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: screenWidth * 0.045,
                                  color: Colors.white,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  widget.location,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Quicksand',
                                    fontWeight: FontWeight.bold,
                                    fontSize: screenWidth * 0.045,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(
                            height: 26,
                          ),
                    // color: const Color(0xFFCC9966),
                    SizedBox(
                      height: 5,
                    ),
                    widget.afterLoginHomePageData
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Left side: Checkbox and Compare text
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (widget.afterLoginHomePageData)
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: Container(
                                        height: 30,
                                        width: 30,
                                        color: const Color(0xFFCC9966),
                                        child: Transform.scale(
                                            scale: 1,
                                            child: IconButton(
                                              padding: EdgeInsets.zero,
                                              constraints: BoxConstraints(),
                                              icon: Icon(
                                                size: screenWidth * 0.05,
                                                isChecked
                                                    ? Icons.radio_button_checked
                                                    : Icons
                                                        .radio_button_unchecked,
                                                color: isChecked
                                                    ? Colors.deepPurple
                                                    : Colors.black,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  isChecked = !isChecked;
                                                  widget.checkboxStates?[widget
                                                      .profileId] = isChecked;
                                                  widget.onCheckboxChanged
                                                      ?.call(widget.profileId,
                                                          isChecked);
                                                });
                                              },
                                            )),
                                      ),
                                    ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  widget.afterLoginHomePageData
                                      ? Text(
                                          AppLocalizations.of(context).compare,
                                          style: TextStyle(
                                            fontFamily: 'Quicksand',
                                            fontWeight: FontWeight.bold,
                                            fontSize: screenWidth * 0.045,
                                            color: Colors.white,
                                          ),
                                        )
                                      : SizedBox()
                                ],
                              ),

                              // Right side: Like button
                              ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  color: const Color(0xFFCC9966),
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    constraints: BoxConstraints(),
                                    onPressed: () {
                                      debugPrint('Like icon tapped');
                                      if (widget.actionButtonId == '4') return;
                                      showDialog(
                                        context: context,
                                        builder: (context) => AddToFavPopup(
                                          fromRegId: PPSingletonClass.instance
                                              .loggedInUser!.registerId!,
                                          toRegId: widget.regId,
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      size: screenWidth * 0.05,
                                      widget.isLiked == 1
                                          ? Icons.favorite
                                          : Icons.favorite_outline,
                                      color: Colors.pink,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (widget.actionButtonId == '1')
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.02,
                                vertical: screenHeight * 0.01),
                            child: PPCTextButton(
                              titleText: AppLocalizations.of(context).unblock,
                              onClick: () =>
                                  widget.actionMethod('block', widget.regId),
                              titleColor: Colors.white,
                              borderColor: HexColor('EE1313'),
                              bgColor: HexColor('EE1313'),
                            ),
                          )
                        else if (widget.actionButtonId == '2')
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.02,
                                vertical: screenHeight * 0.01),
                            child: PPCTextButton(
                              titleText: AppLocalizations.of(context)
                                  .remeovefromignorelist,
                              onClick: () =>
                                  widget.actionMethod('ignore', widget.regId),
                              titleColor: Colors.white,
                              borderColor: HexColor('EE1313'),
                              bgColor: HexColor('EE1313'),
                            ),
                          ),
                        if (widget.actionButtonId == '1' ||
                            widget.actionButtonId == '2')
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              height: 30,
                              width: 30,
                              color: const Color(0xFFCC9966),
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                constraints: BoxConstraints(),
                                onPressed: () {
                                  debugPrint('Like icon tapped');
                                  if (widget.actionButtonId == '4') return;
                                  showDialog(
                                    context: context,
                                    builder: (context) => AddToFavPopup(
                                      fromRegId: PPSingletonClass
                                          .instance.loggedInUser!.registerId!,
                                      toRegId: widget.regId,
                                    ),
                                  );
                                },
                                icon: Icon(
                                  size: screenWidth * 0.05,
                                  widget.isLiked == 1
                                      ? Icons.favorite
                                      : Icons.favorite_outline,
                                  color: Colors.pink,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget popup({required VoidCallback onYesPressed}) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16.0)),
      ),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8.0),
            Text(AppLocalizations.of(context)
                .areyousureyouwanttoremovefromyourfavouriteslist),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    onYesPressed();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: appThemeMerunColor),
                  child: Text(AppLocalizations.of(context).yes,
                      style: const TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                  child: const Text("No"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//This is only for after login homepage data
// ignore_for_file: use_build_context_synchronously

class MatchProfileCardWidgett extends StatefulWidget {
  final String imageUrl;
  final String regId;
  final String profileId;
  final String job;
  final String age;
  final String location;
  final bool isVerified;
  final int isLiked;
  final String actionButtonId;
  final String? gender;
  final bool isPremium;
  final bool afterLoginHomePageData;
  final Function(String, String) actionMethod;
  final Map<String, bool>? checkboxStates; // Make this nullable
  final void Function(String profileId, bool isChecked)? onCheckboxChanged;
  final String? status;

  const MatchProfileCardWidgett({
    super.key,
    required this.imageUrl,
    required this.regId,
    required this.profileId,
    required this.job,
    required this.age,
    required this.location,
    required this.isLiked,
    required this.isVerified,
    this.actionButtonId = '0',
    required this.actionMethod,
    this.gender,
    this.isPremium = false,
    this.checkboxStates, // No longer required
    this.onCheckboxChanged,
    this.afterLoginHomePageData = false,
    this.status,
  });

  @override
  _MatchProfileCardWidgetState createState() => _MatchProfileCardWidgetState();
}

class _MatchProfileCardWidgetState extends State<MatchProfileCardWidgett> {
  @override
  Widget build(BuildContext context) {
    // Get the checkbox state from the map or default to false
    bool isChecked = widget.checkboxStates?[widget.profileId] ?? false;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      color: const Color.fromARGB(255, 245, 243, 243),
      elevation: 6.0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            // width: screenWidth * 0.48,
            child: Stack(
              children: [
                Container(
                  height: screenHeight * 0.19,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      widget.imageUrl,
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint('Error in loading image $error');
                        Widget defaultImage;
                        if (widget.gender == 'M') {
                          defaultImage = Image.asset(
                            'assets/male.png',
                            fit: BoxFit.cover,
                          );
                        } else if (widget.gender == 'F') {
                          defaultImage = Image.asset(
                            'assets/female.png',
                            fit: BoxFit.cover,
                          );
                        } else {
                          defaultImage = Icon(
                            Icons.person,
                            size: screenHeight * 0.13,
                            color: Colors.grey[300],
                          );
                        }
                        return SizedBox(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: defaultImage,
                          ),
                        );
                      },
                      headers: {"referer": ApiConstants.referVal},
                    ),
                  ),
                ),
                widget.isPremium
                    ? ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(10),
                        ),
                        child: Container(
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/premiumlogot.png'),
                              fit: BoxFit.contain,
                            ),
                          ),
                          width: screenWidth * 0.15,
                          height: screenWidth * 0.15,
                        ),
                      )
                    : const SizedBox(),
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    padding: EdgeInsets.all(screenWidth * 0.01),
                    constraints: BoxConstraints(),
                    onPressed: () {
                      debugPrint('Like icon tapped');
                      (widget.actionButtonId == '4')
                          ? showDialog(
                              context: context,
                              builder: (context) {
                                return popup(
                                  onYesPressed: () {
                                    widget.actionMethod(
                                      'favourite',
                                      widget.regId,
                                    );
                                  },
                                );
                              },
                            )
                          : showDialog(
                              context: context,
                              builder: (context) {
                                return AddToFavPopup(
                                  fromRegId: PPSingletonClass
                                      .instance.loggedInUser!.registerId!,
                                  toRegId: widget.regId,
                                );
                              },
                            );
                    },
                    icon: Icon(
                      widget.isLiked == 1
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      color: Colors.pink,
                      size: screenWidth * 0.06,
                    ),
                  ),
                ),
                widget.afterLoginHomePageData
                    ? Positioned(
                        top: 0,
                        left: 0,
                        child: Transform.scale(
                          scale: 0.8,
                          child: Checkbox(
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value ?? false;
                                widget.checkboxStates?[widget.profileId] =
                                    isChecked;
                                if (widget.onCheckboxChanged != null) {
                                  widget.onCheckboxChanged!(
                                      widget.profileId, isChecked);
                                }
                              });
                            },
                          ),
                        ),
                      )
                    : const SizedBox(),
              ],
            ),
          ),
          //Removed Expanded
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.02,
              vertical: screenHeight * 0.01,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        widget.profileId,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        // style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        //       fontWeight: FontWeight.bold,
                        //       color: Colors.black,
                        //       fontSize: screenWidth * 0.035,
                        //     ),
                        style: TextStyle(
                          fontFamily: 'Quicksand',
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth * 0.035,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.01),
                    widget.isVerified
                        ? Icon(
                            Icons.verified,
                            color: Colors.green,
                            size: screenWidth * 0.04,
                          )
                        : const SizedBox(),
                  ],
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  widget.age == '0'
                      ? 'Not Provided'
                      : '${widget.age} ${AppLocalizations.of(context).yrs}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Quicksand',
                    fontWeight: FontWeight.bold,
                    fontSize: screenWidth * 0.035,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: screenHeight * 0.005),
                if (widget.job.isNotEmpty)
                  Text(
                    widget.job,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Quicksand',
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.035,
                      color: Colors.black,
                    ),
                  ),
                (widget.actionButtonId == '0')
                    ? const SizedBox.shrink()
                    : (widget.actionButtonId == '1')
                        ? Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.005),
                            child: PPCTextButton(
                              titleText: AppLocalizations.of(context).unblock,
                              onClick: () {
                                debugPrint('Unblock user for chat');
                                widget.actionMethod(
                                  'block',
                                  widget.regId,
                                );
                              },
                              titleColor: Colors.white,
                              borderColor: HexColor('EE1313'),
                              bgColor: HexColor('EE1313'),
                            ),
                          )
                        : (widget.actionButtonId == '2')
                            ? Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: screenHeight * 0.005),
                                child: PPCTextButton(
                                  titleText: AppLocalizations.of(context)
                                      .remeovefromignorelist,
                                  onClick: () {
                                    debugPrint(
                                      'Remove from ignore list user for chat',
                                    );
                                    widget.actionMethod(
                                      'ignore',
                                      widget.regId,
                                    );
                                  },
                                  titleColor: Colors.white,
                                  borderColor: HexColor('EE1313'),
                                  bgColor: HexColor('EE1313'),
                                ),
                              )
                            : const SizedBox.shrink(),
                widget.status == '0'
                    ? PPleadingIconTextButton(
                        titleText: AppLocalizations.of(context).private,
                        isRounded: true,
                        onClick: () {
                          debugPrint(
                              'Button is disabled, no action for Private');
                        },
                        titleColor: appThemeYellowBgColor,
                        borderColor: appThemeYellowBgColor,
                        bgColor: const Color(0xFFB76181),
                        buttonIcon: Icon(
                          Icons.lock_outline,
                          color: Colors.white,
                          size: screenWidth * 0.05,
                        ),
                      )
                    : PPleadingIconTextButton(
                        titleText: AppLocalizations.of(context).viewprofile,
                        isRounded: true,
                        onClick: () async {
                          debugPrint('Goto Profile');
                          String registeredId = await SecureStorageService()
                              .getValueForKey(registrationIdKey);
                          debugPrint(
                              '*** \n registeredId ===> $registeredId \n');
                          if (registeredId.isNotEmpty) {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (BuildContext context) =>
                                    MembersInfoScreen(
                                  action: widget.actionButtonId,
                                  regId: widget.regId,
                                  isVerified: widget.isVerified,
                                  profileId: widget.profileId,
                                  isPremium: widget.isPremium,
                                ),
                              ),
                            );
                          } else {
                            Navigator.of(context).pushNamed(AppRoutes().login);
                          }
                        },
                        titleColor: appThemeYellowBgColor,
                        borderColor: appThemeYellowBgColor,
                        bgColor: appThemeMerunColor,
                        buttonIcon: Icon(
                          Icons.account_circle,
                          color: Colors.white,
                          size: screenWidth * 0.05,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget popup({required VoidCallback onYesPressed}) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(0.0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(16.0),
        ),
      ),
      content: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 8.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 8.0),
            Text(
              AppLocalizations.of(context)
                  .areyousureyouwanttoremovefromyourfavouriteslist,
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    onYesPressed();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appThemeMerunColor,
                  ),
                  child: Text(
                    AppLocalizations.of(context).yes,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("No"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
