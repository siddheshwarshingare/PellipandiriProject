// To parse this JSON data, do
//
//     final successStoriesResponse = successStoriesResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/models/homeblresponsemodel.dart';
import 'package:pellipandiri/services/apiservice.dart';

SuccessStoriesResponse successStoriesResponseFromJson(String str) =>
    SuccessStoriesResponse.fromJson(json.decode(str));

String successStoriesResponseToJson(SuccessStoriesResponse data) =>
    json.encode(data.toJson());

class SuccessStoriesResponse {
  final int status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SuccessStoryProfile>? data;

  SuccessStoriesResponse({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory SuccessStoriesResponse.fromJson(Map<String, dynamic> json) =>
      SuccessStoriesResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SuccessStoryProfile>.from(
                json["data"].map((x) => SuccessStoryProfile.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

SuccessStoryDetailsResponse successStoryDetailsResponseFromJson(String str) =>
    SuccessStoryDetailsResponse.fromJson(json.decode(str));

String successStoryDetailsResponseToJson(SuccessStoryDetailsResponse data) =>
    json.encode(data.toJson());

class SuccessStoryDetailsResponse {
  final int status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SuccessStoryDetails>? data;

  SuccessStoryDetailsResponse({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory SuccessStoryDetailsResponse.fromJson(Map<String, dynamic> json) =>
      SuccessStoryDetailsResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SuccessStoryDetails>.from(
                json["data"].map((x) => SuccessStoryDetails.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SuccessStoryDetails {
  final String? successId;
  final String? brideName;
  final String? groomName;
  final String? brideProfileid;
  final String? groomProfileid;
  final String? brideDob;
  final String? groomDob;
  final String? marraigeDate;
  final String? attachPhotoPath;
  final String? attachPhotoThumbnail;
  final String? description;

  SuccessStoryDetails({
    required this.successId,
    required this.brideName,
    required this.groomName,
    required this.brideProfileid,
    required this.groomProfileid,
    required this.brideDob,
    required this.groomDob,
    required this.marraigeDate,
    required this.attachPhotoPath,
    required this.attachPhotoThumbnail,
    required this.description,
  });

  factory SuccessStoryDetails.fromJson(Map<String, dynamic> json) =>
      SuccessStoryDetails(
        successId: json["success_id"],
        brideName: json["bride_name"],
        groomName: json["groom_name"],
        brideProfileid: json["bride_profileid"],
        groomProfileid: json["groom_profileid"],
        brideDob: json["bride_dob"],
        groomDob: json["groom_dob"],
        marraigeDate: json["marraige_date"],
        attachPhotoPath: json["attach_photo_path"],
        attachPhotoThumbnail: json["attach_photo_thumbnail"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "success_id": successId,
        "bride_name": brideName,
        "groom_name": groomName,
        "bride_profileid": brideProfileid,
        "groom_profileid": groomProfileid,
        "bride_dob": brideDob,
        "groom_dob": groomDob,
        "marraige_date": marraigeDate,
        "attach_photo_path": attachPhotoPath,
        "attach_photo_thumbnail": attachPhotoThumbnail,
        "description": description,
      };
}
