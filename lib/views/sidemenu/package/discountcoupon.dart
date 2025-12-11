import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/models/discountmodelforpacakges.dart';
import 'package:pellipandiri/models/packagesresponsemodel.dart';
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';
import 'package:pellipandiri/services/apiservice.dart';

class DiscountService {
  // Replace the static endpoint with the constant from ApiConstants
  // static const _endpoint = '.../getDiscDetails';

  /// Fetch all coupons from the backend
  static Future<List<DiscountData>> fetchAllCoupons() async {
    // 1. Define parameters
    var params = <String, dynamic>{};

    // 2. Prepare the request body
    final requestBody = {
      "type": "",
      "Authkey": "",
      "params": params,
    };

    EasyLoading.show(); // Show loading indicator

    try {
      final ApiService apiService = ApiService();
      final Response baseResponse = await apiService.post(
        ApiConstants.getDiscDetails,
        requestBody,
      );

      final String responseBody = utf8.decoder.convert(baseResponse.bodyBytes);
      final DiscountModel responseModel =
          DiscountModel.fromRawJson(responseBody);

      EasyLoading.dismiss(); // Hide loader as soon as we get a valid response

      // ✅ Handle successful API response
      if (baseResponse.statusCode == 200) {
        if (responseModel.status == 1 && responseModel.data.isNotEmpty) {
          debugPrint(
              '✅ Parsed discount data count: ${responseModel.data.length}');
          return responseModel.data;
        } else {
          // ✅ Gracefully handle "No Discount Found"
          debugPrint(
              'ℹ️ No discounts available (status: ${responseModel.status}).');
          return <DiscountData>[];
        }
      } else {
        // ❌ HTTP-level error
        EasyLoading.showError(
            "Failed to fetch coupons. HTTP Error ${baseResponse.statusCode}");
        return <DiscountData>[];
      }
    } on AppException catch (error) {
      EasyLoading.dismiss();
      EasyLoading.showError(error.toString());
      return <DiscountData>[]; // return empty list instead of throwing
    } catch (e, s) {
      EasyLoading.dismiss();
      debugPrint('❌ Exception in fetchAllCoupons: $e\n$s');
      EasyLoading.showError(
          'An unexpected error occurred while fetching coupons.');
      return <DiscountData>[];
    }
  }

  /// Find the currently active coupon for a given packageId
  static Future<DiscountData?> getActiveCouponForPackage(String packageId,
      {DateTime? now}) async {
    final list = await fetchAllCoupons();
    final today = now ?? DateTime.now();

    print('🔍 Checking active coupons for packageId: $packageId on $today');

    try {
      final match = list.firstWhere(
        (c) => c.matchesPackage(packageId) && c.isActiveOn(today),
      );
      print('✅ Active coupon found: ${match.offertitle}');
      return match;
    } catch (_) {
      print('❌ No active coupon found for this package.');
      return null;
    }
  }
}

/// Coupon / Offer structure used in UI
class DiscountOffer {
  final String id;
  final String title; // offer title or code
  final int discountPercentage; // used when type == percentage
  final String description;
  final Color backgroundColor;
  final Color textColor;
  final String badgeText;
  final String discountType; // 'percentage' or 'flat'
  final double? flatAmount; // used when discount_type == flat
  final String? code;

  DiscountOffer({
    required this.id,
    required this.title,
    required this.discountPercentage,
    required this.description,
    required this.backgroundColor,
    required this.textColor,
    required this.badgeText,
    required this.discountType,
    this.flatAmount,
    this.code,
  });
}

class CouponInputDialog extends StatefulWidget {
  final Plan packagePlan;
  final DiscountData? coupon; // null => no coupon; UI shows continue
  final Function(DiscountOffer?) onDiscountSelected;
  final Function() onNoDiscount;
  final double? addonAmount;

  const CouponInputDialog({
    super.key,
    required this.packagePlan,
    required this.onDiscountSelected,
    required this.onNoDiscount,
    this.coupon,
    this.addonAmount,
  });

  @override
  State<CouponInputDialog> createState() => _CouponInputDialogState();
}

