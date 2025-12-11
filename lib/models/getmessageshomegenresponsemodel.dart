// To parse this JSON data, do
//
//     final getMessagesHomeGenResponseModel = getMessagesHomeGenResponseModelFromJson(jsonString);

// To parse this JSON data, do
//
//     final getMessagesHomeGenResponseModel = getMessagesHomeGenResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetMessagesHomeGenResponseModel getMessagesHomeGenResponseModelFromJson(
        String str) =>
    GetMessagesHomeGenResponseModel.fromJson(json.decode(str));

String getMessagesHomeGenResponseModelToJson(
        GetMessagesHomeGenResponseModel data) =>
    json.encode(data.toJson());

class GetMessagesHomeGenResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<Map<String, int>>? data;

  GetMessagesHomeGenResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetMessagesHomeGenResponseModel.fromJson(Map<String, dynamic> json) =>
      GetMessagesHomeGenResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<Map<String, int>>.from(json["data"]!.map(
                (x) => Map.from(x).map((k, v) => MapEntry<String, int>(k, v)))),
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
