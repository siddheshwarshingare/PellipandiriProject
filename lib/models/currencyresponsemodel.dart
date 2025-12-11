// To parse this JSON data, do
//
//     final currencyResponseModel = currencyResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

CurrencyResponseModel currencyResponseModelFromJson(String str) =>
    CurrencyResponseModel.fromJson(json.decode(str));

String currencyResponseModelToJson(CurrencyResponseModel data) =>
    json.encode(data.toJson());

class CurrencyResponseModel {
  final int status;
  final List<PPAPIErrorModel> errorDetails;
  final List<Map<String, String>> data;

  CurrencyResponseModel({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory CurrencyResponseModel.fromJson(Map<String, dynamic> json) =>
      CurrencyResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: List<Map<String, String>>.from(json["data"].map(
            (x) => Map.from(x).map((k, v) => MapEntry<String, String>(k, v)))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": List<dynamic>.from(errorDetails.map((x) => x)),
        "data": List<dynamic>.from(data.map(
            (x) => Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))),
      };
}
