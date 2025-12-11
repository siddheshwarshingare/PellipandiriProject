// To parse this JSON data, do
//
//     final quickSearchResponse = quickSearchResponseFromJson(jsonString);

import 'dart:convert';
import 'package:pellipandiri/services/apiservice.dart';

QuickSearchResponseModel quickSearchResponseModelFromJson(String str) =>
    QuickSearchResponseModel.fromJson(json.decode(str));

String quickSearchResponseModelToJson(QuickSearchResponseModel data) =>
    json.encode(data.toJson());

class QuickSearchResponseModel {
  final int status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<QuickSearchProfilesData>? data;

  QuickSearchResponseModel({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory QuickSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      QuickSearchResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<QuickSearchProfilesData>.from(
                json["data"].map((x) => QuickSearchProfilesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class QuickSearchProfilesData {
  final List<QuickSearchProfile> profiles;
  final int counts;

  QuickSearchProfilesData({
    required this.profiles,
    required this.counts,
  });

  factory QuickSearchProfilesData.fromJson(Map<String, dynamic> json) =>
      QuickSearchProfilesData(
        profiles: List<QuickSearchProfile>.from(
            json["profiles"].map((x) => QuickSearchProfile.fromJson(x))),
        counts: json["counts"],
      );

  Map<String, dynamic> toJson() => {
        "profiles": List<dynamic>.from(profiles.map((x) => x.toJson())),
        "counts": counts,
      };
}

class QuickSearchProfile {
  final String? registerId;
  final String? profileId;
  final String? age;
  final String? height;
  final String? profileName;
  final String? occupation;
  final String? relname;
  final String? bplace;
  final String? casteName;
  final String? path;
  final String? qualification;
  final String? isprotected;
  final String? gender;

  QuickSearchProfile({
    required this.registerId,
    required this.profileId,
    required this.age,
    required this.height,
    required this.profileName,
    required this.occupation,
    required this.relname,
    required this.bplace,
    required this.casteName,
    required this.path,
    required this.qualification,
    required this.isprotected,
    required this.gender,
  });

  factory QuickSearchProfile.fromJson(Map<String, dynamic> json) =>
      QuickSearchProfile(
        registerId: json["register_id"],
        profileId: json["profile_id"],
        age: json["age"],
        height: json["height"],
        profileName: json["profile_name"],
        occupation: json["occupation"],
        relname: json["relname"],
        bplace: json["bplace"],
        casteName: json["caste_name"],
        path: json["mediumpath"],
        qualification: json["qualification"],
        isprotected: json["isprotected"],
        gender: json["gender"],
      );

  Map<String, dynamic> toJson() => {
        "register_id": registerId,
        "profile_id": profileId,
        "age": age,
        "height": height,
        "profile_name": profileName,
        "occupation": occupation,
        "relname": relname,
        "bplace": bplace,
        "caste_name": casteName,
        "mediumpath": path,
        "qualification": qualification,
        "isprotected": isprotected,
        "gender": gender,
      };
}
