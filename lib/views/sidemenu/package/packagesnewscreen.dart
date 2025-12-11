import 'package:billDeskSDK/sdk.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/addonmodels.dart';
import 'package:pellipandiri/models/packagesresponsemodel.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriwidget.dart';
import 'package:pellipandiri/views/afterlogin/memberinformation/membersprofileviewscreen.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/sidemenu/package/packagebenfitsinfowidget.dart';
import 'package:pellipandiri/views/sidemenu/package/packageitem.dart';
import 'dart:convert';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/models/bdcreateorderresponsemodel.dart';

import 'package:quickalert/quickalert.dart';

class PackagesScreen extends StatefulWidget {
  final int packageIndexProvided;
  const PackagesScreen({super.key, this.packageIndexProvided = 0});

  @override
  State<PackagesScreen> createState() => _PackagesScreenState();
}

class _PackagesScreenState extends State<PackagesScreen>
    with TickerProviderStateMixin {
  List<PackageModel> allPackagesList = []; // Store all packages
  List<PackageModel> filteredPackagesList = []; // Store filtered packages
  final ApiService apiService = ApiService();
  int selectedPackageIndex = 0;
  bool isLoading = false;
  final GlobalKey virtualParichayaVedikaKey = GlobalKey();

  // Duration filter additions!
  final List<String> durationFilters = ['3 months', '6 months', '9 months'];
  String selectedDuration = '3 months';
  final int _selectedChipIndex = 0; // 0 for Offline, 1 for Virtual

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _shimmerController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState(); // Must call parent initState

    _initializeAnimations(); // Start your shimmer/fade animations

    // This runs AFTER the screen is fully built and visible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // THIS IS THE MOST IMPORTANT PART
      // We are reading the "selectedIndex" that was sent from EventsScreen
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

      // If someone sent {'selectedIndex': 3}, we get 3
      // If nothing was sent, fall back to default value (0)
      final int incomingIndex =
          args?['selectedIndex'] ?? widget.packageIndexProvided;

      debugPrint("Incoming tab index: $incomingIndex");
      // You will see "Incoming tab index: 3" when coming from Events → Add-on

      // Now we FORCE the correct tab to be selected
      setState(() {
        selectedPackageIndex =
            incomingIndex; // This decides which tab is highlighted

        // If user came for Add-on (index 3) or Parichayavedika (index 2)
        if (incomingIndex == 2 || incomingIndex == 3) {
          filteredPackagesList = [];
          // Clear regular packages → so Add-on screen appears
        }
        // If user came for Regular or Personalized packages
        else {
          if (allPackagesList.isEmpty) {
            getDataFromAPI(); // Load packages from server
          } else {
            _applyFilters(); // Show filtered packages
          }
        }
      });

      // Small animation when tab button is "pressed"
      _scaleController.forward().then((_) => _scaleController.reverse());
    });
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    _shimmerAnimation = Tween<double>(
      begin: -2.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  Future<void> getDataFromAPI() async {
    setState(() {
      isLoading = true;
    });

    var params = {
      "package_category": '1',
      "lang":
          (PPSingletonClass.instance.userLanguageCode == "en") ? "en" : "tel"
    };
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();

      // Fetch Regular Packages (packageCategory == 1)
      Future<Response> regularResponseFuture = apiService.post(
        ApiConstants.packagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      // Fetch Personalized Packages (packageCategory != 1)
      Future<Response> personalizedResponseFuture = apiService.post(
        ApiConstants.persPackagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      // Await both responses concurrently to improve performance
      final responses = await Future.wait([
        regularResponseFuture,
        personalizedResponseFuture,
      ]);

      final regularResponse = responses[0];
      final personalizedResponse = responses[1];

      // Decode and parse Regular Packages
      final regularPackagesResponse = PackagesResponseModel.fromJson(
        jsonDecode(utf8.decoder.convert(regularResponse.bodyBytes)),
      );

      // Decode and parse Personalized Packages
      final personalizedPackagesResponse = PackagesResponseModel.fromJson(
        jsonDecode(utf8.decoder.convert(personalizedResponse.bodyBytes)),
      );

      EasyLoading.dismiss();

      // Check both API statuses
      if (regularResponse.statusCode == 200 &&
          regularPackagesResponse.status == 1 &&
          personalizedResponse.statusCode == 200 &&
          personalizedPackagesResponse.status == 1) {
        // Store all packages with type identification
        List<PackageModel> combinedPackages = [];

        // Add regular packages with type identifier
        if (regularPackagesResponse.data != null) {
          for (var pkg in regularPackagesResponse.data!) {
            pkg.packageType = 'regular'; // Add type identifier
            combinedPackages.add(pkg);
          }
        }

        // Add personalized packages with type identifier
        if (personalizedPackagesResponse.data != null) {
          for (var pkg in personalizedPackagesResponse.data!) {
            pkg.packageType = 'personalized'; // Add type identifier
            combinedPackages.add(pkg);
          }
        }

        setState(() {
          allPackagesList = combinedPackages;
          isLoading = false;
        });

        // Apply initial filtering
        _applyFilters();

        _fadeController.reset();
        _slideController.reset();
        _fadeController.forward();
        _slideController.forward();

        // Debug print package plan durations for verification
        for (var pkg in allPackagesList) {
          debugPrint('Package "${pkg.packageName}" type: "${pkg.packageType}"');
          for (var plan in pkg.plans ?? []) {
            debugPrint(
                'Package "${pkg.packageName}" plan duration: "${plan.schemeValidDesc}"');
          }
        }
      } else {
        setState(() {
          isLoading = false;
        });

        // Combine error messages or pick from whichever response failed
        final firstErrorDetail = regularPackagesResponse.errorDetails?.first ??
            personalizedPackagesResponse.errorDetails?.first;
        EasyLoading.showError(
            firstErrorDetail?.errorDescription ?? "API Error");
      }
    } on AppException catch (error) {
      setState(() {
        isLoading = false;
      });
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  void _applyFilters() {
    if (allPackagesList.isEmpty) {
      setState(() {
        filteredPackagesList = [];
      });
      return;
    }

    List<PackageModel> filtered = [];

    // Filter by package type
    String targetPackageType = '';
    switch (selectedPackageIndex) {
      case 0: // Regular
        targetPackageType = 'regular';
        break;
      case 1: // Personalized
        targetPackageType = 'personalized';
        break;
      case 2: // Parichayavedika - special case
      case 3: // Add on - special case
        setState(() {
          filteredPackagesList = [];
        });
        return;
    }

    // Filter packages by type
    List<PackageModel> typeFilteredPackages = allPackagesList
        .where((pkg) => pkg.packageType == targetPackageType)
        .toList();

    // For each package, filter plans by duration and create new package objects
    for (var package in typeFilteredPackages) {
      List<Plan> filteredPlans = (package.plans ?? [])
          .where((plan) =>
              plan.schemeValidDesc != null &&
              _matchesDuration(plan.schemeValidDesc!, selectedDuration))
          .toList();

      if (filteredPlans.isNotEmpty) {
        // Create a new package with filtered plans
        PackageModel filteredPackage = PackageModel(
          packageId: package.packageId,
          packageName: package.packageName,
          plans: filteredPlans,
        );
        filtered.add(filteredPackage);
      }
    }

    setState(() {
      filteredPackagesList = filtered;
    });

    debugPrint(
        'Applied filters - Package Type: $targetPackageType, Duration: $selectedDuration');
    debugPrint('Filtered packages count: ${filteredPackagesList.length}');
    for (var pkg in filteredPackagesList) {
      debugPrint(
          'Filtered package: ${pkg.packageName} with ${pkg.plans?.length} plans');
    }
  }

  bool _matchesDuration(String planDuration, String selectedDuration) {
    // Normalize strings for comparison
    String normalizedPlan = planDuration.toLowerCase().trim();
    String normalizedSelected = selectedDuration.toLowerCase().trim();

    // Extract numbers from both strings
    RegExp numberRegex = RegExp(r'\d+');
    String? planNumber = numberRegex.firstMatch(normalizedPlan)?.group(0);
    String? selectedNumber =
        numberRegex.firstMatch(normalizedSelected)?.group(0);

    if (planNumber != null && selectedNumber != null) {
      return planNumber == selectedNumber;
    }

    // Fallback to contains check
    return normalizedPlan.contains(normalizedSelected) ||
        normalizedSelected.contains(normalizedPlan);
  }

  void selectPackage(int index) {
    _scaleController.forward().then((_) {
      _scaleController.reverse();
    });

    setState(() {
      selectedPackageIndex = index;
    });

    if (index == 2 || index == 3) {
      // Special cases - no API call needed
      setState(() {
        filteredPackagesList = [];
      });
    } else {
      // Apply filters with new selection
      if (allPackagesList.isNotEmpty) {
        _applyFilters();
      } else {
        // If no data loaded yet, fetch it
        getDataFromAPI();
      }
    }
  }

  void selectDuration(String duration) {
    setState(() {
      selectedDuration = duration;
    });

    // Apply filters with new duration
    if (allPackagesList.isNotEmpty) {
      _applyFilters();
    }
  }

  Widget _buildShimmerEffect({required Widget child}) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: [
                Colors.transparent,
                Colors.white.withValues(alpha: .3),
                Colors.transparent,
              ],
              stops: const [0.0, 0.5, 1.0],
              begin: Alignment(_shimmerAnimation.value, 0),
              end: Alignment(_shimmerAnimation.value + 1, 0),
            ).createShader(bounds);
          },
          child: child,
        );
      },
      child: child,
    );
  }

  Widget _buildDurationSelector() {
    // Only show for reg/person. Not for Parichayavedika (2) or Add On (3)
    if (selectedPackageIndex == 1 ||
        selectedPackageIndex == 2 ||
        selectedPackageIndex == 3) {
      return const SizedBox.shrink();
    }
    // List<String> filteredDurations = (selectedPackageIndex == 1)
    //     ? ['3 Months'] // force show only "3 Months"
    //     : durationFilters;
    List<String> filteredDurations = durationFilters;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              AppLocalizations.of(context).selectDuration,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: appThemeMerunColor,
              ),
            ),
          ),
          Row(
            children: filteredDurations.map((duration) {
              final isSelected = selectedDuration == duration;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GestureDetector(
                    onTap: () => selectDuration(duration),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? LinearGradient(
                                colors: [
                                  appThemeMerunColor,
                                  appThemeMerunColor.withValues(alpha: .8),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? appThemeMerunColor
                              : Colors.grey.withValues(alpha: .3),
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color:
                                      appThemeMerunColor.withValues(alpha: .3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Text(
                        duration,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.white : appThemeMerunColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            appThemeMerunColor.withValues(alpha: .1),
            appThemeYellowBgColor.withValues(alpha: .1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildSelectorButton(
            title: AppLocalizations.of(context).regular,
            index: 0,
            icon: Icons.star_outline,
          ),
          _buildSelectorButton(
            title: AppLocalizations.of(context).personalised,
            index: 1,
            icon: Icons.person_outline,
          ),
          // _buildSelectorButton(
          //   title: AppLocalizations.of(context).parichayavedika,
          //   index: 2,
          //   icon: Icons.groups_outlined,
          // ),
          _buildSelectorButton(
            title: AppLocalizations.of(context).addOn,
            index: 3,
            icon: Icons.add_circle_outline,
          ),
        ],
      ),
    );
  }

  Widget _buildSelectorButton({
    required String title,
    required int index,
    required IconData icon,
  }) {
    final isSelected = selectedPackageIndex == index;

    return Expanded(
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: isSelected ? _scaleAnimation.value : 1.0,
            child: GestureDetector(
              onTap: () => selectPackage(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: [
                            appThemeMerunColor,
                            appThemeMerunColor.withValues(alpha: .8),
                          ],
                        )
                      : null,
                  color: isSelected ? null : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: appThemeMerunColor.withValues(alpha: .3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      color: isSelected ? Colors.white : appThemeMerunColor,
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected ? Colors.white : appThemeMerunColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return Column(
      children: List.generate(3, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
          ),
          child: _buildShimmerEffect(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        );
      }),
    );
  }

  // Add-On UI (kept as in your version)

  Widget _buildAddOnPackages({
    required String title,
    required String description,
    required String note,
    required List<Map<String, String>> plans,
    required List<AddOnModel> addons, // ✅ Accept addons
    bool autoscrolltopvp = false,
  }) {
    String? selectedPlan;
    final bool isVirtualPV = title.toLowerCase().contains("virtual") ||
        title.toLowerCase().contains("parichaya") ||
        title.toLowerCase().contains("vedika");

    return StatefulBuilder(
      builder: (context, setState) {
// Auto-scroll when this card is built and flag is true
        if (autoscrolltopvp && isVirtualPV) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Scrollable.ensureVisible(
              virtualParichayaVedikaKey.currentContext!,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              alignment: 0.05,
            );
          });
        }

        return Container(
          // Attach key here
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[300]!, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(14),
                    topRight: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isVirtualPV)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: appThemeYellowBgColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "RECOMMENDED",
                          style: TextStyle(
                            color: appThemeMerunColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        note,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              // Plans section
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: plans.map((plan) {
                    final isSelected = selectedPlan == plan['price'];
                    return _buildPlanRow(
                      duration: plan['duration']!,
                      price: plan['price']!,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          if (selectedPlan == plan['price']) {
                            // 👉 If already selected, deselect it
                            selectedPlan = null;
                            debugPrint('Deselected Plan for $title');
                          } else {
                            // 👉 Otherwise, select it
                            selectedPlan = plan['price'];
                            debugPrint(
                                'Selected Plan for $title: ${plan['price']}');
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

              // Buy Now Button
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: selectedPlan == null
                        ? null
                        : () {
                            final memberStatus = PPSingletonClass
                                    .instance.loggedInUser?.memberStatus ??
                                '0';

                            if (!canBuyAddon(title, memberStatus)) return;

                            // ✅ If allowed, continue with purchase
                            final selectedPrice = selectedPlan!
                                .replaceAll('Rs.', '')
                                .replaceAll('/-', '')
                                .trim();
                            final amount =
                                double.tryParse(selectedPrice) ?? 0.0;

                            final selectedAddon = addons.firstWhere(
                              (addon) =>
                                  'Rs.${addon.amount?.toStringAsFixed(0)}/-' ==
                                  selectedPlan,
                              orElse: () => addons.first,
                            );

                            _purchaseAddOn(selectedAddon);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appThemeMerunColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      'Buy Now',
                      style: TextStyle(
                        color: appThemeYellowBgColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  bool canBuyAddon(String title, String memberStatus) {
    final isFreeUser = memberStatus == '0';
    final isVip = memberStatus == '883' || memberStatus == '139';

    switch (title) {
      case 'Profile Highlighter':
        if (isVip && memberStatus == '883') {
          EasyLoading.showToast('This add-on is not available for VIP Members');
          return false;
        }
        return true;

      case 'Featured Profile':
        if (isVip) {
          EasyLoading.showToast('This add-on is not available for VIP Members');
          return false;
        }
        // you may check here if user’s base package is Pasupu Parani or Kalyana Thilakam
        return true;

      case 'Personal Assistance':
        if (isVip) {
          EasyLoading.showToast('This add-on is not available for VIP Members');
          return false;
        } else if (isFreeUser) {
          EasyLoading.showToast('Free users cannot buy this add-on');
          return false;
        }
        // also check base package like above
        return true;

      case 'Virtual Parichaya Vedika':
        // Allowed for everyone
        return true;

      default:
        return false;
    }
  }

  // Purchase Add-On using BillDesk
  Future<void> _purchaseAddOn(AddOnModel addOn) async {
    try {
      final registeredId =
          await SecureStorageService().getValueForKey(registrationIdKey);
      if (registeredId.isEmpty) {
        Navigator.of(context).pushNamed(AppRoutes().login);
        return;
      }

      // Check if user is verified
      if (PPSingletonClass.instance.loggedInUser?.isIdProofVerified != 'Y') {
        showConfirmationAlertDialog(
          context,
          () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  const EditProfileScreen(firstIndex: 3),
            ),
          ),
          AppLocalizations.of(context)
              .profileshouldbeverifiedtopurchaseapackage,
          AppLocalizations.of(context).okcontinue,
          '',
        );
        return;
      }

      final double? originalAmount = addOn.amount;
      final double? finalAmount = originalAmount; // No discounts for add-ons

      // Call BillDesk payment with add-on details
      await letsCreateOrderWithBillDesk(
        packageId: addOn.id.toString(),
        packagecategory: 'addon', // Specify this is an add-on
        payableamt: getFormattedAmountForBillDesk(
            calculateTotalWithGST(finalAmount ?? 0)),
        orgamt: getFormattedAmountForBillDesk(finalAmount ?? 0),
        packageValidInDays: addOn.validDesc ?? '${addOn.validUpto} Days',
        addonId: addOn.id.toString(),
        addonAmount: getFormattedAmountForBillDesk(finalAmount ?? 0),
        totalamount: getFormattedAmountForBillDesk(
            calculateTotalWithGST(finalAmount ?? 0)),
      );
    } catch (e) {
      debugPrint('Error purchasing add-on: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  // Calculate total with GST (18%)
  double calculateTotalWithGST(double amount) {
    return amount * 1.18; // Add 18% GST
  }

  // Format amount for BillDesk (2 decimal places)
  String getFormattedAmountForBillDesk(double amount) {
    String formattedAmount = amount.toStringAsFixed(2);
    if (formattedAmount.split('.')[1].isEmpty) {
      formattedAmount += '.00';
    } else if (formattedAmount.split('.')[1].length == 1) {
      formattedAmount += '0';
    }
    debugPrint('Formatted amount for BillDesk: $formattedAmount');
    return formattedAmount;
  }

  // Create order with BillDesk
  Future<void> letsCreateOrderWithBillDesk({
    required String packageId,
    required String packagecategory,
    required String payableamt,
    required String orgamt,
    required String packageValidInDays,
    required String addonId,
    required String addonAmount,
    required String totalamount,
  }) async {
    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();

      debugPrint(
          'Profile Id  ${PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.profileid}');
      debugPrint(
          'registerId  ${PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.regid}');
      debugPrint('name  ${PPSingletonClass.instance.loggedInUser?.name}');
      debugPrint('email  ${PPSingletonClass.instance.loggedInUser?.email}');
      debugPrint(
          'create BD order => id:$packageId category:$packagecategory payable:$payableamt org:$orgamt addonId:$addonId addonAmount:$addonAmount totalamount:$totalamount');

      Response baseResponse = await apiService.getBillDeskAuthToken(
        packageId: packageId,
        packagecategory: packagecategory,
        payableamt: payableamt,
        orgamt: orgamt,
        emailId:
            PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.email ??
                '',
        userProfileId: PPSingletonClass
                .instance.afterLoginHomeData?.basicInfo?.profileid ??
            '',
        userRegisterId:
            PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.regid ??
                '',
        userName:
            PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.name ?? '',
        packageValidInDays: packageValidInDays,
        addonId: addonId,
        addonAmount: addonAmount,
        totalamount: totalamount,
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      debugPrint('BD API Response  $responseBody');
      EasyLoading.dismiss();

      if (baseResponse.statusCode == 200) {
        BDCreateOrderResponseModel successResponse =
            BDCreateOrderResponseModel.fromJson(
          jsonDecode(responseBody),
        );
        debugPrint('Success Response  $successResponse');
        EasyLoading.dismiss();
        openBillDeskSDK(successResponse);
      } else {
        EasyLoading.dismiss();
        debugPrint('Error Response  $responseBody');
        EasyLoading.showError(responseBody);
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  // Open BillDesk SDK

  void openBillDeskSDK(BDCreateOrderResponseModel billDeskResponse) async {
    debugPrint('openBillDeskSDK');

    final flowConfigMap = {
      "merchantId": billDeskResponse.mercid,
      "bdOrderId": billDeskResponse.bdorderid,
      "authToken": billDeskResponse.links[1].headers?.authorization,
      "childWindow": true,
      "retryCount": 0,
      "prefs": {
        "payment_categories": [
          "card",
          "emi",
          "nb",
          "upi",
          "wallets",
          "qr",
          "gpay"
        ],
      },
      "netBanking": {
        "showPopularBanks": "Y",
        "popularBanks": [
          "Kotak Bank",
          "AXIS Bank [Retail]",
          "HDFC Bank [Retail]",
          "ICICI Bank [Retail]",
          "State Bank of India",
        ]
      }
    };

    final sdkConfigMap = {
      "flowConfig": flowConfigMap,
      "flowType": "payments",
      "merchantLogo": ApiConstants.merchantLogo,
    };

    final responseHandler = ResponseHandler()
      ..onTransactionResponseCallback = (txnInfo) {
        debugPrint(
            'Transaction response received: $txnInfo ${txnInfo.txnInfoMap["orderId"]}');
        final txnInfoResponse = TxnInfoMapModel.fromJson(txnInfo.txnInfoMap);

        if (txnInfoResponse.isCancelledByUser) {
          QuickAlert.show(
            context: context,
            type: QuickAlertType.error,
            title: 'Oops...',
            text: 'Transaction is cancelled by user',
          );
        } else {
          getTransactionStatusAPI(txnInfoResponse.orderId);
        }
      }
      ..onErrorCallback = (sdkError) {
        debugPrint('Error occurred: $sdkError ${sdkError.msg}');
        EasyLoading.showError(
          'Sorry, something went wrong \n ${sdkError.SDK_ERROR} \n ${sdkError.msg}',
        );
      };

    final sdkConfig = SdkConfig(
      sdkConfigJson: SdkConfiguration.fromJson(sdkConfigMap),
      responseHandler: responseHandler,
      isDevModeAllowed: true,
      isJailBreakAllowed: true,
      isUATEnv: false,
    );

    SDKWebView.openSDKWebView(sdkConfig);
  }

  Future<void> getTransactionStatusAPI(String orderId) async {
    var params = {
      "reg_id":
          PPSingletonClass.instance.afterLoginHomeData?.basicInfo?.regid ?? '',
      "orderid": orderId,
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      EasyLoading.show();
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getTrasactionStatus,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      TransactionStatusResponseModel successResponse =
          TransactionStatusResponseModel.fromJson(
        jsonDecode(responseBody),
      );

      EasyLoading.dismiss();

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        if (successResponse.transactionData.status == "success") {
          QuickAlert.show(
            context: context,
            type: QuickAlertType.success,
            text: 'Transaction Completed Successfully!',
          );
        } else {
          EasyLoading.showError(successResponse.message);
        }
      } else {
        EasyLoading.showError(successResponse.message);
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
    }
  }

  Widget _buildPlanRow({
    required String duration,
    required String price,
    VoidCallback? onTap,
    bool isSelected = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            // Checkbox
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isSelected ? Colors.deepOrange : Colors.white,
                border: Border.all(
                    color: isSelected ? Colors.deepOrange : Colors.grey[400]!,
                    width: 2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),

            // Duration and Price
            Expanded(
              child: Text(
                '$duration - $price',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.deepOrange : Colors.black87,
                ),
              ),
            ),

            // Tooltip icon
            // Container(
            //   width: 20,
            //   height: 20,
            //   decoration: BoxDecoration(
            //     border: Border.all(color: Colors.grey[400]!, width: 2),
            //     borderRadius: BorderRadius.circular(4),
            //   ),
            //   child: Icon(
            //     Icons.info_outline,
            //     size: 14,
            //     color: Colors.grey[600],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Future<List<AddOnModel>> fetchAddOns() async {
    final response = await http.post(
      Uri.parse(
          'https://www.eenadupellipandiri.net/eppservices/api_app/getAddonsDet'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "type": '',
        "Authkey": '',
        "params": {},
      }),
    );

    if (response.statusCode != 200) throw Exception('Failed to fetch add-ons');

    final data = json.decode(response.body);

    if (data['status'] != 1) {
      throw Exception(
          data['errorDetails']?[0]?['errorDescription'] ?? 'API Error');
    }

    return (data['data'] as List).map((item) {
      return AddOnModel(
        id: int.parse(item['addon_id']),
        title: item['addon_title'],
        details: item['addon_details'],
        amount: double.parse(item['addon_amount'].toString()),
        validUpto: item['addon_valid_upto'].toString(),
        validDesc: item['addon_valid_desc'],
      );
    }).toList();
  }

  Widget _buildPackageContent() {
    // Check if user came to buy Virtual Parichaya Vedika
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final bool shouldAutoScroll = (args?['selectedIndex'] == 3);
    if (isLoading) {
      return _buildLoadingShimmer();
    }

    if (selectedPackageIndex == 3) {
      return FutureBuilder<List<AddOnModel>>(
        future: fetchAddOns(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No Add-Ons Available'));
          }

          // Group add-ons by title
          final grouped = <String, List<AddOnModel>>{};
          for (var addon in snapshot.data!) {
            grouped.putIfAbsent(addon.title ?? '', () => []).add(addon);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: grouped.entries.map((entry) {
                final title = entry.key;
                final addons = entry.value;
                // Detect Virtual Parichaya Vedika
                final bool isVirtualPV =
                    title.toLowerCase().contains("virtual") ||
                        title.toLowerCase().contains("parichaya");

                // Prepare plans list
                final plans = addons.map((addon) {
                  return {
                    'duration': addon.validDesc ?? '${addon.validUpto} Days',
                    'price': 'Rs.${addon.amount?.toStringAsFixed(0)}/-',
                  };
                }).toList();
// Auto-scroll only once when needed
                if (shouldAutoScroll && isVirtualPV) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Scrollable.ensureVisible(
                      virtualParichayaVedikaKey.currentContext!,
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeInOut,
                      alignment: 0.1,
                    );
                  });
                }
                return Column(
                  key: isVirtualPV ? virtualParichayaVedikaKey : null,
                  children: [
                    Container(
                      child: _buildAddOnPackages(
                        title: title,
                        description: addons.first.details,
                        note: 'Note: Applicable add-on',
                        plans: plans,
                        addons: addons,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }).toList(),
            ),
          );
        },
      );
    }

    if (filteredPackagesList.isEmpty) {
      return _buildNoPackagesFound();
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filteredPackagesList.length + 2,
          itemBuilder: (context, index) {
            if (index == filteredPackagesList.length + 1) {
              return Column(
                children: [
                  const SizedBox(height: 20),
                  complemenmtaryGift(context),
                  const SizedBox(height: 20),
                  _buildComparePackagesButton(),
                  const SizedBox(height: 20),
                  _buildJoinFamilyBanner(),
                  const SizedBox(height: 20),
                ],
              );
            } else if (index == filteredPackagesList.length) {
              return Column(
                children: [
                  const SizedBox(height: 20),
                  _buildGSTNote(),
                  const SizedBox(height: 20),
                  if (selectedPackageIndex == 0)
                    const BenefitsofBuyingRegularMembershipPackageWidegt(),
                  if (selectedPackageIndex == 1)
                    const BenefitsofBuyingPersonalizedMembershipPackageWidegt(),
                ],
              );
            } else {
              return _buildPackageSection(index);
            }
          },
        ),
      ),
    );
  }

  Widget _buildNoPackagesFound() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.withValues(alpha: .1),
            Colors.red.withValues(alpha: .1),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withValues(alpha: .3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.orange.withValues(alpha: .2),
                  Colors.red.withValues(alpha: .2),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.search_off,
              size: 48,
              color: Colors.orange[700],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'No packages found',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.orange[700],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'No ${selectedPackageIndex == 0 ? 'regular' : 'personalized'} packages available for $selectedDuration duration.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              // Try different duration
              String nextDuration = selectedDuration == '3 months'
                  ? '6 months'
                  : selectedDuration == '6 months'
                      ? '9 months'
                      : '3 months';
              selectDuration(nextDuration);
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Try Different Duration'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange[700],
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageSection(int index) {
    final package = filteredPackagesList[index];
    final plans = package.plans ?? [];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  appThemeMerunColor,
                  appThemeMerunColor.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: appThemeYellowBgColor.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: appThemeMerunColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.workspace_premium,
                    color: appThemeYellowBgColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    package.packageName ?? '',
                    style: TextStyle(
                      color: appThemeYellowBgColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                selectedPackageIndex == 1
                    ? SizedBox()
                    : Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          selectedDuration,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 410,
            child: plans.length == 1
                ? PackageItem(packagePlan: plans[0])
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: plans.length,
                    itemBuilder: (context, lindex) =>
                        PackageItem(packagePlan: plans[lindex]),
                  ),
          ),
        ],
      ),
    );
  }

  // Widget _buildComingSoon() {
  //   return Container(
  //     margin: const EdgeInsets.all(20),
  //     padding: const EdgeInsets.all(40),
  //     decoration: BoxDecoration(
  //       gradient: LinearGradient(
  //         colors: [
  //           appThemeMerunColor.withValues(alpha: .1),
  //           appThemeYellowBgColor.withValues(alpha: .1),
  //         ],
  //       ),
  //       borderRadius: BorderRadius.circular(20),
  //       border: Border.all(color: appThemeYellowBgColor.withValues(alpha: .3)),
  //     ),
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         Container(
  //           padding: const EdgeInsets.all(20),
  //           decoration: BoxDecoration(
  //             gradient: LinearGradient(
  //               colors: [
  //                 appThemeMerunColor.withValues(alpha: .1),
  //                 appThemeYellowBgColor.withValues(alpha: .1),
  //               ],
  //             ),
  //             shape: BoxShape.circle,
  //           ),
  //           child: Icon(
  //             Icons.access_time,
  //             size: 48,
  //             color: appThemeMerunColor,
  //           ),
  //         ),
  //         const SizedBox(height: 20),
  //         Text(
  //           AppLocalizations.of(context).comingsoon,
  //           style: TextStyle(
  //             fontSize: 24,
  //             fontWeight: FontWeight.bold,
  //             color: appThemeMerunColor,
  //           ),
  //         ),
  //         const SizedBox(height: 30),
  //         _buildComparePackagesButton(),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildGSTNote() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: .3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.red,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppLocalizations.of(context).gstnote,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparePackagesButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            appThemeMerunColor,
            appThemeMerunColor.withValues(alpha: .8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: appThemeMerunColor.withValues(alpha: .4),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: () {
            debugPrint('Compare Packages tapped');
            Navigator.of(context).pushNamed(AppRoutes().comparePackages);
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sync_alt_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context).comparepackages,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJoinFamilyBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: joinyTheFamilyBanner(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Currently selected tab: $selectedPackageIndex"); // ← Add this
    return Scaffold(
      appBar: PellipandiriAppBar(),
      body: Stack(
        children: [
          Column(
            children: [
              _buildPackageSelector(),
              _buildDurationSelector(), // Duration filter
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildPackageContent(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Extension to add packageType to PackageModel
extension PackageModelExtension on PackageModel {
  String? get packageType => _packageType;
  set packageType(String? value) => _packageType = value;

  static final Map<PackageModel, String?> _packageTypes = {};
  String? get _packageType => _packageTypes[this];
  set _packageType(String? value) => _packageTypes[this] = value;
}
