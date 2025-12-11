class AddOnModel {
  final int? id;
  final String? title;
  final String details;
  final double? amount;
  final String validUpto;
  final String? validDesc;

  AddOnModel({
    required this.id,
    required this.title,
    required this.details,
    required this.amount,
    required this.validUpto,
    required this.validDesc,
  });

  factory AddOnModel.fromJson(Map<String, dynamic> json) {
    return AddOnModel(
      id: int.tryParse(json['addon_id'].toString()), // Using tryParse is safer
      title: json['addon_title'] ?? 'Untitled',
      details: json['addon_details'] ?? '',
      amount: double.tryParse(json['addon_amount'].toString()) ?? 0.0,
      validUpto: json['addon_valid_upto'].toString(),
      validDesc: json['addon_valid_desc'],
    );
  }
}
