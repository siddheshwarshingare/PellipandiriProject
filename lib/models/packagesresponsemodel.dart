import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

// To parse this JSON data, do
//
//     final packagesResponseModel = packagesResponseModelFromJson(jsonString);

PackagesResponseModel packagesResponseModelFromJson(String str) =>
    PackagesResponseModel.fromJson(json.decode(str));

String packagesResponseModelToJson(PackagesResponseModel data) =>
    json.encode(data.toJson());

class PackagesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<PackageModel>? data;

  PackagesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory PackagesResponseModel.fromJson(Map<String, dynamic> json) =>
      PackagesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<PackageModel>.from(
                json["data"]!.map((x) => PackageModel.fromJson(x))),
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

class PackageModel {
  final String? packageName;
  final String? packageId;
  final List<Plan>? plans;

  PackageModel({
    this.packageName,
    this.packageId,
    this.plans,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) => PackageModel(
        packageName: json["PackageName"],
        packageId: json["Package_id"],
        plans: json["plans"] == null
            ? []
            : List<Plan>.from(json["plans"]!.map((x) => Plan.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "PackageName": packageName,
        "Package_id": packageId,
        "plans": plans == null
            ? []
            : List<dynamic>.from(plans!.map((x) => x.toJson())),
      };
}

class Plan {
  final String? scId;
  final String? schemeTitle;
  final List<String>? schemeDetails;
  final String? schemeValidDesc;
  final String? discountininr;
  final String? schemeAmount;
  final String? afterdiscountamtinr;
  final String? contactLimit;
  final String? packageStoreId; // Added package_store_id field

  Plan({
    this.scId,
    this.schemeTitle,
    this.schemeDetails,
    this.schemeValidDesc,
    this.discountininr,
    this.schemeAmount,
    this.afterdiscountamtinr,
    this.contactLimit,
    this.packageStoreId, // New field
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      scId: json["sc_id"],
      schemeTitle: json["scheme_title"],
      schemeDetails: json["scheme_details"] == null
          ? []
          : List<String>.from(json["scheme_details"]!.map((x) => x)),
      schemeValidDesc: json["scheme_valid_desc"],
      discountininr: json["discountininr"],
      schemeAmount: json["scheme_amount"],
      afterdiscountamtinr: json["afterdiscountamtinr"],
      contactLimit: json["contact_limit"],
      packageStoreId: json["package_store_id"],
    );
  }

  Map<String, dynamic> toJson() => {
        "sc_id": scId,
        "scheme_title": schemeTitle,
        "scheme_details": schemeDetails == null
            ? []
            : List<dynamic>.from(schemeDetails!.map((x) => x)),
        "scheme_valid_desc": schemeValidDesc,
        "discountininr": discountininr,
        "scheme_amount": schemeAmount,
        "afterdiscountamtinr": afterdiscountamtinr,
        "contact_limit": contactLimit,
        "package_store_id":
            packageStoreId, // New field included in serialization
      };
}

// To parse this JSON data, do
//
//     final comparePackageModel = comparePackageModelFromJson(jsonString);

ComparePackageModel comparePackageModelFromJson(String str) =>
    ComparePackageModel.fromJson(json.decode(str));

String comparePackageModelToJson(ComparePackageModel data) =>
    json.encode(data.toJson());

class ComparePackageModel {
  final String feature;
  final bool free;
  final bool subhasankalpam;
  final bool pasupuparani;
  final bool kalyanathilakam;

  ComparePackageModel({
    required this.feature,
    required this.free,
    required this.subhasankalpam,
    required this.pasupuparani,
    required this.kalyanathilakam,
  });

  factory ComparePackageModel.fromJson(Map<String, dynamic> json) =>
      ComparePackageModel(
        feature: json["feature"],
        free: json["free"],
        subhasankalpam: json["subhasankalpam"],
        pasupuparani: json["pasupuparani"],
        kalyanathilakam: json["kalyanathilakam"],
      );

  Map<String, dynamic> toJson() => {
        "feature": feature,
        "free": free,
        "subhasankalpam": subhasankalpam,
        "pasupuparani": pasupuparani,
        "kalyanathilakam": kalyanathilakam,
      };
}
