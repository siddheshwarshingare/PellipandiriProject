// To parse this JSON data, do
//
//     final sendPersonalMessageResponseModel = sendPersonalMessageResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/models/getpersonalmessagesresponsemodel.dart';
import 'package:pellipandiri/services/apiservice.dart';

SendPersonalMessageResponseModel sendPersonalMessageResponseModelFromJson(
        String str) =>
    SendPersonalMessageResponseModel.fromJson(json.decode(str));

String sendPersonalMessageResponseModelToJson(
        SendPersonalMessageResponseModel data) =>
    json.encode(data.toJson());

class SendPersonalMessageResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ChatMessageModel>? chatdata;

  SendPersonalMessageResponseModel({
    this.status,
    this.errorDetails,
    this.chatdata,
  });

  factory SendPersonalMessageResponseModel.fromJson(
          Map<String, dynamic> json) =>
      SendPersonalMessageResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        chatdata: json["chatdata"] == null
            ? []
            : List<ChatMessageModel>.from(
                json["chatdata"]!.map((x) => ChatMessageModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "chatdata": chatdata == null
            ? []
            : List<dynamic>.from(chatdata!.map((x) => x.toJson())),
      };
}
