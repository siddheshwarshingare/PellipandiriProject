// To parse this JSON data, do
//
//     final getPrivacyDataResponseModel = getPrivacyDataResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetPrivacyDataResponseModel getPrivacyDataResponseModelFromJson(String str) =>
    GetPrivacyDataResponseModel.fromJson(json.decode(str));

String getPrivacyDataResponseModelToJson(GetPrivacyDataResponseModel data) =>
    json.encode(data.toJson());

class GetPrivacyDataResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<PrivacyDataModel>? data;

  GetPrivacyDataResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetPrivacyDataResponseModel.fromJson(Map<String, dynamic> json) =>
      GetPrivacyDataResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<PrivacyDataModel>.from(
                json["data"]!.map((x) => PrivacyDataModel.fromJson(x))),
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

class PrivacyDataModel {
  final String? mp;
  final String? pp;
  final String? hp;
  final String? view;

  PrivacyDataModel({
    this.mp,
    this.pp,
    this.hp,
    this.view,
  });

  factory PrivacyDataModel.fromJson(Map<String, dynamic> json) =>
      PrivacyDataModel(
        mp: json["mp"],
        pp: json["pp"],
        hp: json["hp"],
        view: json["view"],
      );

  Map<String, dynamic> toJson() => {
        "mp": mp,
        "pp": pp,
        "hp": hp,
        "view": view,
      };
}

// To parse this JSON data, do
//
//     final getAccountStatusResponseModel = getAccountStatusResponseModelFromJson(jsonString);

GetAccountStatusResponseModel getAccountStatusResponseModelFromJson(
        String str) =>
    GetAccountStatusResponseModel.fromJson(json.decode(str));

String getAccountStatusResponseModelToJson(
        GetAccountStatusResponseModel data) =>
    json.encode(data.toJson());

class GetAccountStatusResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<AccountStatusModel>? data;

  GetAccountStatusResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetAccountStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      GetAccountStatusResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<AccountStatusModel>.from(
                json["data"]!.map((x) => AccountStatusModel.fromJson(x))),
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

class AccountStatusModel {
  final String? active;
  final String? status;
  final String? delete;
  final String? unhide;

  AccountStatusModel({
    this.active,
    this.status,
    this.delete,
    this.unhide,
  });

  factory AccountStatusModel.fromJson(Map<String, dynamic> json) =>
      AccountStatusModel(
        active: json["active"],
        status: json["status"],
        delete: json["delete"],
        unhide: json["unhide"],
      );

  Map<String, dynamic> toJson() => {
        "active": active,
        "status": status,
        "delete": delete,
        "unhide": unhide,
      };
}
