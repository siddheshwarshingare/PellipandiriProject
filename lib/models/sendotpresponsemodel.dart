// To parse this JSON data, do
//
//     final sendOtpResponseModel = sendOtpResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

SendOtpResponseModel sendOtpResponseModelFromJson(String str) =>
    SendOtpResponseModel.fromJson(json.decode(str));

String sendOtpResponseModelToJson(SendOtpResponseModel data) =>
    json.encode(data.toJson());

class SendOtpResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<OtpResponseModel>? data;

  SendOtpResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory SendOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      SendOtpResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<OtpResponseModel>.from(
                json["data"]!.map((x) => OtpResponseModel.fromJson(x))),
        // data: json["data"] == null
        //     ? null
        //     : OtpResponseModel.fromJson(json["data"]),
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

class OtpResponseModel {
  final int? respond;
  final String? registerId;
  final String? profileId;
  final String? success;
  final String? type;
  final String? otp;

  OtpResponseModel({
    this.respond,
    this.registerId,
    this.profileId,
    this.success,
    this.type,
    this.otp,
  });

  factory OtpResponseModel.fromJson(Map<String, dynamic> json) =>
      OtpResponseModel(
        respond: json["respond"],
        registerId: json["register_id"],
        profileId: json["profile_id"],
        success: json["success"],
        type: json["type"],
        otp: json["otp"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "respond": respond,
        "register_id": registerId,
        "profile_id": profileId,
        "success": success,
        "type": type,
        "otp": otp,
      };
}
