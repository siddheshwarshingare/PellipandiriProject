// To parse this JSON data, do
//
//     final browseProfileResponseModel = browseProfileResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

BrowseProfileResponseModel browseProfileResponseModelFromJson(String str) =>
    BrowseProfileResponseModel.fromJson(json.decode(str));

String browseProfileResponseModelToJson(BrowseProfileResponseModel data) =>
    json.encode(data.toJson());

class BrowseProfileResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<BrowseProfileModel>? data;
  final int? count;

  BrowseProfileResponseModel({
    this.status,
    this.errorDetails,
    this.data,
    this.count,
  });

  factory BrowseProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      BrowseProfileResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<BrowseProfileModel>.from(
                json["data"]!.map((x) => BrowseProfileModel.fromJson(x))),
        count: json["count"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "count": count,
      };
}
// To parse this JSON data, do
//
//     final browseProfileModel = browseProfileModelFromJson(jsonString);

BrowseProfileModel browseProfileModelFromJson(String str) =>
    BrowseProfileModel.fromJson(json.decode(str));

String browseProfileModelToJson(BrowseProfileModel data) =>
    json.encode(data.toJson());

class BrowseProfileModel {
  final String? registerId;
  final String? profileId;
  final String? occupation;
  final String? mediumpath;
  final String? casteName;
  final String? gender;
  final String? age;

  BrowseProfileModel({
    this.registerId,
    this.profileId,
    this.occupation,
    this.mediumpath,
    this.casteName,
    this.gender,
    this.age,
  });

  factory BrowseProfileModel.fromJson(Map<String, dynamic> json) =>
      BrowseProfileModel(
        registerId: json["register_id"],
        profileId: json["profile_id"],
        occupation: json["occupation"],
        mediumpath: json["mediumpath"],
        casteName: json["caste_name"],
        gender: json["gender"],
        age: json["age"],
      );

  Map<String, dynamic> toJson() => {
        "register_id": registerId,
        "profile_id": profileId,
        "occupation": occupation,
        "mediumpath": mediumpath,
        "caste_name": casteName,
        "gender": gender,
        "age": age,
      };
}
