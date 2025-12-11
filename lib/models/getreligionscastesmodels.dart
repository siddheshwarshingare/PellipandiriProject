// To parse this JSON data, do
//
//     final religionsResponseModel = religionsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

ReligionsResponseModel religionsResponseModelFromJson(String str) =>
    ReligionsResponseModel.fromJson(json.decode(str));

String religionsResponseModelToJson(ReligionsResponseModel data) =>
    json.encode(data.toJson());

class ReligionsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ReligionModel>? data;

  ReligionsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory ReligionsResponseModel.fromJson(Map<String, dynamic> json) =>
      ReligionsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<ReligionModel>.from(
                json["data"]!.map((x) => ReligionModel.fromJson(x))),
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

class ReligionModel {
  final String? valueId;
  final String? labelName;

  ReligionModel({
    this.valueId,
    this.labelName,
  });

  factory ReligionModel.fromJson(Map<String, dynamic> json) => ReligionModel(
        valueId: json["religion_id"],
        labelName: json["religion_name"],
      );

  Map<String, dynamic> toJson() => {
        "religion_id": valueId,
        "religion_name": labelName,
      };
}

DenominationsResponseModel denominationsResponseModelFromJson(String str) =>
    DenominationsResponseModel.fromJson(json.decode(str));

String denominationsResponseModelToJson(DenominationsResponseModel data) =>
    json.encode(data.toJson());

class DenominationsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SubCasteModel>? data;

  DenominationsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory DenominationsResponseModel.fromJson(Map<String, dynamic> json) =>
      DenominationsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SubCasteModel>.from(
                json["data"]!.map((x) => SubCasteModel.fromJson(x))),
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

class SubCasteModel {
  final String? denominationId;
  final String? denomination;

  SubCasteModel({
    this.denominationId,
    this.denomination,
  });

  factory SubCasteModel.fromJson(Map<String, dynamic> json) => SubCasteModel(
        denominationId: json["denomination_id"],
        denomination: json["denomination"],
      );

  Map<String, dynamic> toJson() => {
        "denomination_id": denominationId,
        "denomination": denomination,
      };
}

CasteResponseModel casteResponseModelFromJson(String str) =>
    CasteResponseModel.fromJson(json.decode(str));

String casteResponseModelToJson(CasteResponseModel data) =>
    json.encode(data.toJson());

class CasteResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CasteModel>? data;

  CasteResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory CasteResponseModel.fromJson(Map<String, dynamic> json) =>
      CasteResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CasteModel>.from(
                json["data"]!.map((x) => CasteModel.fromJson(x))),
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

class CasteModel {
  final String? casteId;
  final String? casteName;
  final String? religionId;

  CasteModel({
    this.casteId,
    this.casteName,
    this.religionId,
  });

  factory CasteModel.fromJson(Map<String, dynamic> json) => CasteModel(
        casteId: json["caste_id"],
        casteName: json["caste_name"]
            ?.replaceAll('/', '-'), // Remove '/' from casteName
        religionId: json["religion_id"],
      );

  Map<String, dynamic> toJson() => {
        "caste_id": casteId,
        "caste_name": casteName,
        "religion_id": religionId,
      };
}
