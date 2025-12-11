// To parse this JSON data, do
//
//     final privacyUpdateResponseModel = privacyUpdateResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

PrivacyUpdateResponseModel privacyUpdateResponseModelFromJson(String str) =>
    PrivacyUpdateResponseModel.fromJson(json.decode(str));

String privacyUpdateResponseModelToJson(PrivacyUpdateResponseModel data) =>
    json.encode(data.toJson());

class PrivacyUpdateResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<PrivacyUpdateResult>? data;

  PrivacyUpdateResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory PrivacyUpdateResponseModel.fromJson(Map<String, dynamic> json) =>
      PrivacyUpdateResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<PrivacyUpdateResult>.from(
                json["data"]!.map((x) => PrivacyUpdateResult.fromJson(x))),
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

class PrivacyUpdateResult {
  final int? privacy;

  PrivacyUpdateResult({
    this.privacy,
  });

  factory PrivacyUpdateResult.fromJson(Map<String, dynamic> json) =>
      PrivacyUpdateResult(
        privacy: json["privacy"],
      );

  Map<String, dynamic> toJson() => {
        "privacy": privacy,
      };
}
