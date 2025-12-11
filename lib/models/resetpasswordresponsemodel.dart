// To parse this JSON data, do
//
//     final resetPasswordResponseModel = resetPasswordResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

ResetPasswordResponseModel resetPasswordResponseModelFromJson(String str) =>
    ResetPasswordResponseModel.fromJson(json.decode(str));

String resetPasswordResponseModelToJson(ResetPasswordResponseModel data) =>
    json.encode(data.toJson());

class ResetPasswordResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ResetPasswordData>? data;

  ResetPasswordResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) =>
      ResetPasswordResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<ResetPasswordData>.from(
                json["data"].map((x) => ResetPasswordData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ResetPasswordData {
  final String? id;

  ResetPasswordData({
    this.id,
  });

  factory ResetPasswordData.fromJson(Map<String, dynamic> json) =>
      ResetPasswordData(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}
