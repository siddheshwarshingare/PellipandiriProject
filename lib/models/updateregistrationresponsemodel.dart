// To parse this JSON data, do
//
//     final updateRegistrationResponseModel = updateRegistrationResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

UpdateRegistrationResponseModel updateRegistrationResponseModelFromJson(
        String str) =>
    UpdateRegistrationResponseModel.fromJson(json.decode(str));

String updateRegistrationResponseModelToJson(
        UpdateRegistrationResponseModel data) =>
    json.encode(data.toJson());

class UpdateRegistrationResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<UpdateRegistationData>? data;

  UpdateRegistrationResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory UpdateRegistrationResponseModel.fromJson(Map<String, dynamic> json) =>
      UpdateRegistrationResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<UpdateRegistationData>.from(
                json["data"]!.map((x) => UpdateRegistationData.fromJson(x))),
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

class UpdateRegistationData {
  final String? regId;

  UpdateRegistationData({
    this.regId,
  });

  factory UpdateRegistationData.fromJson(Map<String, dynamic> json) =>
      UpdateRegistationData(
        regId: (json["reg_id"] == null) ? (json["id"]) : json["reg_id"],
      );

  Map<String, dynamic> toJson() => {
        "reg_id": regId,
      };
}
