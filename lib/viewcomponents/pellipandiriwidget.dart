import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pellipandiri/network/connectivityservice.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/successstories/successstorydetailsscreen.dart';
import 'package:pellipandiri/views/sidemenu/sidemenuwidget.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
//AppLocalizations.of(context).yes,

Widget successStoryCard(
  String assetPath,
  String brideName,
  String brideId,
  String groomName,
  String groomId,
  BuildContext context,
) {
  debugPrint('Success Story image ==> $assetPath');
  return ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(36)),
    child: Container(
      height: 220.0,
      width: 344.0,
      decoration: BoxDecoration(
        color: appThemeMerunColor,
        borderRadius: const BorderRadius.all(
          Radius.circular(36),
        ),
        border: Border.all(
          color: appThemeYellowBgColor,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // CachedNetworkImage(
          //   width: 170.0,
          //   height: 200.0,
          //   fit: BoxFit.contain,
          //   imageUrl: assetPath,
          //   progressIndicatorBuilder: (context, url, progress) => const Center(
          //     child: CircularProgressIndicator(),
          //   ),
          //   errorWidget: (context, url, error) => const Icon(
          //     Icons.error,
          //   ),
          // ),
          ClipRRect(
            borderRadius:
                BorderRadius.circular(36.0), // Adjust the radius as needed
            child: Image.network(
              assetPath,
              width: 170,
              height: 240,
              fit: BoxFit.fill,
              // Uncomment this if you need a loading indicator
              // loadingBuilder: (context, child, loadingProgress) {
              //   if (loadingProgress == null) return child;
              //   return Center(
              //     child: CircularProgressIndicator(
              //       color: Colors.grey,
              //     ),
              //   );
              // },
              errorBuilder: (context, error, stackTrace) {
                debugPrint('Error in loading image $error');
                return const Center(
                  child: Icon(
                    Icons.error,
                  ),
                );
              },
              headers: {"referer": ApiConstants.referVal},
            ),
          ),

          SizedBox(
            width: 170.0,
            // height: 180,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/border.png',
                    width: 100,
                    height: 20.0,
                  ),
                  Text(
                    brideName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: appThemeYellowBgColor,
                        ),
                  ),
                  Text(
                    AppLocalizations.of(context).weds,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.pattaya(
                      fontSize: 14.0,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    groomName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: appThemeYellowBgColor,
                        ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        brideId,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                ),
                      ),
                      Text(
                        groomId,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                ),
                      ),
                    ],
                  ),
                  PPTextButton(
                      titleText: AppLocalizations.of(context).readmore,
                      onClick: () {
                        debugPrint('On read more click');
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) =>
                                SuccessStoryInfoScreen(
                              // brideId: brideId,
                              // groomId: groomId,
                              brideId: groomId,
                              groomId: brideId,
                            ),
                          ),
                        );
                      })
                ],
              ),
            ),
          )
        ],
      ),
    ),
  );
}

Widget successStoryCardBordered(
  String assetPath,
  String brideName,
  String brideId,
  String brideGroomName,
  String brideGroomId,
  bool isEven,
  void Function() onClick,
  BuildContext context,
) {
  double screenWidth = MediaQuery.of(context).size.width * 0.9;

  debugPrint('attachPhotoThumbnail  ==> $assetPath');

  return ClipRRect(
    borderRadius: const BorderRadius.all(
      Radius.circular(
        8,
      ),
    ),
    child: Container(
      // height: 200.0,
      height: MediaQuery.sizeOf(context).width <= 480 ? 200 : 210,
      width: screenWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(
          Radius.circular(8),
        ),
        border: Border.all(
          color: appThemeMerunColor,
          width: 1.5,
          style: BorderStyle.solid,
        ),
      ),
      child: isEven
          ? Row(
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(11),
                  child: Image.network(
                    assetPath,
                    width: screenWidth / 2,
                    height: MediaQuery.sizeOf(context).width <= 480 ? 190 : 210,
                    // height: 190,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint('Error in loading image $error');
                      return const Center(
                        child: Icon(
                          Icons.error,
                        ),
                      );
                    },
                    headers: {"referer": ApiConstants.referVal},
                  ),
                ),
                SizedBox(
                  width: screenWidth / 2,
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          brideName,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                        ),
                        Text(
                          AppLocalizations.of(context).weds,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.pattaya(
                            fontSize: 14.0,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          brideGroomName,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              brideId,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                            Text(
                              brideGroomId,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          ],
                        ),
                        PPTextButton(
                          titleText: AppLocalizations.of(context).readmore,
                          onClick: onClick,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: screenWidth / 2,
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          brideName,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                        ),
                        Text(
                          AppLocalizations.of(context).weds,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.pattaya(
                            fontSize: 14.0,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          brideGroomName,
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: appThemeMerunColor,
                                  ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              brideId,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                            Text(
                              brideGroomId,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          ],
                        ),
                        PPTextButton(
                          titleText: AppLocalizations.of(context).readmore,
                          onClick: onClick,
                        ),
                      ],
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(
                      8,
                    ),
                  ),
                  child: Image.network(
                    assetPath,
                    width: screenWidth / 2,
                    height: MediaQuery.sizeOf(context).width <= 480 ? 190 : 210,
                    // height: 190,
                    fit: BoxFit.fill,
                    // loadingBuilder: (context, child, loadingProgress) =>
                    //     const Center(
                    //   child: CircularProgressIndicator(),
                    // ),
                    errorBuilder: (context, error, stackTrace) {
                      debugPrint('Error in loading image $error');
                      return const Center(
                        child: Icon(
                          Icons.error,
                        ),
                      );
                    },
                    headers: {"referer": ApiConstants.referVal},
                  ),
                ),
              ],
            ),
    ),
  );
}

