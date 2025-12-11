// To parse this JSON data, do
//
//     final loginResponseModel = loginResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/services/apiservice.dart';

LoginResponseModel loginResponseModelFromJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) =>
    json.encode(data.toJson());

class LoginResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<UserModel>? data;

  LoginResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<UserModel>.from(
                json["data"]!.map((x) => UserModel.fromJson(x))),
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

class UserModel {
  final ProfileComplete? profileComplete;
  final String? registerId;
  final String? profileId;
  final String? name;
  final String? email;
  final String? mobile;
  final String? placeofbirth;
  final String? phoneno;
  final String? gender;
  final String? memberStatus;
  final String? pkgExp;
  final String? loginstatus;
  final String? datecreated;
  final String? ignoreList;
  final String? blockList;
  final String? casteId;
  final String? isactive;
  final String? status;
  final String? validUpto;
  final String? isEmailVerified;
  final String? isIdProofVerified;
  final int? photoPop;
  final int? memPop;
  final String? packageName;
  final String? path;
  String? thumbnailpath;
  final String? mediumpath;
  UserModel({
    this.profileComplete,
    this.registerId,
    this.profileId,
    this.name,
    this.email,
    this.mobile,
    this.placeofbirth,
    this.phoneno,
    this.gender,
    this.memberStatus,
    this.pkgExp,
    this.loginstatus,
    this.datecreated,
    this.ignoreList,
    this.blockList,
    this.casteId,
    this.isactive,
    this.status,
    this.validUpto,
    this.isEmailVerified,
    this.isIdProofVerified,
    this.photoPop,
    this.memPop,
    this.packageName,
    this.path,
    this.thumbnailpath,
    this.mediumpath,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        profileComplete: json["profileComplete"] == null
            ? null
            : ProfileComplete.fromJson(json["profileComplete"]),
        registerId: json["register_id"],
        profileId: json["profile_id"],
        name: json["name"],
        email: json["email"],
        mobile: json["mobile"],
        placeofbirth: json["placeofbirth"],
        phoneno: json["phoneno"],
        gender: json["gender"],
        memberStatus: json["member_status"],
        pkgExp: json["pkgExp"].toString(),
        loginstatus: json["loginstatus"],
        datecreated: json["datecreated"],
        ignoreList: json["ignore_list"],
        blockList: json["block_list"],
        casteId: json["caste_id"],
        isactive: json["isactive"],
        status: json["status"],
        validUpto: json["valid_upto"],
        isEmailVerified: json["is_email_verified"],
        isIdProofVerified: json["is_idProof_verified"],
        photoPop: json["photoPop"],
        memPop: json["memPop"],
        packageName: json["package_name"],
        path: json["path"],
        thumbnailpath: json["thumbnailpath"],
        mediumpath: json["mediumpath"],
      );

  Map<String, dynamic> toJson() => {
        "profileComplete": profileComplete?.toJson(),
        "register_id": registerId,
        "profile_id": profileId,
        "name": name,
        "email": email,
        "mobile": mobile,
        "placeofbirth": placeofbirth,
        "phoneno": phoneno,
        "gender": gender,
        "member_status": memberStatus,
        "pkgExp": pkgExp,
        "loginstatus": loginstatus,
        "datecreated": datecreated,
        "ignore_list": ignoreList,
        "block_list": blockList,
        "caste_id": casteId,
        "isactive": isactive,
        "status": status,
        "valid_upto": validUpto,
        "is_email_verified": isEmailVerified,
        "is_idProof_verified": isIdProofVerified,
        "photoPop": photoPop,
        "memPop": memPop,
        "package_name": packageName,
        "path": path,
        "thumbnailpath": thumbnailpath,
        "mediumpath": mediumpath,
      };
}
