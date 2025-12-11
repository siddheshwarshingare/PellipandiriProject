import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/membershipdetailsresponsemodel.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/views/events/eventsscreen.dart';

import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';

//AppLocalizations.of(context).yes,
enum SelectedView { none, membership, addon }

class MembershipScreen extends StatefulWidget {
  const MembershipScreen({super.key});

  @override
  State<MembershipScreen> createState() => _MembershipScreenState();
}

class _MembershipScreenState extends State<MembershipScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool isPaidPlan = true;
  MembershipInfo? planInfo;
  bool showAddOnDetails = false;
  final bool _showDetails = true;

  SelectedView selectedView = SelectedView.membership;
  Future<void> getDataFromAPI() async {
    var params = {
      "register_id": PPSingletonClass.instance.loggedInUser?.registerId,
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "te") ? "tel" : "en"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.membershipApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);

      MembershipDetailsResponse successResponse =
          MembershipDetailsResponse.fromJson(
        jsonDecode(
          responseBody,
        ),
      );
      EasyLoading.dismiss();
      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        planInfo = successResponse.data?.first;
        setState(() {
          debugPrint('planInfo is ${planInfo?.packageName}');
        });
      } else {
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(
        error.toString(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    debugPrint(
        'MembershipScreen memberstatus is ==> ${PPSingletonClass.instance.loggedInUser?.memberStatus}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isPaidPlan = int.parse(
              PPSingletonClass.instance.loggedInUser?.memberStatus ?? '0') >
          0;
      if (isPaidPlan) {
        getDataFromAPI();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: titleWithDecorationBottom(
            context, AppLocalizations.of(context).membership),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: kDefaultPadding,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  AppLocalizations.of(context)
                      .viewyourmembershipdetailsupgradeyourpackagedetails,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
              const SizedBox(
                height: kDefaultPadding,
              ),
              // The button that toggles visibility
              Row(
                children: [
                  if (int.parse(PPSingletonClass
                              .instance.loggedInUser?.memberStatus ??
                          '0') >
                      0)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                selectedView == SelectedView.membership
                                    ? appThemeMerunColor // Selected color
                                    : Colors.grey, // Unselected color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 6,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                          ),
                          onPressed: () {
                            setState(() {
                              selectedView = SelectedView.membership;
                            });
                          },
                          child: const Text(
                            "My Membership Details",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  if (int.parse(PPSingletonClass
                              .instance.loggedInUser?.memberStatus ??
                          '0') >
                      0)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedView == SelectedView.addon
                                ? appThemeMerunColor
                                : Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 6,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                          ),
                          onPressed: () {
                            setState(() {
                              selectedView = SelectedView.addon;
                            });
                          },
                          child: const Text(
                            "Add-On Details",
                            style: TextStyle(color: Colors.white, fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              // Show the AddOnDetailsCard below the button
              if (selectedView == SelectedView.addon && planInfo != null)
                AddOnDetailsCard(addOns: planInfo!.adOnsInfo ?? []),

              const SizedBox(height: 10),
              // isPaidPlan
              if (selectedView == SelectedView.membership)
                AnimatedMembershipCard(
                    isPaidUser: int.parse(
                          PPSingletonClass
                                  .instance.loggedInUser!.memberStatus ??
                              '0',
                        ) >
                        0,
                    paidContent: Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 12,
                            spreadRadius: 1,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      //  color: const Color.fromARGB(255, 198, 238, 233),
                      // elevation: 4,
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(12),
                      // ),
                      // margin: const EdgeInsets.all(12),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header
                            Container(
                              height: 48,
                              decoration: BoxDecoration(
                                color: appThemeMerunColor,
                                // color: HexColor('A4C639'),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  AppLocalizations.of(context)
                                      .mymembershipdetails,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ),
                            const SizedBox(height: kDefaultPadding),

                            // Membership Table
                            Table(
                              border: TableBorder.all(
                                  color: Colors.grey.shade400, width: 1),
                              defaultVerticalAlignment:
                                  TableCellVerticalAlignment.middle,
                              columnWidths: const {
                                0: FlexColumnWidth(2),
                                1: FlexColumnWidth(4),
                              },
                              children: [
                                _buildTableRow(
                                  context,
                                  label:
                                      AppLocalizations.of(context).packagename,
                                  value: planInfo?.packageName ?? '',
                                ),
                                _buildTableRow(
                                  context,
                                  label: AppLocalizations.of(context)
                                      .packageamount,
                                  valueWidget: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(AppLocalizations.of(context).rs),
                                          Text(
                                            ' ${planInfo?.amount ?? 0}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: Colors.black,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text(planInfo?.schemeValidUpto ?? ''),
                                          Text(
                                            " (${AppLocalizations.of(context).days})",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  color: Colors.black,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                _buildTableRow(
                                  context,
                                  label: AppLocalizations.of(context)
                                      .packagebenefits,
                                  value: planInfo?.schemeDetails ?? '',
                                ),
                                _buildTableRow(
                                  context,
                                  label: AppLocalizations.of(context)
                                      .packagecontactslimit,
                                  value: (PPSingletonClass.instance
                                                  .loggedInUser!.memberStatus ==
                                              "139" ||
                                          PPSingletonClass.instance
                                                  .loggedInUser!.memberStatus ==
                                              "883")
                                      ? AppLocalizations.of(context)
                                          .min60tomax100
                                      : (planInfo?.packageCotactLimit ?? '0')
                                          .toString(),
                                ),
                                _buildTableRow(
                                  context,
                                  label: AppLocalizations.of(context)
                                      .packageexpirydate,
                                  value: planInfo?.expdate ?? '',
                                ),
                                _buildTableRow(
                                  context,
                                  label: AppLocalizations.of(context)
                                      .packagecontactsleftmore,
                                  value: (PPSingletonClass.instance.loggedInUser
                                                  ?.memberStatus ==
                                              '883' ||
                                          PPSingletonClass.instance.loggedInUser
                                                  ?.memberStatus ==
                                              '139')
                                      ? AppLocalizations.of(context)
                                          .min60tomax100
                                      : (planInfo?.presentCount ?? 0)
                                          .toString(),
                                ),
                              ],
                            ),

                            const SizedBox(height: kDefaultPadding),

                            // Info Text
                            Text(
                              AppLocalizations.of(context)
                                  .checkcompareotherpackagesalsotoupgradeformorepremiumfeatures,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: Colors.black),
                            ),

                            const SizedBox(height: kDefaultPadding / 2),

                            // Upgrade Button
                            Center(
                              child: PPCTextButton(
                                titleText:
                                    AppLocalizations.of(context).upgradebuynow,
                                onClick: () {
                                  debugPrint('Lets upgrade paid');
                                  Navigator.of(context)
                                      .pushNamed(AppRoutes().packages);
                                },
                                titleColor: Colors.white,
                                borderColor: appThemeMerunColor,
                                bgColor: appThemeMerunColor,
                              ),
                            ),
                            const SizedBox(height: kDefaultPadding / 2),
                          ],
                        ),
                      ),
                    ),
                    freeContent: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header
                            Container(
                              height: 50,
                              decoration: BoxDecoration(
                                // color: HexColor('FEA506'),
                                color: appThemeMerunColor,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  topRight: Radius.circular(16),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  AppLocalizations.of(context)
                                      .youarecurrentlyonfreeplan,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Upgrade title
                            Center(
                              child: Text(
                                AppLocalizations.of(context)
                                    .upgradetopaidmembership,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: appThemeMerunColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Description
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
                              child: Text(
                                AppLocalizations.of(context)
                                    .upgradetopaidmembershipforbetterfeaturesandbenefits,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.black87,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Upgrade Button
                            Center(
                              child: PPCTextButton(
                                titleText:
                                    AppLocalizations.of(context).upgradebuynow,
                                onClick: () {
                                  debugPrint('Lets upgrade paid');
                                  Navigator.of(context)
                                      .pushNamed(AppRoutes().packages);
                                },
                                titleColor: Colors.white,
                                borderColor: appThemeMerunColor,
                                bgColor: appThemeMerunColor,
                              ),
                            ),

                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    )),
            ],
          ),
        ),
      ),
    );
  }

  // Helper function to reduce repetition
  TableRow _buildTableRow(BuildContext context,
      {required String label, String? value, Widget? valueWidget}) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: Text(
            '$label:',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: appThemeMerunColor,
                  fontWeight: FontWeight.normal,
                ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: valueWidget ??
              Text(
                value ?? '',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
              ),
        ),
      ],
    );
  }
}

class MembershipDetailsCard extends StatefulWidget {
  final bool isPaidUser;
  final Widget paidContent;
  final Widget freeContent;

  const MembershipDetailsCard({
    super.key,
    required this.isPaidUser,
    required this.paidContent,
    required this.freeContent,
  });

  @override
  State<MembershipDetailsCard> createState() => _MembershipDetailsCardState();
}

class _MembershipDetailsCardState extends State<MembershipDetailsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.isPaidUser ? widget.paidContent : widget.freeContent,
      ),
    );
  }
}

