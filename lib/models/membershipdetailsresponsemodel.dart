// To parse this JSON data, do
//
//     final membershipDetailsResponse = membershipDetailsResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

MembershipDetailsResponse membershipDetailsResponseFromJson(String str) =>
    MembershipDetailsResponse.fromJson(json.decode(str));

String membershipDetailsResponseToJson(MembershipDetailsResponse data) =>
    json.encode(data.toJson());

class MembershipDetailsResponse {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<MembershipInfo>? data;

  MembershipDetailsResponse({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory MembershipDetailsResponse.fromJson(Map<String, dynamic> json) =>
      MembershipDetailsResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<MembershipInfo>.from(
                json["data"]!.map((x) => MembershipInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

// MembershipInfo model
MembershipInfo membershipInfoFromJson(String str) =>
    MembershipInfo.fromJson(json.decode(str));

String membershipInfoToJson(MembershipInfo data) => json.encode(data.toJson());

class MembershipInfo {
  final String? schemeDetails;
  final String? packageName;
  final String? amount;
  final String? schemeValidUpto;
  final String? scId;
  final int? presentCount;
  final String? packageCotactLimit;
  final String? expdate;
  final String? viewContactsLimit;
  final List<AdOnInfo>? adOnsInfo;

  MembershipInfo({
    this.schemeDetails,
    this.packageName,
    this.amount,
    this.schemeValidUpto,
    this.scId,
    this.presentCount,
    this.packageCotactLimit,
    this.expdate,
    this.viewContactsLimit,
    this.adOnsInfo,
  });

  factory MembershipInfo.fromJson(Map<String, dynamic> json) => MembershipInfo(
        schemeDetails: json["scheme_details"],
        packageName: json["package_name"],
        amount: json["amount"],
        schemeValidUpto: json["scheme_valid_upto"],
        scId: json["sc_id"],
        presentCount: json["present_count"],
        packageCotactLimit: json["package_cotact_limit"],
        expdate: json["expdate"],
        viewContactsLimit: json["view_contacts_limit"],
        adOnsInfo: json["\$adOnsInfo"] == null
            ? []
            : List<AdOnInfo>.from(
                json["\$adOnsInfo"].map((x) => AdOnInfo.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "scheme_details": schemeDetails,
        "package_name": packageName,
        "amount": amount,
        "scheme_valid_upto": schemeValidUpto,
        "sc_id": scId,
        "present_count": presentCount,
        "package_cotact_limit": packageCotactLimit,
        "expdate": expdate,
        "view_contacts_limit": viewContactsLimit,
        "\$adOnsInfo": adOnsInfo == null
            ? []
            : List<dynamic>.from(adOnsInfo!.map((x) => x.toJson())),
      };
}

// AdOnInfo model
class AdOnInfo {
  final String? adonsType;
  final String? adonsId;
  final AddonDetails? addonDetails;

  AdOnInfo({
    this.adonsType,
    this.adonsId,
    this.addonDetails,
  });

  factory AdOnInfo.fromJson(Map<String, dynamic> json) => AdOnInfo(
        adonsType: json["adons_type"],
        adonsId: json["adons_id"],
        addonDetails: json["addon_details"] == null
            ? null
            : AddonDetails.fromJson(json["addon_details"]),
      );

  Map<String, dynamic> toJson() => {
        "adons_type": adonsType,
        "adons_id": adonsId,
        "addon_details": addonDetails?.toJson(),
      };
}

// AddonDetails model
class AddonDetails {
  final int? addonId;
  final String? addonTitle;
  final String? addonKeyword;
  final int? addonAmount;
  final int? addonValidUpto;
  final String? addonValidDesc;
  final String? addonDetails;
  final int? datecreated;
  final int? status;
  final String? displayFromDate;
  final String? displayToDate;
  final int? deleted;
  final int? addonAmountUsd;
  final int? discount;
  final int? discountInInr;
  final int? afterDiscountAmtInInr;
  final int? discountInUsd;
  final int? afterDiscountAmtInUsd;
  final String? addonCategory;

  AddonDetails({
    this.addonId,
    this.addonTitle,
    this.addonKeyword,
    this.addonAmount,
    this.addonValidUpto,
    this.addonValidDesc,
    this.addonDetails,
    this.datecreated,
    this.status,
    this.displayFromDate,
    this.displayToDate,
    this.deleted,
    this.addonAmountUsd,
    this.discount,
    this.discountInInr,
    this.afterDiscountAmtInInr,
    this.discountInUsd,
    this.afterDiscountAmtInUsd,
    this.addonCategory,
  });

  factory AddonDetails.fromJson(Map<String, dynamic> json) => AddonDetails(
        addonId: json["addon_id"],
        addonTitle: json["addon_title"],
        addonKeyword: json["addon_keyword"],
        addonAmount: json["addon_amount"],
        addonValidUpto: json["addon_valid_upto"],
        addonValidDesc: json["addon_valid_desc"],
        addonDetails: json["addon_details"],
        datecreated: json["datecreated"],
        status: json["status"],
        displayFromDate: json["display_from_date"],
        displayToDate: json["display_to_date"],
        deleted: json["deleted"],
        addonAmountUsd: json["addon_amount_usd"],
        discount: json["discount"],
        discountInInr: json["discountininr"],
        afterDiscountAmtInInr: json["afterdiscountamtinr"],
        discountInUsd: json["discountinusd"],
        afterDiscountAmtInUsd: json["afterdiscountamtusd"],
        addonCategory: json["addon_category"],
      );

  Map<String, dynamic> toJson() => {
        "addon_id": addonId,
        "addon_title": addonTitle,
        "addon_keyword": addonKeyword,
        "addon_amount": addonAmount,
        "addon_valid_upto": addonValidUpto,
        "addon_valid_desc": addonValidDesc,
        "addon_details": addonDetails,
        "datecreated": datecreated,
        "status": status,
        "display_from_date": displayFromDate,
        "display_to_date": displayToDate,
        "deleted": deleted,
        "addon_amount_usd": addonAmountUsd,
        "discount": discount,
        "discountininr": discountInInr,
        "afterdiscountamtinr": afterDiscountAmtInInr,
        "discountinusd": discountInUsd,
        "afterdiscountamtusd": afterDiscountAmtInUsd,
        "addon_category": addonCategory,
      };
}
