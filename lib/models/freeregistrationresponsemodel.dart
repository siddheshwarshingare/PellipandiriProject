// To parse this JSON data, do
//
//     final freeRegistrationResponse = freeRegistrationResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

FreeRegistrationResponse freeRegistrationResponseFromJson(String str) =>
    FreeRegistrationResponse.fromJson(json.decode(str));

String freeRegistrationResponseToJson(FreeRegistrationResponse data) =>
    json.encode(data.toJson());

class FreeRegistrationResponse {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<RegistrationResponse>? data;

  FreeRegistrationResponse({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory FreeRegistrationResponse.fromJson(Map<String, dynamic> json) =>
      FreeRegistrationResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<RegistrationResponse>.from(
                json["data"]!.map((x) => RegistrationResponse.fromJson(x))),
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

class RegistrationResponse {
  final String? registerId;
  final String? profileId;

  RegistrationResponse({
    this.registerId,
    this.profileId,
  });

  factory RegistrationResponse.fromJson(Map<String, dynamic> json) =>
      RegistrationResponse(
        registerId: json["register_id"],
        profileId: json["profile_id"],
      );

  Map<String, dynamic> toJson() => {
        "register_id": registerId,
        "profile_id": profileId,
      };
}