Widget joinyTheFamilyBanner(BuildContext context) {
  return Container(
    height: 114.0,
    width: double.infinity,
    decoration: BoxDecoration(
      color: appThemeMerunColor,
    ),
    child: Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8.0,
              vertical: 4.0,
            ),
            child: Text(
              // 'Join the family to be a successful story at Eenadu Pellipandiri',
              AppLocalizations.of(context)
                  .jointhefamilytobeasuccessfulstoryateenadupellipandiri,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                color: appThemeYellowBgColor,
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        PPCTextButton(
            titleColor: Colors.black,
            bgColor: appThemeYellowBgColor,
            borderColor: appThemeYellowBgColor,
            titleText: AppLocalizations.of(context).registerforfree,
            onClick: () {
              debugPrint('Free Registration tapped');
              Navigator.of(context).pushNamed(
                AppRoutes().freeRegistration,
              );
            }),
      ],
    ),
  );
}

Widget complemenmtaryGift(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 8, right: 8),
    child: Container(
      height: 180.0,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
            color: appThemeMerunColor,
            width: 2.0,
            style: BorderStyle.solid), //Border.all
        borderRadius: const BorderRadius.all(
          Radius.circular(25),
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                    height: 65,
                    width: 65,
                    child: Image.asset("assets/complemetary_gift.jpeg")),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black, // Border color
                      width: 2.0, // Border width
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25.0),
                      bottomRight: Radius.circular(15.0),
                    ),
                  ),
                  alignment: Alignment.center,
                  // padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  constraints: const BoxConstraints(
                    maxWidth: 140,
                    maxHeight: 35,
                  ),
                  child: Text(
                    AppLocalizations.of(context).complimentarygifts,
                    style: const TextStyle(color: Colors.black, fontSize: 12),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          Expanded(
            child: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Text(
                  AppLocalizations.of(context)
                      .coupleswhosuccessfullyfindtheirpartnerthrougheenadupellipandiriandgetmarriedwillreceiveonedaytourticketstoramojifilmcity,
                  maxLines: 6,
                ),
                const SizedBox(
                  height: 10,
                ),
                RichText(
                  text: TextSpan(
                    text: '*',
                    style: const TextStyle(color: Colors.red),
                    children: <TextSpan>[
                      TextSpan(
                          text: AppLocalizations.of(context)
                              .termsandconditionsapply,
                          style: const TextStyle(color: Colors.black)),
                      const TextSpan(text: '*'),
                    ],
                  ),
                ),
                //Text(AppLocalizations.of(context).termsandconditions)
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class PelliPandiriScaffold extends StatefulWidget {
  final Widget body;
  final Function(int) onTap;
  final int selectedIndex;
  const PelliPandiriScaffold({
    super.key,
    required this.body,
    required this.onTap,
    required this.selectedIndex,
  });
  static TextStyle selectedLabelStyle = GoogleFonts.poppins(
    fontSize: 14.0,
    color: appThemeYellowBgColor,
  );

  static TextStyle unSelectedLabelStyle = GoogleFonts.poppins(
    fontSize: 14.0,
    color: Colors.white,
  );

  @override
  State<PelliPandiriScaffold> createState() => _PelliPandiriScaffoldState();
}

class _PelliPandiriScaffoldState extends State<PelliPandiriScaffold> {
  Future<void> _launchUrl(
    Uri url,
  ) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  void initState() {
    super.initState();
  }

  // bool isConnected = false;
  // Future<void> checkConnection() async {
  //   print("11111111111111111111111111111111111$isConnected");
  //   isConnected = await ConnectivityService().isConnected();
  //   print("11111111111111111111111111111111111222222222222222222$isConnected");
  //   if (isConnected) {
  //     // Show the connection error screen
  //     setState(() {
  //       isConnected = true;
  //     }); // Update the UI to reflect the connection status
  //   }
  // }
  @override
  Scaffold build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      drawer: const Drawer(
        child: SideMenuWidget(),
      ),

      body: widget.body,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            // backgroundColor: appThemeMerunColor,
            icon: const Icon(
              Icons.home,
            ),
            label: AppLocalizations.of(context).home,
          ),
          BottomNavigationBarItem(
            // backgroundColor: appThemeMerunColor,
            icon: const Icon(
              Icons.calendar_month,
            ),
            label: AppLocalizations.of(context).events,
          ),
          BottomNavigationBarItem(
            // backgroundColor: appThemeMerunColor,
            icon: const Icon(
              Icons.account_circle,
            ),
            label: AppLocalizations.of(context).login,
          ),
          BottomNavigationBarItem(
            // backgroundColor: appThemeMerunColor,
            icon: const Icon(
              Icons.menu_book,
            ),
            label: AppLocalizations.of(context).blog,
          ),
          BottomNavigationBarItem(
            // backgroundColor: appThemeMerunColor,
            icon: const Icon(
              Icons.search,
            ),
            label: AppLocalizations.of(context).search,
          ),
        ],
        currentIndex: widget.selectedIndex,
        selectedItemColor: appThemeYellowBgColor,
        unselectedItemColor: Colors.white,
        unselectedLabelStyle: PelliPandiriScaffold.unSelectedLabelStyle,
        selectedLabelStyle: PelliPandiriScaffold.selectedLabelStyle,
        unselectedFontSize: 12.0,
        backgroundColor: appThemeMerunColor,
        showUnselectedLabels: true,
        onTap: widget.onTap,
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: SizedBox.fromSize(
        size: const Size(
          118,
          104,
        ), // button width and height
        // child: InkWell(
        //   onTap: () {
        //     debugPrint('Namaste button tapped');
        //     showDialog(
        //         context: context,
        //         builder: (context) {
        //           return const NamastePopUp();
        //         });
        //   },
        //   child: Column(
        //     children: [
        //       Container(
        //         width: 65.0, // Adjust the width and height as needed
        //         height: 60.0,
        //         decoration: BoxDecoration(
        //           shape: BoxShape.circle,
        //           border: Border.all(
        //             color: appThemeMerunColor,
        //             width: 1.0, // Adjust the border width as needed
        //           ),
        //         ),
        //         child: CircleAvatar(
        //           radius: 32,
        //           backgroundColor: Colors.white,
        //           child: Image.asset(
        //             'assets/namastesymbol.png',
        //             width: 72.0,
        //             height: 80.0,
        //           ),
        //         ),
        //       ),
        //       Container(
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(5),
        //           color: appThemeMerunColor,
        //         ),
        //         padding: const EdgeInsets.all(8.0),
        //         child: Text(
        //           AppLocalizations.of(context).namaste,
        //           textAlign: TextAlign.start,
        //           style: Theme.of(context).textTheme.titleMedium?.copyWith(
        //                 fontWeight: FontWeight.bold,
        //                 color: Colors.white,
        //                 // backgroundColor: appThemeMerunColor,
        //               ),
        //         ),
        //       ), // text
        //     ],
        //   ),
        // ),

        // What's app logo with functionality

        child:
            // IconButton(
            //   onPressed: () {
            //     debugPrint(
            //       'Whatsapp Tapped',
            //     );
            //     Uri whatsappurl = Uri.parse(
            //       'https://wa.me/message/TILAGMFACB46G1',
            //     );
            //     launchUrl(whatsappurl);
            //   },
            //   icon: const FaIcon(
            //     FontAwesomeIcons.whatsapp,
            //     //color: appThemeMerunColor,
            //     color: Colors.green,
            //     size: .0,
            //   ),
            // ),
            InkWell(
          onTap: () {
            debugPrint(
              'Whatsapp Tapped',
            );
            Uri whatsappurl = Uri.parse(
              'https://wa.me/message/TILAGMFACB46G1',
            );
            launchUrl(whatsappurl);

            const FaIcon(
              FontAwesomeIcons.whatsapp,
              //color: appThemeMerunColor,
              color: Colors.green,
              size: 50,
            );
          },
          child: Column(
            children: [
              Container(
                width: 65.0, // Adjust the width and height as needed
                height: 60.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appThemeMerunColor,
                    width: 1.0, // Adjust the border width as needed
                  ),
                ),
                child: CircleAvatar(
                  //radius: 32,
                  backgroundColor: Colors.white,
                  // child: Image.asset(
                  //   'assets/whatsappsquare.png',
                  //   width: 40.0,
                  //   height: 40.0,
                  // ),
                  child: IconButton(
                    onPressed: () {
                      debugPrint(
                        'Whatsapp Tapped',
                      );
                      Uri whatsappurl = Uri.parse(
                        // 'https://api.whatsapp.com/message/TILAGMFACB46G1?autoload=1&app_absent=0',
                        // 'https://whatsapp.com/channel/0029VaAW6osLo4hfqBqDvZ2L',
                        'https://wa.me/message/TILAGMFACB46G1',
                      );
                      _launchUrl(whatsappurl);
                    },
                    icon: FaIcon(
                      FontAwesomeIcons.whatsapp,
                      color: appThemeMerunColor,
                      size: 32.0,
                    ),
                  ),
                ),
              ),
              Container(
                height: 28,
                // width: 118,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: appThemeMerunColor,
                ),
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  AppLocalizations.of(context).whatsapp,
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        // backgroundColor: appThemeMerunColor,
                      ),
                ),
              ), // text
            ],
          ),
        ),
      ),

      //  IconButton(
      //   iconSize: 72.0,
      //   onPressed: () {
      //     debugPrint('Namaste button tapped');
      //     showDialog(
      //         context: context,
      //         builder: (context) {
      //           return const NamastePopUp();
      //         });
      //   },
      //   icon: Image.asset(
      //     'assets/namesteicon.png',
      //     width: 64.0,
      //     height: 72.0,
      //   ),
      // ),
    );
  }
}

