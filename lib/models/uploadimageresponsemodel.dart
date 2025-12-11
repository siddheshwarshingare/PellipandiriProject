// To parse this JSON data, do
//
//     final uploadImageResponseModel = uploadImageResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

// To parse this JSON data, do
//
//     final uploadSuccessStoryResponseModel = uploadSuccessStoryResponseModelFromJson(jsonString);

UploadSuccessStoryResponseModel uploadSuccessStoryResponseModelFromJson(
        String str) =>
    UploadSuccessStoryResponseModel.fromJson(json.decode(str));

String uploadSuccessStoryResponseModelToJson(
        UploadSuccessStoryResponseModel data) =>
    json.encode(data.toJson());

class UploadSuccessStoryResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SuccessStoryMessageModel>? data;
  UploadSuccessStoryResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory UploadSuccessStoryResponseModel.fromJson(Map<String, dynamic> json) =>
      UploadSuccessStoryResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SuccessStoryMessageModel>.from(
                json["data"]!.map((x) => SuccessStoryMessageModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}

class SuccessStoryMessageModel {
  final String? message;

  SuccessStoryMessageModel({
    this.message,
  });

  factory SuccessStoryMessageModel.fromJson(Map<String, dynamic> json) =>
      SuccessStoryMessageModel(
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}

UploadImageResponseModel uploadImageResponseModelFromJson(String str) =>
    UploadImageResponseModel.fromJson(json.decode(str));

String uploadImageResponseModelToJson(UploadImageResponseModel data) =>
    json.encode(data.toJson());

class UploadImageResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<UploadImagesData>? data;

  UploadImageResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory UploadImageResponseModel.fromJson(Map<String, dynamic> json) =>
      UploadImageResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<UploadImagesData>.from(
                json["data"]!.map((x) => UploadImagesData.fromJson(x))),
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

// class UploadSuccessData {
//   final int? upload;
//   final String? memberStatus;
//   final int? photocount;
//   final String? photoId;
//   final String? photoPath;
//   final String? mediumPath;
//   final String? thumbPath;
//   final String? isdefault;
//   final String? ishidden;
//   final String? status;
//   final String? deleted;
//   final String? message;

//   UploadSuccessData({
//     this.upload,
//     this.memberStatus,
//     this.photocount,
//     this.photoId,
//     this.photoPath,
//     this.mediumPath,
//     this.thumbPath,
//     this.isdefault,
//     this.ishidden,
//     this.status,
//     this.deleted,
//     this.message,
//   });

//   factory UploadSuccessData.fromJson(Map<String, dynamic> json) =>
//       UploadSuccessData(
//         upload: json["upload"],
//         memberStatus: json["member_status"],
//         photocount: json["photocount"],
//         photoId: json["photo_id"],
//         photoPath: json["photo_path"],
//         mediumPath: json["medium_path"],
//         thumbPath: json["thumb_path"],
//         isdefault: json["isdefault"],
//         ishidden: json["ishidden"],
//         status: json["status"],
//         deleted: json["deleted"],
//         message: json["message"],
//       );

//   Map<String, dynamic> toJson() => {
//         "upload": upload,
//         "member_status": memberStatus,
//         "photocount": photocount,
//         "photo_id": photoId,
//         "photo_path": photoPath,
//         "medium_path": mediumPath,
//         "thumb_path": thumbPath,
//         "isdefault": isdefault,
//         "ishidden": ishidden,
//         "status": status,
//         "deleted": deleted,
//         "message": message,
//       };
// }
// To parse this JSON data, do
//
//     final uploadSuccessData = uploadSuccessDataFromJson(jsonString);

UploadImagesData uploadSuccessDataFromJson(String str) =>
    UploadImagesData.fromJson(json.decode(str));

String uploadSuccessDataToJson(UploadImagesData data) =>
    json.encode(data.toJson());

class UploadImagesData {
  final String? upload;
  final String? memberStatus;
  final int? prPhotocount;
  final String? prPhotoId;
  final String? prPhotoPath;
  final String? prMediumPath;
  final String? prThumbPath;
  final String? prIsdefault;
  final String? prIshidden;
  final String? prStatus;
  final String? prDeleted;
  final String? prMessage;
  final String? horopath;
  final String? hrIsprotected;
  final String? hrIshidden;
  final String? hrStatus;
  final String? hrDeleted;
  final String? idpIdproofPath;
  final String? idpIdproofType;

  UploadImagesData({
    this.upload,
    this.memberStatus,
    this.prPhotocount,
    this.prPhotoId,
    this.prPhotoPath,
    this.prMediumPath,
    this.prThumbPath,
    this.prIsdefault,
    this.prIshidden,
    this.prStatus,
    this.prDeleted,
    this.prMessage,
    this.horopath,
    this.hrIsprotected,
    this.hrIshidden,
    this.hrStatus,
    this.hrDeleted,
    this.idpIdproofPath,
    this.idpIdproofType,
  });

  factory UploadImagesData.fromJson(Map<String, dynamic> json) =>
      UploadImagesData(
        upload: json["upload"].toString(),
        memberStatus: json["member_status"],
        prPhotocount: json["pr_photocount"],
        prPhotoId: json["pr_photo_id"],
        prPhotoPath: json["pr_photo_path"],
        prMediumPath: json["pr_medium_path"],
        prThumbPath: json["pr_thumb_path"],
        prIsdefault: json["pr_isdefault"],
        prIshidden: json["pr_ishidden"],
        prStatus: json["pr_status"],
        prDeleted: json["pr_deleted"],
        prMessage: json["pr_message"],
        horopath: json["horopath"],
        hrIsprotected: json["hr_isprotected"],
        hrIshidden: json["hr_ishidden"],
        hrStatus: json["hr_status"],
        hrDeleted: json["hr_deleted"],
        idpIdproofPath: json["idp_idproof_path"],
        idpIdproofType: json["idp_idproof_type"],
      );

  Map<String, dynamic> toJson() => {
        "upload": upload,
        "member_status": memberStatus,
        "pr_photocount": prPhotocount,
        "pr_photo_id": prPhotoId,
        "pr_photo_path": prPhotoPath,
        "pr_medium_path": prMediumPath,
        "pr_thumb_path": prThumbPath,
        "pr_isdefault": prIsdefault,
        "pr_ishidden": prIshidden,
        "pr_status": prStatus,
        "pr_deleted": prDeleted,
        "pr_message": prMessage,
        "horopath": horopath,
        "hr_isprotected": hrIsprotected,
        "hr_ishidden": hrIshidden,
        "hr_status": hrStatus,
        "hr_deleted": hrDeleted,
        "idp_idproof_path": idpIdproofPath,
        "idp_idproof_type": idpIdproofType,
      };
}
