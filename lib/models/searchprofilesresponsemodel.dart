// To parse this JSON data, do
//
//     final searchProfilesResponseModel = searchProfilesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

SearchProfilesResponseModel searchProfilesResponseModelFromJson(String str) =>
    SearchProfilesResponseModel.fromJson(json.decode(str));

String searchProfilesResponseModelToJson(SearchProfilesResponseModel data) =>
    json.encode(data.toJson());

class SearchProfilesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SearchProfileModel>? data;

  SearchProfilesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory SearchProfilesResponseModel.fromJson(Map<String, dynamic> json) =>
      SearchProfilesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SearchProfileModel>.from(
                json["data"]!.map((x) => SearchProfileModel.fromJson(x))),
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

class SearchProfileModel {
  final String? registerId;
  final String? profileId;
  final String? age;
  final String? height;
  final String? profileName;
  final String? occupation;
  final String? relname;
  final String? bplace;
  final String? casteName;
  final String? mediumpath;
  final String? qualification;
  final String? isprotected;
  final String? gender;
  final String? status;
  final String? locationName;
  final String? adons_id;
  final String? path;
  final String? pstatus;
  final String? memberstatus;
  final String? photoprivacy;

  SearchProfileModel({
    this.registerId,
    this.profileId,
    this.age,
    this.height,
    this.profileName,
    this.occupation,
    this.relname,
    this.bplace,
    this.casteName,
    this.mediumpath,
    this.qualification,
    this.isprotected,
    this.gender,
    this.status,
    this.locationName,
    this.adons_id,
    this.path,
    this.pstatus,
    this.memberstatus,
    this.photoprivacy,
  });

  factory SearchProfileModel.fromJson(Map<String, dynamic> json) =>
      SearchProfileModel(
        registerId: json["register_id"],
        profileId: json["profile_id"],
        age: json["age"],
        height: json["height"],
        profileName: json["profile_name"],
        occupation: json["occupation"],
        relname: json["relname"],
        bplace: json["bplace"],
        casteName: json["caste_name"],
        mediumpath: json["mediumpath"],
        qualification: json["qualification"],
        isprotected: json["isprotected"],
        gender: json["gender"],
        status: json["status"],
        locationName: json["city_name"],
        adons_id: json["adons_id"],
        path: json["path"],
        pstatus: json["pstatus"],
        memberstatus: json["member_status"],
        photoprivacy: json["photoprivacy"],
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
        "mediumpath": mediumpath,
        "qualification": qualification,
        "isprotected": isprotected,
        "gender": gender,
        "status": status,
        "city_name": locationName,
        "adons_id": adons_id,
        "path": path,
        "pstatus": pstatus,
        "member_status": memberstatus,
        "photoprivacy": photoprivacy,
      };
}
