// To parse this JSON data, do
//
//     final getCaptchaResponseModel = getCaptchaResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetCaptchaResponseModel getCaptchaResponseModelFromJson(String str) =>
    GetCaptchaResponseModel.fromJson(json.decode(str));

String getCaptchaResponseModelToJson(GetCaptchaResponseModel data) =>
    json.encode(data.toJson());

class GetCaptchaResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CaptchaModel>? data;

  GetCaptchaResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetCaptchaResponseModel.fromJson(Map<String, dynamic> json) =>
      GetCaptchaResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CaptchaModel>.from(
                json["data"]!.map((x) => CaptchaModel.fromJson(x))),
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

class CaptchaModel {
  final String? captcha;

  CaptchaModel({
    this.captcha,
  });

  factory CaptchaModel.fromJson(Map<String, dynamic> json) => CaptchaModel(
        captcha: json["captcha"],
      );

  Map<String, dynamic> toJson() => {
        "captcha": captcha,
      };
}
