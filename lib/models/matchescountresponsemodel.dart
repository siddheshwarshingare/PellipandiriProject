// To parse this JSON data, do
//
//     final matchesCountResponseModel = matchesCountResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

MatchesCountResponseModel matchesCountResponseModelFromJson(String str) =>
    MatchesCountResponseModel.fromJson(json.decode(str));

String matchesCountResponseModelToJson(MatchesCountResponseModel data) =>
    json.encode(data.toJson());

class MatchesCountResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CountModel>? data;

  MatchesCountResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory MatchesCountResponseModel.fromJson(Map<String, dynamic> json) =>
      MatchesCountResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CountModel>.from(
                json["data"]!.map((x) => CountModel.fromJson(x))),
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

class CountModel {
  final int? count;

  CountModel({
    this.count,
  });

  factory CountModel.fromJson(Map<String, dynamic> json) => CountModel(
        count: json["count"],
      );

  Map<String, dynamic> toJson() => {
        "count": count,
      };
}
