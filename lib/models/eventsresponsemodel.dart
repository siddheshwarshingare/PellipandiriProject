// To parse this JSON data, do
//
//     final eventsResponseModel = eventsResponseModelFromJson(jsonString);
// To parse this JSON data, do
//
//     final eventsResponseModel = eventsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

EventsResponseModel eventsResponseModelFromJson(String str) =>
    EventsResponseModel.fromJson(json.decode(str));

String eventsResponseModelToJson(EventsResponseModel data) =>
    json.encode(data.toJson());

class EventsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<String>? data;

  EventsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory EventsResponseModel.fromJson(Map<String, dynamic> json) =>
      EventsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<String>.from(json["data"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}