class _CouponInputDialogState extends State<CouponInputDialog>
    with TickerProviderStateMixin {
  final _couponController = TextEditingController();
  String? _couponError;
  DiscountData? _validatedCoupon;
  bool isCouponManuallyApplied = false;

  // Existing variables
  DiscountOffer? appliedDiscount;
  bool isApplying = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 280),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );
    _animationController.forward();

    // Initialize with the pre-fetched coupon if it exists
  }

  @override
  void dispose() {
    _animationController.dispose();
    _couponController.dispose(); // Dispose the controller
    super.dispose();
  }

  DiscountOffer _mapToOffer(DiscountData c) {
    final type = (c.discountType ?? '').toLowerCase();
    final val = c.discountValueDouble;
    final isPercentage = type == 'percentage';
    final percent = isPercentage ? val.round() : 0;

    return DiscountOffer(
      id: c.couponId ?? c.id ?? '',
      title: c.offertitle?.isNotEmpty == true
          ? c.offertitle!
          : (c.code ?? 'COUPON'),
      discountPercentage: percent,
      description: c.message ?? '',
      backgroundColor: const Color(0xFFFF5722),
      textColor: Colors.white,
      badgeText:
          isPercentage ? 'SAVE $percent%' : 'SAVE ₹${val.toStringAsFixed(0)}',
      discountType: isPercentage ? 'percentage' : 'flat',
      flatAmount: isPercentage ? null : val,
      code: c.code,
    );
  }

  double _applyDiscount(num amount, DiscountOffer offer) {
    final base = amount.toDouble();
    if (offer.discountType == 'flat') {
      final flat = (offer.flatAmount ?? 0);
      final result = (base - flat);
      return result > 0 ? _truncate2(result) : 0.0;
    }
    // percentage
    final discounted = base - (base * offer.discountPercentage / 100.0);
    return _truncate2(discounted);
  }

  double _truncate2(double v) {
    final f = (v * 100).truncateToDouble() / 100.0;
    return f;
  }

  double _calcTotalWithGST(double amount) {
    const gst = 0.18;
    return _truncate2(amount + (amount * gst));
  }

  // ----------------------------------------------------------------------
  // NEW: Coupon Validation Logic
  // ----------------------------------------------------------------------
  Future<void> _validateAndApplyCoupon() async {
    final code = _couponController.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() {
        _couponError = 'Please enter a coupon code.';
        _validatedCoupon = null;
        appliedDiscount = null;
      });
      return;
    }

    setState(() {
      isApplying = true;
      _couponError = null;
      _validatedCoupon = null;
      appliedDiscount = null;
    });

    try {
      // Step 1: Fetch all coupons (simulating an API call for code validation)
      final allCoupons = await DiscountService.fetchAllCoupons();

      // Step 2: Find a coupon that matches the code, package, and is active today
      final match = allCoupons.firstWhere(
        (c) =>
            (c.code?.toUpperCase() == code) &&
            c.matchesPackage(widget.packagePlan.scId ?? '') &&
            c.isActiveOn(DateTime.now()),
      );

      // Step 3: Coupon is valid
      setState(() {
        _validatedCoupon = match;
        appliedDiscount = _mapToOffer(match);
        isCouponManuallyApplied = true;
        _couponError = 'Coupon applied successfully!';
      });
    } catch (e) {
      // Step 4: Coupon is invalid or inactive
      print('Coupon validation error: $e');
      setState(() {
        _couponError = 'Invalid or expired coupon code.';
        _validatedCoupon = null;
        appliedDiscount = null;
      });
    } finally {
      setState(() {
        isApplying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine the coupon data to show (either validated or pre-fetched)
    final displayCoupon = _validatedCoupon;
    final hasCoupon = displayCoupon != null;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
            maxWidth: MediaQuery.of(context).size.width * 0.9,
          ),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFE0B2), Color(0xFFFFF3E0)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildHeader(
                    hasCoupon ? displayCoupon.offertitle : 'Discount Offer'),
                _buildCouponInput(),
                if (hasCoupon) _buildCouponDetails(displayCoupon),
                if (hasCoupon) _buildPriceComparison(displayCoupon),
                _buildActions(hasCoupon),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Import Timer if it's still declared in your state class, and remove the dispose logic if you remove the Timer.
// Since you asked for "without debounce," you should remove the Timer variable and its related dispose logic.

  Widget _buildCouponInput() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _couponController,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: 'Enter Coupon Code',
              hintText: 'E.g., FESTIVE20',
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              suffixIcon: isApplying
                  ? const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    )
                  // Show checkmark if validated, otherwise show nothing (null)
                  : (_validatedCoupon != null
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null),
              errorText: _couponError == 'Invalid or expired coupon code.'
                  ? _couponError
                  : null,
            ),
            onChanged: (value) {
              final currentCode = value.trim().toUpperCase();
              final lastValidatedCode = _validatedCoupon?.code?.toUpperCase();

              // 1. Clear previous validation state if the code is changed
              if (lastValidatedCode != null &&
                  currentCode != lastValidatedCode) {
                setState(() {
                  _validatedCoupon = null;
                  appliedDiscount = null;
                  isCouponManuallyApplied = false;
                  _couponError = null;
                });
              }

              // 2. Trigger validation instantly if the field is not empty
              // and it's not the same as the last validated code.
              if (currentCode.isNotEmpty && currentCode != lastValidatedCode) {
                // Only validate if the code has a reasonable length (e.g., 4 or more characters)
                // to avoid too many calls for single letters.
                if (currentCode.length >= 4) {
                  _validateAndApplyCoupon();
                } else {
                  // Optionally clear error messages if the user is actively deleting the code
                  setState(() {
                    _couponError = null;
                  });
                }
              } else if (currentCode.isEmpty) {
                // If the code is completely deleted, clear any error/success message
                setState(() {
                  _couponError = null;
                });
              }
            },

            // Note: onSubmitted is no longer needed but is harmless here.
          ),
          if (_couponError != null &&
              _couponError != 'Invalid or expired coupon code.')
            Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 12),
              child: Text(
                _couponError!,
                style: const TextStyle(color: Colors.green, fontSize: 13),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader(String? title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        gradient:
            LinearGradient(colors: [Color(0xFFFF9800), Color(0xFFFF5722)]),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer, color: Colors.white, size: 26),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title ?? 'Offer',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponDetails(DiscountData c) {
    final dateFmt = DateFormat('dd MMM yyyy');
    final startStr = c.start != null ? dateFmt.format(c.start!) : '-';
    final endStr = c.end != null ? dateFmt.format(c.end!) : '-';
    final isPercentage = (c.discountType ?? '').toLowerCase() == 'percentage';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.shade200, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((c.message ?? '').isNotEmpty)
              Text(
                c.message!,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Code:',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Text(
                    (c.code ?? '').isEmpty ? 'N/A' : c.code!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade600,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    isPercentage
                        ? '${c.discountValueDouble.toStringAsFixed(0)}% OFF'
                        : '₹${c.discountValueDouble.toStringAsFixed(0)} OFF',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Valid: $startStr - $endStr',
                style: TextStyle(color: Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceComparison(DiscountData c) {
    final base = double.tryParse(widget.packagePlan.schemeAmount ?? '0') ?? 0.0;
    final addon = widget.addonAmount ?? 0.0;
    final totalBase = base + addon;

    final offer = _mapToOffer(c);
    final discounted = _applyDiscount(totalBase, offer);
    final savings = _truncate2(totalBase - discounted);
    final totalWithGST = _calcTotalWithGST(discounted);

    appliedDiscount ??= offer; // pre-apply the fetched coupon

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green.shade200),
        ),
        child: Column(
          children: [
            _row('Package Price:', '₹${base.toStringAsFixed(2)}',
                strike: false, dim: true),
            if (addon > 0)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: _row('Add-on Price:', '₹${addon.toStringAsFixed(2)}',
                    strike: false, dim: true),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: _row(
                'Total Price:',
                '₹${totalBase.toStringAsFixed(2)}',
                strike: true,
                dim: true,
              ),
            ),
            const SizedBox(height: 8),
            _row('Discount:', '-₹${savings.toStringAsFixed(2)}',
                strike: false, bold: true, color: Colors.red),
            const SizedBox(height: 8),
            _row('Discounted Price:', '₹${discounted.toStringAsFixed(2)}',
                strike: false, bold: true, color: Colors.green),
            const Divider(),
            _row('Total (with GST):', '₹${totalWithGST.toStringAsFixed(2)}',
                strike: false, bold: true, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _row(String left, String right,
      {bool strike = false,
      bool dim = false,
      bool bold = false,
      Color? color}) {
    final styleRight = TextStyle(
      fontSize: 14,
      fontWeight: bold ? FontWeight.bold : FontWeight.w500,
      decoration: strike ? TextDecoration.lineThrough : TextDecoration.none,
      color: color ?? (dim ? Colors.grey : Colors.black),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left, style: TextStyle(fontSize: 14, color: Colors.grey.shade800)),
        Text(right, style: styleRight),
      ],
    );
  }

  Widget _buildActions(bool hasCoupon) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Pass null to onDiscountSelected to indicate 'no coupon'
                widget.onDiscountSelected(null);
                // NOTE: Using onDiscountSelected(null) instead of onNoDiscount()
                // to centralize the logic in the calling widget.
              },
              style: TextButton.styleFrom(
                backgroundColor: appThemeMerunColor,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
              child: const Text('Skip', style: TextStyle(color: Colors.white)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: isApplying || !hasCoupon
                  ? null
                  : () {
                      setState(() => isApplying = true);
                      Navigator.of(context).pop();
                      // This will be null if no coupon is active/entered
                      widget.onDiscountSelected(appliedDiscount);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    hasCoupon ? const Color(0xFF43C14B) : Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                hasCoupon ? 'Apply Coupon' : 'Apply',
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
