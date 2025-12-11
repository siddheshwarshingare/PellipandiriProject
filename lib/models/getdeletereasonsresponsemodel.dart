// To parse this JSON data, do
//
//     final getDeleteReasonsResponseModel = getDeleteReasonsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetDeleteReasonsResponseModel getDeleteReasonsResponseModelFromJson(
        String str) =>
    GetDeleteReasonsResponseModel.fromJson(json.decode(str));

String getDeleteReasonsResponseModelToJson(
        GetDeleteReasonsResponseModel data) =>
    json.encode(data.toJson());

class GetDeleteReasonsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<Map<String, String>>? data;

  GetDeleteReasonsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetDeleteReasonsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetDeleteReasonsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<Map<String, String>>.from(json["data"]!.map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, String>(k, v)))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))),
      };
}
