import 'dart:convert';
import 'dart:io';
import 'package:billDeskSDK/sdk.dart';
import 'package:pellipandiri/models/addonmodels.dart';
import 'package:pellipandiri/models/bdcreateorderresponsemodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:http/http.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/discountmodelforpacakges.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';
import 'package:pellipandiri/models/packagesresponsemodel.dart';
import 'package:pellipandiri/models/parsecontactresponsemodel.dart';
import 'package:pellipandiri/models/uploadimageresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';
import 'package:pellipandiri/services/appsingletonclass.dart';
import 'package:pellipandiri/services/securestorageservice.dart';
import 'package:pellipandiri/constants/approutes.dart';
import 'package:pellipandiri/utils/servertime.dart';
import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
import 'package:pellipandiri/l10n/app_localizations.dart';
import 'package:pellipandiri/views/afterlogin/home/afterloginhomepage.dart';
import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';
import 'package:pellipandiri/views/sidemenu/package/discountcoupon.dart';
import 'package:pellipandiri/web_view_pay.dart';
import 'package:quickalert/quickalert.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart' as goto;
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:pellipandiri/services/inapppurchaseservice.dart';

class PackageItem extends StatefulWidget {
  final Plan packagePlan;

  const PackageItem({
    super.key,
    required this.packagePlan,
  });

  @override
  State<PackageItem> createState() => _PackageItemState();
}