class AddOnDetailsCard extends StatefulWidget {
  final List<AdOnInfo> addOns;

  const AddOnDetailsCard({super.key, required this.addOns});

  @override
  State<AddOnDetailsCard> createState() => _AddOnDetailsCardState();
}

class _AddOnDetailsCardState extends State<AddOnDetailsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.addOns.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text("No Add-On Details Found"),
        ),
      );
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Column(
          children: widget.addOns.map((addOn) {
            final details = addOn.addonDetails;
            return Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: appThemeMerunColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    child: Text(
                      details?.addonTitle ?? "Add-On",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // Content
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _DetailRow(
                          icon: Icons.star,
                          title: "Benefits:",
                          value: details?.addonDetails ?? '',
                        ),
                        const SizedBox(height: 12),
                        _DetailRow(
                          icon: Icons.currency_rupee,
                          title: "Amount:",
                          value: "₹${details?.addonAmount ?? 0}",
                        ),
                        const SizedBox(height: 12),
                        _DetailRow(
                          icon: Icons.access_time,
                          title: "Validity:",
                          value: details?.addonValidDesc ??
                              "Upto ${details?.addonValidUpto ?? 0} days",
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appThemeMerunColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 6,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        debugPrint(
                            "Upgrade or add more clicked for ${details?.addonTitle}");
                        Navigator.of(context).pushNamed(AppRoutes().packages);
                      },
                      child: const Text(
                        "Upgrade or Add More",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// Reusable row widget with icon
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.deepPurple, size: 16),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.normal,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}

class AnimatedMembershipCard extends StatefulWidget {
  final bool isPaidUser;
  final Widget paidContent;
  final Widget freeContent;

  const AnimatedMembershipCard({
    super.key,
    required this.isPaidUser,
    required this.paidContent,
    required this.freeContent,
  });

  @override
  State<AnimatedMembershipCard> createState() => _AnimatedMembershipCardState();
}

class _AnimatedMembershipCardState extends State<AnimatedMembershipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2), // starts slightly below
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.isPaidUser ? widget.paidContent : widget.freeContent,
      ),
    );
  }
}
