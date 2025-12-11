// To parse this JSON data, do
//
//     final getBlogsResponse = getBlogsResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetBlogsResponse getBlogsResponseFromJson(String str) =>
    GetBlogsResponse.fromJson(json.decode(str));

String getBlogsResponseToJson(GetBlogsResponse data) =>
    json.encode(data.toJson());

class GetBlogsResponse {
  final int status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<BlogModel>? data;

  GetBlogsResponse({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory GetBlogsResponse.fromJson(Map<String, dynamic> json) =>
      GetBlogsResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<BlogModel>.from(
                json["data"].map((x) => BlogModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x.toJson())),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class BlogModel {
  final String? enBlogId;
  final String? enBlogImage;
  final String? enBlogTitle;
  final String? enBlogDescription;

  BlogModel({
    required this.enBlogId,
    required this.enBlogImage,
    required this.enBlogTitle,
    required this.enBlogDescription,
  });

  factory BlogModel.fromJson(Map<String, dynamic> json) => BlogModel(
        enBlogId: json["en_blog_id"],
        enBlogImage: json["en_blog_image"],
        enBlogTitle: json["en_blog_title"],
        enBlogDescription: json["en_blog_description"],
      );

  Map<String, dynamic> toJson() => {
        "en_blog_id": enBlogId,
        "en_blog_image": enBlogImage,
        "en_blog_title": enBlogTitle,
        "en_blog_description": enBlogDescription,
      };
}