class _PackageItemState extends State<PackageItem>
    with TickerProviderStateMixin {
  // Existing variables
  List<UploadImagesData> uploadedIDProofsList = [];
  late InAppPurchaseService purchaseService;
  bool _isStoreAvailable = false;
  String traceID = getRandomString();
  String timeStamp = DateTime.now().millisecondsSinceEpoch.toString();

  // Discount related variables
  DiscountOffer? selectedDiscount;
  ServerTimeResponse? serverTimeResponse;
  bool isLoadingServerTime = false;
  bool isPurchasing = false;

  // Add-On selection (from popup flow)
  AddOnModel? selectedAddOn;

  // Animation controllers
  late AnimationController _scaleController;
  late AnimationController _shimmerController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    debugPrint('Package Item widget');
    _initializeServerTime();
  }

  void _initializeAnimations() {
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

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
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  Future<void> _initializeServerTime() async {
    setState(() {
      isLoadingServerTime = true;
    });

    try {
      final serverTime = await ServerTimeService.getServerTime();
      final response = ServerTimeResponse.fromServerTime(serverTime);

      setState(() {
        serverTimeResponse = response;
        isLoadingServerTime = false;
      });

      debugPrint('Server time initialized: ${response.serverTime}');
      debugPrint('Discount active: ${response.isDiscountActive}');
      debugPrint('Message: ${response.message}');
    } catch (e) {
      debugPrint('Error initializing server time: $e');
      setState(() {
        isLoadingServerTime = false;
      });
    }
  }

  // Check discount availability using server time
  Future<ServerTimeResponse> checkDiscountAvailability() async {
    try {
      final serverTime = await ServerTimeService.refreshServerTime();
      final response = ServerTimeResponse.fromServerTime(serverTime);

      setState(() {
        serverTimeResponse = response;
      });

      return response;
    } catch (e) {
      debugPrint('Error checking discount availability: $e');
      final localTime = DateTime.now();
      return ServerTimeResponse.fromServerTime(localTime);
    }
  }

  double calculateDiscountedAmount(
      double originalAmount, int discountPercentage) {
    double discountedAmount =
        originalAmount - (originalAmount * discountPercentage / 100);
    int factor = 100;
    return (discountedAmount * factor).truncateToDouble() / factor;
  }

  // Popup with two choices: Buy Package or Add-On
  Future<void> _showPurchaseOptions() async {
    _scaleController.forward().then((_) => _scaleController.reverse());

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose an option',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: appThemeMerunColor,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: Text(AppLocalizations.of(context).buynow),
                  subtitle: const Text('Proceed with package payment'),
                  onTap: () async {
                    Navigator.of(ctx).pop();
                    if (Platform.isAndroid) {
                      await _handleBuyNowClick();
                    } else {
                      // await _handleIOSPurchase();
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.add_circle_outline),
                  title: const Text('Add-On'),
                  subtitle: const Text('Select an add-on and pay via BillDesk'),
                  onTap: () async {
                    print(widget.packagePlan.scId);
                    Navigator.of(ctx).pop();
                    await _showAddOnSelector(widget.packagePlan.scId ?? '');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCouponInputDialogWithCoupon(DiscountData coupon,
      {double? addonAmount, AddOnModel? addOn}) {
    // 👈 ADD AddOnModel parameter
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => CouponInputDialog(
        packagePlan: widget.packagePlan,
        coupon: coupon,
        addonAmount: addonAmount,
        onDiscountSelected: (discount) {
          setState(() {
            selectedDiscount = discount;
          });
          // 👈 CHANGE: Call the appropriate proceed function
          if (addOn != null) {
            _proceedWithAddOnPurchase(addOn);
          } else {
            _proceedWithPurchase();
          }
        },
        onNoDiscount: () {
          setState(() {
            selectedDiscount = null;
          });
          // 👈 CHANGE: Call the appropriate proceed function
          if (addOn != null) {
            _proceedWithAddOnPurchase(addOn);
          } else {
            _proceedWithPurchase();
          }
        },
      ),
    );
  }

  Future<void> _handlePackageWithAddOn(AddOnModel addOn) async {
    if (isPurchasing) return;

    setState(() {
      isPurchasing = true;
      selectedAddOn = addOn;
    });

    try {
      final registeredId =
          (await SecureStorageService().getValueForKey(registrationIdKey)) ??
              '';
      if (registeredId.isEmpty) {
        Navigator.of(context).pushNamed(AppRoutes().login);
        return;
      }

      if (PPSingletonClass.instance.loggedInUser?.isIdProofVerified != 'Y') {
        showConfirmationAlertDialog(
          context,
          () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => const EditProfileScreen(firstIndex: 3),
            ),
          ),
          AppLocalizations.of(context)
              .profileshouldbeverifiedtopurchaseapackage,
          AppLocalizations.of(context).okcontinue,
          '',
        );
        return;
      }

      final coupon = await _getActiveCouponForCurrentPackage();
      if (coupon != null) {
        _showCouponInputDialogWithCoupon(
          coupon,
          addonAmount: addOn.amount ?? 0.0,
          addOn: addOn,
        );
      } else {
        selectedDiscount = null;
        await _proceedWithAddOnPurchase(addOn);
      }
    } catch (e, s) {
      debugPrint('❌ Error in _handlePackageWithAddOn: $e\n$s');
      EasyLoading.showError('Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => isPurchasing = false);
    }
  }

  Future<void> _proceedWithAddOnPurchase(AddOnModel addOn) async {
    try {
      String beforeMemberStatus =
          PPSingletonClass.instance.loggedInUser!.memberStatus.toString();
      int memberStatus = int.parse(beforeMemberStatus);

      // Check if user is already a member, if yes, call parseContact first
      if (memberStatus > 0) {
        // Call parseContact before proceeding with purchase
        Map<String, dynamic> parseContactResult = await checkParseContactss();
        if (!parseContactResult['success']) {
          // If parseContact fails, show error from API and return
          EasyLoading.showError(parseContactResult['message']);
          return;
        }
      }

      // Get package amount
      double packageAmount =
          double.tryParse(widget.packagePlan.schemeAmount ?? '0') ?? 0.0;
      double finalPackageAmount = packageAmount;

      print('Initial package amount -> $finalPackageAmount');

      // If user is already a member, package amount should be 0
      if (memberStatus > 0) {
        finalPackageAmount = 0;
      }

      // Get add-on amount
      final double addonAmount = addOn.amount ?? 0;

      // Calculate combined amount BEFORE discount (e.g., 1800 + 999 = 2799)
      final double combinedAmountBeforeDiscount =
          finalPackageAmount + addonAmount;

      debugPrint('Package amount: ₹$finalPackageAmount');
      debugPrint('Add-on amount: ₹$addonAmount');
      debugPrint(
          'Combined amount (before discount): ₹$combinedAmountBeforeDiscount');

      // Apply discount to the COMBINED amount if selected
      double discountedCombinedAmount = combinedAmountBeforeDiscount;

      if (selectedDiscount != null) {
        // Apply discount percentage to combined amount (e.g., 2799 - 17% = 2323.17)
        discountedCombinedAmount = calculateDiscountedAmount(
          combinedAmountBeforeDiscount,
          selectedDiscount!.discountPercentage,
        );

        debugPrint(
            'Discount applied: ${selectedDiscount!.discountPercentage}% off');
        debugPrint('Original combined amount: ₹$combinedAmountBeforeDiscount');
        debugPrint('Discounted combined amount: ₹$discountedCombinedAmount');
      }

      // Calculate GST on the discounted combined amount (e.g., 2323.17 + 18% GST = 2741.34)
      final double finalAmountWithGST =
          calculateTotalWithGST(discountedCombinedAmount);

      debugPrint('Final amount with 18% GST: ₹$finalAmountWithGST');

      // If user is not a member, proceed with location check and then payment
      if (memberStatus <= 0) {
        String registeredId =
            await SecureStorageService().getValueForKey(registrationIdKey);
        String result = await getLocationData(context, registeredId);
        if (result != "1") {
          return;
        }
      }

      // Send to BillDesk with package ID, add-on ID, and amounts
      await letsCreateOrderWithBillDesk(
          packageId: widget.packagePlan.scId ?? '',
          packagecategory: '1', // Using '1' for regular package with add-on
          orgamt: getFormattedAmountForBillDesk(
              finalPackageAmount), // Original package amount
          payableamt: getFormattedAmountForBillDesk(
              finalAmountWithGST), // Final amount with GST
          packageValidInDays: widget.packagePlan.schemeValidDesc ?? '',
          addonId: addOn.id.toString(), // Add-on ID
          addonAmount: getFormattedAmountForBillDesk(
              addonAmount), // Original add-on amount
          totalamount: getFormattedAmountForBillDesk(
              finalAmountWithGST)); // Total amount with discount and GST
    } catch (e) {
      debugPrint('Error in _proceedWithAddOnPurchase: $e');
      EasyLoading.showError('Payment processing failed. Please try again.');
    }
  }

  double calculateTotalWithGST(double amount) {
    // Assuming GST rate is 18%
    const gstRate = 0.18;
    return amount + (amount * gstRate);
  }

  String getFormattedAmountForBillDesk(double amount) {
    return amount.toStringAsFixed(2);
  }

  void showConfirmationAlertDialog(BuildContext context, VoidCallback onConfirm,
      String message, String confirmText, String cancelText) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(''),
        content: Text(message),
        actions: [
          if (cancelText.isNotEmpty)
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(cancelText),
            ),
          TextButton(
            onPressed: onConfirm,
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  // Add-On selector bottom sheet
  Future<void> _showAddOnSelector(String prototype) async {
    AddOnModel? picked;
    print(picked);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Container(
            height: MediaQuery.of(ctx).size.height * 0.75,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              gradient: LinearGradient(
                colors: [Colors.white, Colors.grey.shade100],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 20,
                  offset: Offset(0, -8),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 8),
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                Text(
                  'Select an Add-On',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: appThemeMerunColor,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: FutureBuilder<List<AddOnModel>>(
                    future: _fetchAddOns(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            'Something went wrong:\n${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      }
                      final addOns = snapshot.data ?? <AddOnModel>[];
                      if (addOns.isEmpty) {
                        return const Center(
                          child: Text(
                            'No Add-Ons Available',
                            style: TextStyle(fontSize: 16),
                          ),
                        );
                      }

                      return StatefulBuilder(
                        builder: (context, setSheetState) {
                          return Column(
                            children: [
                              Expanded(
                                child: ListView.separated(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  itemCount: addOns.length,
                                  separatorBuilder: (_, __) => Divider(
                                    color: Colors.grey.shade300,
                                    thickness: 1,
                                    height: 18,
                                  ),
                                  itemBuilder: (context, index) {
                                    final a = addOns[index];
                                    final isSelected = picked?.id == a.id;
                                    print(isSelected);

                                    return Material(
                                      borderRadius: BorderRadius.circular(15),
                                      color: isSelected
                                          ? appThemeMerunColor.withOpacity(0.1)
                                          : Colors.white,
                                      child: ListTile(
                                        onTap: () {
                                          if ((prototype == '139') &&
                                              (a.title == 'Featured Profile' ||
                                                  a.title ==
                                                      'Personal Assistance')) {
                                            EasyLoading.showToast(
                                              'You already have this feature in the selected package',
                                            );
                                          } else if ((prototype == '883') &&
                                              (a.title == 'Featured Profile' ||
                                                  a.title ==
                                                      'Personal Assistance' ||
                                                  a.title ==
                                                      'Profile Highlighter')) {
                                            EasyLoading.showToast(
                                              'You already have this feature in the selected package',
                                            );
                                          } else {
                                            setSheetState(() {
                                              picked = a;
                                            });
                                          }
                                        },
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 8),
                                        leading: Icon(
                                          isSelected
                                              ? Icons.radio_button_checked
                                              : Icons.radio_button_off,
                                          color: isSelected
                                              ? appThemeMerunColor
                                              : Colors.grey.shade400,
                                          size: 28,
                                        ),
                                        title: Text(
                                          a.title.toString(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: isSelected
                                                ? appThemeMerunColor
                                                : Colors.black87,
                                            fontSize: 17,
                                          ),
                                        ),
                                        subtitle: Container(
                                          padding:
                                              const EdgeInsets.only(top: 4),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                '${a.validDesc ?? '${a.validUpto} days'}  •  ₹${a.amount?.toStringAsFixed(2)}',
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 14,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                a.details,
                                                style: TextStyle(
                                                  color: Colors.grey.shade700,
                                                  fontSize: 13,
                                                  height: 1.3,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 20),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: picked == null
                                        ? null
                                        : () async {
                                            Navigator.of(ctx).pop();
                                            await _handlePackageWithAddOn(
                                                picked!);
                                          },
                                    icon: const Icon(Icons.payment, size: 22),
                                    label: const Text(
                                      'Pay for Add-On',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: appThemeMerunColor,
                                      foregroundColor: appThemeYellowBgColor,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      elevation: picked == null ? 0 : 6,
                                      shadowColor: picked == null
                                          ? Colors.transparent
                                          : appThemeMerunColor.withOpacity(0.6),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  double _applySelectedDiscount(double original, DiscountOffer? offer) {
    if (offer == null) return original;
    if (offer.discountType == 'flat') {
      final result = original - (offer.flatAmount ?? 0);
      return result > 0 ? (result * 100).truncateToDouble() / 100 : 0.0;
    }
    // percentage
    final discounted =
        original - (original * (offer.discountPercentage / 100.0));
    return (discounted * 100).truncateToDouble() / 100;
  }

  Future<DiscountData?> _getActiveCouponForCurrentPackage() async {
    final pkgId = widget.packagePlan.scId ?? '';
    if (pkgId.isEmpty) return null;
    return await DiscountService.getActiveCouponForPackage(pkgId);
  }

  Future<List<AddOnModel>> _fetchAddOns() async {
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

  Future<Map<String, dynamic>> checkParseContactss() async {
    debugPrint("Rid == ${PPSingletonClass.instance.loggedInUser?.registerId}");
    EasyLoading.show();
    final params = {"rid": PPSingletonClass.instance.loggedInUser?.registerId};
    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();
      http.Response baseResponse = await apiService.post(
        ApiConstants.parseContact,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );

      debugPrint("Result == ${baseResponse.statusCode}");
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      debugPrint("String Response == $responseBody");

      EasyLoading.dismiss();

      if (baseResponse.statusCode == 200) {
        ParseContactResponseModel successResponse =
            ParseContactResponseModel.fromJson(jsonDecode(responseBody));

        if (successResponse.status == 1) {
          return {'success': true, 'message': ''};
        } else {
          String errorMessage = '';
          if (successResponse.errorDetails != null &&
              successResponse.errorDetails!.isNotEmpty &&
              successResponse.errorDetails![0].s1 != null) {
            errorMessage = successResponse.errorDetails![0].s1!;
          } else {
            errorMessage = 'Failed to parse contacts';
          }
          return {'success': false, 'message': errorMessage};
        }
      } else {
        String errorMessage = "API Error: ${baseResponse.statusCode}";
        EasyLoading.showError(errorMessage);
        return {'success': false, 'message': errorMessage};
      }
    } catch (e) {
      EasyLoading.dismiss();
      String errorMessage = e.toString();
      EasyLoading.showError(errorMessage);
      return {'success': false, 'message': errorMessage};
    }
  }

  void showCouponInputDialog(ServerTimeResponse serverTimeResponse) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => CouponInputDialog(
        packagePlan: widget.packagePlan,
        // serverTimeResponse: serverTimeResponse,
        onDiscountSelected: (discount) {
          setState(() {
            selectedDiscount = discount;
          });
          if (discount != null) {
            debugPrint(
                'Coupon applied: ${discount.title} - ${discount.discountPercentage}% off');
          }
          _proceedWithPurchase();
        },
        onNoDiscount: () {
          setState(() {
            selectedDiscount = null;
          });
          debugPrint('User chose to proceed without coupon');
          _proceedWithPurchase();
        },
      ),
    );
  }

  Future<void> _handleBuyNowClick() async {
    if (isPurchasing) return;
    setState(() => isPurchasing = true);
    _scaleController.forward().then((_) => _scaleController.reverse());

    try {
      final coupon = await _getActiveCouponForCurrentPackage();
      if (coupon != null) {
        _showCouponInputDialogWithCoupon(coupon);
      } else {
        selectedDiscount = null;
        await _proceedWithPurchase();
      }
    } catch (e) {
      // on failure, proceed without coupon
      selectedDiscount = null;
      await _proceedWithPurchase();
    } finally {
      if (mounted) setState(() => isPurchasing = false);
    }
  }

  Future<void> _proceedWithPurchase() async {
    String registeredId =
        await SecureStorageService().getValueForKey(registrationIdKey);
    if (registeredId.isEmpty) {
      Navigator.of(context).pushNamed(AppRoutes().login);
      return;
    }

    String beforeMemberStatus =
        PPSingletonClass.instance.loggedInUser!.memberStatus.toString();
    int memberStatus = int.parse(beforeMemberStatus);

    if (PPSingletonClass.instance.loggedInUser?.isIdProofVerified == 'Y') {
      if (memberStatus > 0) {
        checkParseContacts();
      } else {
        String result = await getLocationData(context, registeredId);
        if (result == "1") {
          double originalAmount =
              double.tryParse(widget.packagePlan.schemeAmount ?? '0') ?? 0.0;
          double finalAmount =
              _applySelectedDiscount(originalAmount, selectedDiscount);

          letsCreateOrderWithBillDesk(
            packageId: widget.packagePlan.scId ?? '',
            packagecategory: '1',
            payableamt: getFormattedAmountForBillDesk(
                calculateTotalWithGST(finalAmount)),
            orgamt: getFormattedAmountForBillDesk(finalAmount),
            packageValidInDays: widget.packagePlan.schemeValidDesc ?? '',
            addonAmount: '',
            addonId: '',
            totalamount: getFormattedAmountForBillDesk(
                calculateTotalWithGST(finalAmount)),
          );
        }
      }
    } else {
      showConfirmationAlertDialog(
        context,
        () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                const EditProfileScreen(firstIndex: 3),
          ),
        ),
        AppLocalizations.of(context).profileshouldbeverifiedtopurchaseapackage,
        AppLocalizations.of(context).okcontinue,
        '',
      );
    }
  }

  Future<void> _handleIOSPurchase() async {
    if (isPurchasing) return;

    setState(() {
      isPurchasing = true;
    });

    _scaleController.forward().then((_) {
      _scaleController.reverse();
    });

    final discountResponse = await checkDiscountAvailability();

    if (!discountResponse.isDiscountActive) {
      setState(() {
        selectedDiscount = null;
      });
    }

    String registeredId =
        await SecureStorageService().getValueForKey(registrationIdKey);

    if (registeredId.isEmpty) {
      Navigator.of(context).pushNamed(AppRoutes().login);
    } else {
      String beforeMemberStatus =
          PPSingletonClass.instance.loggedInUser!.memberStatus.toString();
      int memberStatus = int.parse(beforeMemberStatus);

      if (PPSingletonClass.instance.loggedInUser?.isIdProofVerified == 'Y') {
        if (memberStatus > 0) {
          checkParseContacts();
        } else {
          List<ProductDetails> productsToPurchase =
              await _initializePurchases(["net.eenadu.pellipandiri.pp_3m"]);
          if (productsToPurchase.isNotEmpty) {
            buyProduct(productsToPurchase[0]);
          }
        }
      } else {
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
      }
    }

    setState(() {
      isPurchasing = false;
    });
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

  Widget _buildPriceSection() {
    // final originalAmount = double.parse(widget.packagePlan.schemeAmount ?? '0');
    final displayAmount =
        double.parse(widget.packagePlan.afterdiscountamtinr ?? '0');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            appThemeYellowBgColor.withValues(alpha: .1),
            appThemeMerunColor.withValues(alpha: .1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appThemeYellowBgColor.withValues(alpha: .3)),
      ),
      child: Column(
        children: [
          // if (selectedDiscount != null) ...[
          //   Row(
          //     children: [
          //       Container(
          //         padding:
          //             const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          //         decoration: BoxDecoration(
          //           gradient: LinearGradient(
          //             colors: [Colors.red, Colors.red.withValues(alpha: .8)],
          //           ),
          //           borderRadius: BorderRadius.circular(12),
          //         ),
          //         child: Text(
          //           '${selectedDiscount!.discountPercentage}% OFF',
          //           style: const TextStyle(
          //             color: Colors.white,
          //             fontSize: 10,
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //       ),
          //       const Spacer(),
          //       Text(
          //         '₹${originalAmount.toStringAsFixed(2)}',
          //         style: TextStyle(
          //           fontSize: 14,
          //           color: Colors.grey[600],
          //           decoration: TextDecoration.lineThrough,
          //         ),
          //       ),
          //     ],
          //   ),
          //   const SizedBox(height: 8),
          // ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context).price,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: appThemeMerunColor,
                ),
              ),
              Text(
                '₹${displayAmount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: appThemeMerunColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  appThemeMerunColor,
                  appThemeMerunColor.withValues(alpha: .8)
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 12,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              feature,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBuyButton() {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  HexColor('43C14B'),
                  HexColor('43C14B').withValues(alpha: .8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: HexColor('43C14B').withValues(alpha: .4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(25),
                // Always show options first (Buy Package or Add-On)
                onTap: _showPurchaseOptions,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Stack(
                    children: [
                      if (isPurchasing)
                        _buildShimmerEffect(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: Colors.white.withValues(alpha: .1),
                            ),
                          ),
                        ),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isPurchasing) ...[
                              const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              ),
                              const SizedBox(width: 8),
                            ] else ...[
                              const Icon(
                                Icons.shopping_cart,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              isPurchasing
                                  ? 'Processing...'
                                  : AppLocalizations.of(context).buynow,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Existing methods
  Widget packageKeyValue(String keyString, String valueString) {
    return Row(
      children: [
        Expanded(
          child: Text(
            keyString,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: appThemeMerunColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        Expanded(
          child: Text(
            ' :',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: appThemeMerunColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        Expanded(
          child: Text(
            valueString,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }

  Future<List<ProductDetails>> _initializePurchases(
      List<String> productIds) async {
    debugPrint('Initializing purchases with product IDs: $productIds');
    purchaseService = InAppPurchaseService(productIds);
    _isStoreAvailable = await purchaseService.isStoreAvailable();

    if (_isStoreAvailable) {
      await purchaseService.fetchProducts();
      List<ProductDetails> appstoreProducts = purchaseService.products;
      debugPrint('Fetched products: $appstoreProducts');

      if (appstoreProducts.isNotEmpty) {
        debugPrint(
            'Product ID: ${appstoreProducts[0].id}, Price: ${appstoreProducts[0].price}');
        debugPrint('Product Description: ${appstoreProducts[0].description}');
        debugPrint('Product Title: ${appstoreProducts[0].title}');
        debugPrint('Product Price: ${appstoreProducts[0].rawPrice}');
        return appstoreProducts;
      } else {
        debugPrint('Store is not available.');
        return [];
      }
    } else {
      debugPrint('Store is not available.');
      return [];
    }
  }

  void buyProduct(ProductDetails product) {
    debugPrint('Buying product: ${product.id}');
    purchaseService.purchaseProduct(product);
  }

  Future<bool> getIdProofsPhotos() async {
    var params = {
      "img": '5',
      "register_id": PPSingletonClass.instance.loggedInUser!.registerId!,
      "profile_id": PPSingletonClass.instance.loggedInUser!.profileId!,
      "lang": ApiConstants.languageId,
    };

    final authKey = getHmacHashInBase64FromJSON(params);

    try {
      final ApiService apiService = ApiService();
      Response baseResponse = await apiService.post(
        ApiConstants.getimagesApp,
        {"type": ApiConstants.clientType, "Authkey": authKey, "params": params},
      );

      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      UploadImageResponseModel successResponse =
          UploadImageResponseModel.fromJson(
        jsonDecode(responseBody),
      );

      EasyLoading.dismiss();

      if ((baseResponse.statusCode == 200) && (successResponse.status == 1)) {
        debugPrint('Success Response');
        uploadedIDProofsList = [];
        uploadedIDProofsList = successResponse.data ?? [];
        return uploadedIDProofsList.isNotEmpty;
      } else {
        EasyLoading.dismiss();
        EasyLoading.showError(
          successResponse.errorDetails?.first.errorDescription ?? "API Error",
        );
        return uploadedIDProofsList.isNotEmpty;
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
      return uploadedIDProofsList.isNotEmpty;
    }
  }

  void showFavoriteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.all(0.0),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16.0)),
          ),
          content: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.width * 0.5,
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)
                      .fillyourlocationdetailstopurchasethispackage,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    PPCTextButton(
                      titleText: AppLocalizations.of(context).yes,
                      onClick: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const EditProfileScreen(firstIndex: 0),
                          ),
                        );
                      },
                      titleColor: Colors.white,
                      borderColor: appThemeMerunColor,
                      bgColor: appThemeMerunColor,
                    ),
                    PPCTextButton(
                      titleText: AppLocalizations.of(context).no,
                      onClick: () {
                        Navigator.of(context).pop();
                      },
                      titleColor: Colors.white,
                      borderColor: Colors.grey,
                      bgColor: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<String> getLocationData(BuildContext context, String rid) async {
    EasyLoading.show();
    final params = {"rid": rid};
    final authKey = getHmacHashInBase64FromJSON(params);
    debugPrint(params.toString());

    try {
      final ApiService apiService = ApiService();
      http.Response baseResponse = await apiService.post(
        ApiConstants.getLocationData,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );

      debugPrint("Result == ${baseResponse.statusCode}");
      String responseBody = utf8.decode(baseResponse.bodyBytes);
      debugPrint("String Response == $responseBody");

      DocumentModel documentModel =
          DocumentModel.fromJson(jsonDecode(responseBody));
      debugPrint(documentModel.toString());
      EasyLoading.dismiss();

      if (baseResponse.statusCode == 200) {
        if (documentModel.status == 0) {
          EasyLoading.showError(
            documentModel.errorDetails?.errorDescription ?? "Unknown Error",
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const EditProfileScreen(firstIndex: 0),
            ),
          );
        } else {
          if ((documentModel.status == 1)) {
            return "1";
          } else {
            debugPrint('Location data: ${documentModel.data}');
          }
        }
      } else {
        EasyLoading.dismiss();
        throw Exception('Failed to load data: ${baseResponse.reasonPhrase}');
      }
    } catch (e) {
      EasyLoading.dismiss();
      debugPrint('Error: $e');
    }
    return "0";
  }

  Future<void> letsCreateOrderWithBillDesk(
      {required String packageId,
      required String packagecategory,
      required String payableamt,
      required String orgamt,
      required String packageValidInDays,
      required String addonId,
      required String addonAmount,
      required String totalamount,
      r}) async {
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
          'create BD order => id:$packageId category:$packagecategory payable:$payableamt org:$orgamt');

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
            onConfirmBtnTap: () {
              Navigator.of(context).pop(); // close alert

              // 👉 CALL SUCCESS METHOD WITH CORRECT USERDATA
              afterTransactionSuccessAction(successResponse.userData);
            },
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

  void afterTransactionSuccessAction(UserModel userData) async {
    var storageService = SecureStorageService();
    storageService.saveValueForKey(
        registrationIdKey, userData.registerId ?? '');
    storageService.saveValueForKey(profileIdKey, userData.profileId ?? '');
    storageService.saveValueForKey(userInfo, jsonEncode(userData));

    PPSingletonClass.instance.loggedInUser = userData;

    await Future.delayed(const Duration(seconds: 2), () {});
    EasyLoading.dismiss();
    gotoafterloginhome(userData);
  }

  void gotoafterloginhome(UserModel userData) {
    debugPrint('gotoafterloginhome');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            AfterLoginHomePage(userData: userData),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 9,
      ),
      width: 320,
      child: Card(
        elevation: 8,
        margin: EdgeInsets.zero,
        shadowColor: appThemeMerunColor.withValues(alpha: .3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.grey[50]!,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: appThemeYellowBgColor.withValues(alpha: .3),
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Features List
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Features',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: appThemeMerunColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 90),
                        child: SingleChildScrollView(
                          child: Column(
                            children: widget.packagePlan.schemeDetails!
                                .where((detail) => detail.trim().isNotEmpty)
                                .map((feature) => _buildFeatureItem(feature))
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Header with duration and contacts

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        appThemeMerunColor.withValues(alpha: .1),
                        appThemeYellowBgColor.withValues(alpha: .1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      widget.packagePlan.scId == '139' ||
                              widget.packagePlan.scId == '883'
                          ? SizedBox()
                          : Row(
                              children: [
                                Icon(
                                  Icons.schedule,
                                  color: appThemeMerunColor,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    widget.packagePlan.schemeValidDesc ?? '',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: appThemeMerunColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.contacts,
                            color: appThemeMerunColor,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${widget.packagePlan.contactLimit} ${AppLocalizations.of(context).contacts}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Price Section
                _buildPriceSection(),

                const SizedBox(height: 15),

                // Buy Now Button
                _buildBuyButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> checkParseContacts() async {
    debugPrint("Rid == ${PPSingletonClass.instance.loggedInUser?.registerId}");
    EasyLoading.show();
    final params = {"rid": PPSingletonClass.instance.loggedInUser?.registerId};
    final authKey = getHmacHashInBase64FromJSON(params);
    debugPrint(params.toString());

    try {
      final ApiService apiService = ApiService();
      http.Response baseResponse = await apiService.post(
        ApiConstants.parseContact,
        {
          "type": ApiConstants.clientType,
          "Authkey": authKey,
          "params": params,
        },
      );

      debugPrint("Result == ${baseResponse.statusCode}");
      String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      debugPrint("String Response == $responseBody");

      ParseContactResponseModel successResponse =
          ParseContactResponseModel.fromJson(jsonDecode(responseBody));
      debugPrint(responseBody);
      EasyLoading.dismiss();

      if (baseResponse.statusCode == 200) {
        if (successResponse.status == 1) {
          debugPrint(
              'Success Response: User has used 50% or more of the contact limit.');

          // Calculate final amount with discount
          double originalAmount =
              double.parse(widget.packagePlan.schemeAmount ?? '0');
          double finalAmount = originalAmount;

          if (selectedDiscount != null) {
            finalAmount = calculateDiscountedAmount(
                originalAmount, selectedDiscount!.discountPercentage);
          }

          letsCreateOrderWithBillDesk(
              packageId: widget.packagePlan.scId ?? '',
              packagecategory: '1',
              payableamt: getFormattedAmountForBillDesk(
                  calculateTotalWithGST(finalAmount)),
              orgamt: getFormattedAmountForBillDesk(finalAmount),
              packageValidInDays: widget.packagePlan.schemeValidDesc ?? '',
              addonAmount: '',
              addonId: '',
              totalamount: '');
        } else {
          EasyLoading.showError(successResponse.errorDetails?.first.s1 ?? "");
        }
      } else {
        EasyLoading.showError("API Error: ${baseResponse.statusCode}");
      }
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError(e.toString());
    }
  }
}

// Existing classes remain the same...
Future<void> webViewPayment(String packageid) async {
  debugPrint("Rid == ${PPSingletonClass.instance.loggedInUser?.registerId}");
  EasyLoading.show();
  final params = {
    "rid": PPSingletonClass.instance.loggedInUser?.registerId,
    "pid": PPSingletonClass.instance.loggedInUser?.profileId,
    "package": packageid,
  };
  final authKey = getHmacHashInBase64FromJSON(params);
  debugPrint(params.toString());

  try {
    final ApiService apiService = ApiService();
    http.Response baseResponse = await apiService.post(
      ApiConstants.weburl,
      {
        "type": ApiConstants.clientType,
        "Authkey": authKey,
        "params": params,
      },
    );

    debugPrint("Result == ${baseResponse.statusCode}");
    String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
    debugPrint("String Response == $responseBody");

    WebView successResponse = WebView.fromJson(jsonDecode(responseBody));
    debugPrint(responseBody);
    EasyLoading.dismiss();

    if (baseResponse.statusCode == 200) {
      if (successResponse.status == 1) {
        debugPrint('Redirect to website');
        String url = successResponse.data!.first;
        goto.Get.to(() => WebViewScreen(url: url));
      } else {
        EasyLoading.showError(successResponse.errorDetails?.first.s1 ?? "");
      }
    } else {
      EasyLoading.showError("API Error: ${baseResponse.statusCode}");
    }
  } catch (e) {
    EasyLoading.dismiss();
    EasyLoading.showError(e.toString());
  }
}

class WebView {
  int? status;
  List<dynamic>? errorDetails;
  List<String>? data;

  WebView(
      {this.status, this.errorDetails, this.data, required String initialUrl});

  WebView.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] != null) {
      errorDetails = [];
      json['errorDetails'].forEach((v) {
        errorDetails!.add(v);
      });
    }
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (errorDetails != null) {
      data['errorDetails'] = errorDetails!.map((v) => v).toList();
    }
    data['data'] = this.data;
    return data;
  }
}

class DocumentModel {
  int? status;
  ErrorDetailst? errorDetails;
  List<String>? data;

  DocumentModel({this.status, this.errorDetails, this.data});

  DocumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] is Map<String, dynamic>) {
      errorDetails = ErrorDetailst.fromJson(json['errorDetails']);
    } else {
      errorDetails = null;
    }
    if (json['data'] != null) {
      data = <String>[];
      for (var v in json['data']) {
        data!.add(v.toString());
      }
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonData = <String, dynamic>{};
    jsonData['status'] = status;
    if (errorDetails != null) {
      jsonData['errorDetails'] = errorDetails!.toJson();
    }
    if (data != null) {
      jsonData['data'] = data!;
    }
    return jsonData;
  }
}

class ErrorDetailst {
  String? errorCode;
  String? errorDescription;

  ErrorDetailst({this.errorCode, this.errorDescription});

  ErrorDetailst.fromJson(Map<String, dynamic> json) {
    errorCode = json['errorCode'];
    errorDescription = json['errorDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorCode'] = errorCode;
    data['errorDescription'] = errorDescription;
    return data;
  }
}
