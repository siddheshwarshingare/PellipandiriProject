// To parse this JSON data, do
//
//     final termsPolicyResponse = termsPolicyResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

TermsPolicyResponse termsPolicyResponseFromJson(String str) =>
    TermsPolicyResponse.fromJson(json.decode(str));

String termsPolicyResponseToJson(TermsPolicyResponse data) =>
    json.encode(data.toJson());

class TermsPolicyResponse {
  final int status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ContentData>? data;

  TermsPolicyResponse({
    required this.status,
    required this.errorDetails,
    required this.data,
  });

  factory TermsPolicyResponse.fromJson(Map<String, dynamic> json) =>
      TermsPolicyResponse(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<ContentData>.from(
                json["data"].map((x) => ContentData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ContentData {
  final String title;
  final String content;
  final String priority;

  ContentData({
    required this.title,
    required this.content,
    required this.priority,
  });

  factory ContentData.fromJson(Map<String, dynamic> json) => ContentData(
        title: json["title"],
        content: json["content"],
        priority: json["priority"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "content": content,
        "priority": priority,
      };
}
