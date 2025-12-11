// To parse this JSON data, do
//
//     final getDailyMatchesResponseModel = getDailyMatchesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetDailyMatchesResponseModel getDailyMatchesResponseModelFromJson(String str) =>
    GetDailyMatchesResponseModel.fromJson(json.decode(str));

String getDailyMatchesResponseModelToJson(GetDailyMatchesResponseModel data) =>
    json.encode(data.toJson());

class GetDailyMatchesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<DailyMatchModel>? data;

  GetDailyMatchesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetDailyMatchesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetDailyMatchesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<DailyMatchModel>.from(
                json["data"]!.map((x) => DailyMatchModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x.toJson())),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class DailyMatchModel {
  final String? profileId;
  final String? dob;
  final String? path;
  final String? thumbnailpath;
  final String? mediumpath;
  final String? occupation;
  final String? regid;
  final String? gender;
  final String? cityName;
  final int? verified;
  final String? dcr;
  final String? memberStatus;
  final int? fev;

  DailyMatchModel({
    this.profileId,
    this.dob,
    this.path,
    this.thumbnailpath,
    this.mediumpath,
    this.occupation,
    this.regid,
    this.gender,
    this.cityName,
    this.verified,
    this.dcr,
    this.memberStatus,
    this.fev,
  });

  factory DailyMatchModel.fromJson(Map<String, dynamic> json) =>
      DailyMatchModel(
        profileId: json["profile_id"],
        dob: json["dob"],
        path: json["path"],
        thumbnailpath: json["thumbnailpath"],
        mediumpath: json["mediumpath"],
        occupation: json["occupation"],
        regid: json["regid"],
        gender: json["gender"],
        cityName: json["city_name"],
        verified: json["verified"],
        dcr: json["dcr"],
        memberStatus: json["member_status"],
        fev: json["fev"],
      );

  Map<String, dynamic> toJson() => {
        "profile_id": profileId,
        "dob": dob,
        "path": path,
        "thumbnailpath": thumbnailpath,
        "mediumpath": mediumpath,
        "occupation": occupation,
        "regid": regid,
        "gender": gender,
        "city_name": cityName,
        "verified": verified,
        "dcr": dcr,
        "member_status": memberStatus,
        "fev": fev,
      };
}
