// To parse this JSON data, do
//
//     final getMatchesResponseModel = getMatchesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetMatchesResponseModel getMatchesResponseModelFromJson(String str) =>
    GetMatchesResponseModel.fromJson(json.decode(str));

String getMatchesResponseModelToJson(GetMatchesResponseModel data) =>
    json.encode(data.toJson());

class GetMatchesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<MatchUserModel>? data;
  final int? count;

  GetMatchesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
    this.count,
  });

  factory GetMatchesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetMatchesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<MatchUserModel>.from(
                json["data"]!.map((x) => MatchUserModel.fromJson(x))),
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

class MatchUserModel {
  final String? registerId;
  final String? profileId;
  final String? age;
  final String? occupation;
  final String? mediumpath;
  final String? gender;
  final String? religionName;
  final String? height;
  final String? casteName;
  final String? complextion;
  final String? qualification;
  final String? hobbies;
  final String? diet;
  final String? heightId;
  final String? casteId;
  final String? occupationId;
  final String? qualificationId;
  final String? religionId;
  final String? stateId;
  final String? residingCity;
  final String? idvVerified;
  final String? profileName;
  final String? createddate;
  final String? relname;
  final String? starId;
  final String? raasiId;
  final String? maritialstatus;
  final String? gothram;
  final String? cityName;
  final String? starname;
  final String? annualincome;
  final String? raasi;
  final String? income;
  final String? about;
  final int? fev;
  final String? path;
  final String? partnerdeno;
  final String? status;

  MatchUserModel(
      {this.registerId,
      this.profileId,
      this.age,
      this.occupation,
      this.mediumpath,
      this.gender,
      this.religionName,
      this.height,
      this.casteName,
      this.complextion,
      this.qualification,
      this.hobbies,
      this.diet,
      this.heightId,
      this.casteId,
      this.occupationId,
      this.qualificationId,
      this.religionId,
      this.stateId,
      this.residingCity,
      this.idvVerified,
      this.profileName,
      this.createddate,
      this.relname,
      this.starId,
      this.raasiId,
      this.maritialstatus,
      this.gothram,
      this.cityName,
      this.starname,
      this.annualincome,
      this.raasi,
      this.income,
      this.about,
      this.fev,
      this.partnerdeno,
      this.path,
      this.status});

  factory MatchUserModel.fromJson(Map<String, dynamic> json) => MatchUserModel(
        registerId: json["register_id"],
        profileId: json["profile_id"],
        age: json["age"],
        occupation: json["occupation"],
        mediumpath: json["mediumpath"],
        gender: json["gender"],
        religionName: json["religion_name"],
        height: json["height"],
        casteName: json["caste_name"],
        complextion: json["complextion"],
        qualification: json["qualification"],
        hobbies: json["hobbies"],
        diet: json["diet"],
        heightId: json["height_id"],
        casteId: json["caste_id"],
        occupationId: json["occupation_id"],
        qualificationId: json["qualification_id"],
        religionId: json["religion_id"],
        stateId: json["state_id"],
        residingCity: json["residing_city"],
        idvVerified: json["idv_verified"],
        profileName: json["profile_name"],
        createddate: json["createddate"],
        relname: json["relname"],
        starId: json["star_id"],
        raasiId: json["raasi_id"],
        maritialstatus: json["maritialstatus"],
        gothram: json["gothram"],
        cityName: json["city_name"],
        starname: json["starname"],
        annualincome: json["annualincome"],
        raasi: json["raasi"],
        income: json["income"],
        about: json["about"],
        fev: json["fev"],
        path: json['path'],
        partnerdeno: json['partnerdeno'],
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {
        "register_id": registerId,
        "profile_id": profileId,
        "age": age,
        "occupation": occupation,
        "mediumpath": mediumpath,
        "gender": gender,
        "religion_name": religionName,
        "height": height,
        "caste_name": casteName,
        "complextion": complextion,
        "qualification": qualification,
        "hobbies": hobbies,
        "diet": diet,
        "height_id": heightId,
        "caste_id": casteId,
        "occupation_id": occupationId,
        "qualification_id": qualificationId,
        "religion_id": religionId,
        "state_id": stateId,
        "residing_city": residingCity,
        "idv_verified": idvVerified,
        "profile_name": profileName,
        "createddate": createddate,
        "relname": relname,
        "star_id": starId,
        "raasi_id": raasiId,
        "maritialstatus": maritialstatus,
        "gothram": gothram,
        "city_name": cityName,
        "starname": starname,
        "annualincome": annualincome,
        "raasi": raasi,
        "income": income,
        "about": about,
        "fev": fev,
        'path': path,
        'partnerdeno': partnerdeno,
        'status': status
      };
}
