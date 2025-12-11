// To parse this JSON data, do
//
//     final updatePrivacyResponseModel = updatePrivacyResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

UpdatePrivacyResponseModel updatePrivacyResponseModelFromJson(String str) =>
    UpdatePrivacyResponseModel.fromJson(json.decode(str));

String updatePrivacyResponseModelToJson(UpdatePrivacyResponseModel data) =>
    json.encode(data.toJson());

class UpdatePrivacyResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<PrivacyUpdateResult>? data;

  UpdatePrivacyResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory UpdatePrivacyResponseModel.fromJson(Map<String, dynamic> json) =>
      UpdatePrivacyResponseModel(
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