class AfterLoginPelliPandiriScaffold extends StatelessWidget {
  final Widget body;
  final Function(int) onTap;
  final int selectedIndex;
  const AfterLoginPelliPandiriScaffold({
    super.key,
    required this.body,
    required this.onTap,
    required this.selectedIndex,
  });
  static TextStyle selectedLabelStyle = GoogleFonts.poppins(
    fontSize: 14.0,
    color: appThemeYellowBgColor,
  );

  static TextStyle unSelectedLabelStyle = GoogleFonts.poppins(
    fontSize: 14.0,
    color: Colors.white,
  );

  Future<void> _launchUrl(
    Uri url,
  ) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  SafeArea build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const PellipandiriAppBar(
          isUserLoggedIn: true,
        ),
        drawer: const Drawer(
          child: SideMenuWidget(),
        ),
        body: body,
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              // backgroundColor: appThemeMerunColor,
              icon: const Icon(
                Icons.home,
              ),
              label: AppLocalizations.of(context).home,
            ),
            BottomNavigationBarItem(
              // backgroundColor: appThemeMerunColor,
              icon: const Icon(
                Icons.group,
              ),
              label: AppLocalizations.of(context).matches,
            ),
            BottomNavigationBarItem(
              // backgroundColor: appThemeMerunColor,
              icon: const Icon(
                Icons.dashboard,
              ),
              label: AppLocalizations.of(context).packages,
            ),
            BottomNavigationBarItem(
              // backgroundColor: appThemeMerunColor,
              icon: const Icon(
                Icons.group,
              ),
              label: AppLocalizations.of(context).events,
            ),
            BottomNavigationBarItem(
              // backgroundColor: appThemeMerunColor,
              icon: const Icon(
                Icons.search_rounded,
              ),
              label: AppLocalizations.of(context).search,
            ),
          ],
          currentIndex: selectedIndex,
          selectedItemColor: appThemeYellowBgColor,
          unselectedItemColor: Colors.white,
          unselectedLabelStyle: unSelectedLabelStyle,
          selectedLabelStyle: selectedLabelStyle,
          unselectedFontSize: 12.0,
          backgroundColor: appThemeMerunColor,
          showUnselectedLabels: true,
          onTap: onTap,
        ),
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: (selectedIndex == 1)
            ? const SizedBox()
            : SizedBox.fromSize(
                size: const Size(
                  118,
                  104,
                ), // button width and height
                child:
                    // IconButton(
                    //   onPressed: () {
                    //     debugPrint(
                    //       'Whatsapp Tapped',
                    //     );
                    //     Uri whatsappurl = Uri.parse(
                    //       'https://wa.me/message/TILAGMFACB46G1',
                    //     );
                    //     launchUrl(whatsappurl);
                    //   },
                    //   icon: const FaIcon(
                    //     FontAwesomeIcons.whatsapp,
                    //     //color: appThemeMerunColor,
                    //     color: Colors.green,
                    //     size: 50,
                    //   ),
                    // ),

                    //     InkWell(
                    //   onTap: () {
                    //     debugPrint('Namaste button tapped');
                    //     showDialog(
                    //         context: context,
                    //         builder: (context) {
                    //           return const NamastePopUp();
                    //         });
                    //   },
                    //   child: Column(
                    //     children: [
                    //       Container(
                    //         width: 65.0, // Adjust the width and height as needed
                    //         height: 60.0,
                    //         decoration: BoxDecoration(
                    //           shape: BoxShape.circle,
                    //           border: Border.all(
                    //             color: appThemeMerunColor,
                    //             width: 1.0, // Adjust the border width as needed
                    //           ),
                    //         ),
                    //         child: CircleAvatar(
                    //           radius: 32,
                    //           backgroundColor: Colors.white,
                    //           child: Image.asset(
                    //             'assets/namastesymbol.png',
                    //             width: 72.0,
                    //             height: 80.0,
                    //           ),
                    //         ),
                    //       ),
                    //       Container(
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(5),
                    //           color: appThemeMerunColor,
                    //         ),
                    //         padding: const EdgeInsets.all(8.0),
                    //         child: Text(
                    //           AppLocalizations.of(context).namaste,
                    //           textAlign: TextAlign.start,
                    //           style:
                    //               Theme.of(context).textTheme.titleMedium?.copyWith(
                    //                     fontWeight: FontWeight.bold,
                    //                     color: Colors.white,
                    //                     // backgroundColor: appThemeMerunColor,
                    //                   ),
                    //         ),
                    //       ), // text
                    //     ],
                    //   ),
                    // ),
                    InkWell(
                  onTap: () {
                    debugPrint(
                      'Whatsapp Tapped',
                    );
                    Uri whatsappurl = Uri.parse(
                      'https://wa.me/message/TILAGMFACB46G1',
                    );
                    launchUrl(whatsappurl);

                    const FaIcon(
                      FontAwesomeIcons.whatsapp,
                      //color: appThemeMerunColor,
                      color: Colors.green,
                      size: 50,
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 65.0, // Adjust the width and height as needed
                        height: 60.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: appThemeMerunColor,
                            width: 1.0, // Adjust the border width as needed
                          ),
                        ),
                        child: CircleAvatar(
                          //radius: 32,
                          backgroundColor: Colors.white,
                          // child: Image.asset(
                          //   'assets/whatsappsquare.png',
                          //   width: 40.0,
                          //   height: 40.0,
                          // ),
                          child: IconButton(
                            onPressed: () {
                              debugPrint(
                                'Whatsapp Tapped',
                              );
                              Uri whatsappurl = Uri.parse(
                                // 'https://api.whatsapp.com/message/TILAGMFACB46G1?autoload=1&app_absent=0',
                                // 'https://whatsapp.com/channel/0029VaAW6osLo4hfqBqDvZ2L',
                                'https://wa.me/message/TILAGMFACB46G1',
                              );
                              _launchUrl(whatsappurl);
                            },
                            icon: FaIcon(
                              FontAwesomeIcons.whatsapp,
                              color: appThemeMerunColor,
                              size: 32.0,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        height: 28,
                        // width: 118,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: appThemeMerunColor,
                        ),
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          AppLocalizations.of(context).whatsapp,
                          textAlign: TextAlign.start,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    // backgroundColor: appThemeMerunColor,
                                  ),
                        ),
                      ), // text
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
