// To parse this JSON data, do
//
//     final sendEmailOtpResponseModel = sendEmailOtpResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

SendEmailOtpResponseModel sendEmailOtpResponseModelFromJson(String str) =>
    SendEmailOtpResponseModel.fromJson(json.decode(str));

String sendEmailOtpResponseModelToJson(SendEmailOtpResponseModel data) =>
    json.encode(data.toJson());

class SendEmailOtpResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<OTPResponseModel>? data;

  SendEmailOtpResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory SendEmailOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      SendEmailOtpResponseModel(
        status: json["status"],
        // errorDetails: json["errorDetails"] == null
        //     ? []
        //     : List<PPAPIErrorModel>.from(
        //         json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<OTPResponseModel>.from(
                json["data"]!.map((x) => OTPResponseModel.fromJson(x))),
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

class OTPResponseModel {
  final String? msg;
  final int? otp;
  final String? success;

  OTPResponseModel({
    this.msg,
    this.otp,
    this.success
  });

  factory OTPResponseModel.fromJson(Map<String, dynamic> json) =>
      OTPResponseModel(
        msg: json["msg"],
        otp: json["otp"],
        success: json['success'],
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "otp": otp,
        "success":"success",
      };
}
