import 'dart:convert';

class DiscountModel {
  final int? status;
  final List<DiscountData> data;

  DiscountModel({this.status, required this.data});

  factory DiscountModel.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List<dynamic>? ?? [])
        .map((e) => DiscountData.fromJson(e as Map<String, dynamic>))
        .toList();
    return DiscountModel(
      status: json['status'] as int?,
      data: list,
    );
  }

  static DiscountModel fromRawJson(String raw) =>
      DiscountModel.fromJson(json.decode(raw) as Map<String, dynamic>);
}

class DiscountData {
  final String? id;
  final String? couponId;
  final String? packageId;
  final String? packageName;
  final String? originalPrice;
  final String? finalPrice;
  final String? offertitle;
  final String? message;
  final String? code;
  final String? discountType; // 'percentage' | 'flat'
  final String? discountValue; // "17.00" or "250.00"
  final String? startDate; // "YYYY-MM-DD"
  final String? endDate; // "YYYY-MM-DD"
  final String? createdAt;
  final String? action; // "1" active, other values inactive

  DiscountData({
    this.id,
    this.couponId,
    this.packageId,
    this.packageName,
    this.originalPrice,
    this.finalPrice,
    this.offertitle,
    this.message,
    this.code,
    this.discountType,
    this.discountValue,
    this.startDate,
    this.endDate,
    this.createdAt,
    this.action,
  });

  factory DiscountData.fromJson(Map<String, dynamic> json) {
    return DiscountData(
      id: json['id']?.toString(),
      couponId: json['coupon_id']?.toString(),
      packageId: json['package_id']?.toString(),
      packageName: json['package_name']?.toString(),
      originalPrice: json['original_price']?.toString(),
      finalPrice: json['final_price']?.toString(),
      offertitle: json['offertitle']?.toString(),
      message: json['message']?.toString(),
      code: json['code']?.toString(),
      discountType: json['discount_type']?.toString(),
      discountValue: json['discount_value']?.toString(),
      startDate: json['start_date']?.toString(),
      endDate: json['end_date']?.toString(),
      createdAt: json['created_at']?.toString(),
      action: json['action']?.toString(),
    );
  }

  double get originalPriceDouble => double.tryParse(originalPrice ?? '') ?? 0.0;

  double get finalPriceDouble => double.tryParse(finalPrice ?? '') ?? 0.0;

  double get discountValueDouble => double.tryParse(discountValue ?? '') ?? 0.0;

  DateTime? get start =>
      startDate == null ? null : DateTime.tryParse(startDate!);

  DateTime? get end => endDate == null ? null : DateTime.tryParse(endDate!);

  bool get isActionActive => (action ?? '') == '1';

  bool isActiveOn(DateTime now) {
    if (!isActionActive) return false;
    final s = start;
    final e = end;
    if (s == null || e == null) return false;
    // inclusive range: s <= now <= e
    final startOfDay = DateTime(s.year, s.month, s.day, 0, 0, 0);
    final endOfDay = DateTime(e.year, e.month, e.day, 23, 59, 59);
    return now.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
        now.isBefore(endOfDay.add(const Duration(seconds: 1)));
  }

  bool matchesPackage(String? pkgId) {
    if (pkgId == null) return false;
    return (packageId ?? '').trim() == pkgId.trim();
  }
}
