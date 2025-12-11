// To parse this JSON data, do
//
//     final getMessagesResponseModel = getMessagesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetMessagesResponseModel getMessagesResponseModelFromJson(String str) =>
    GetMessagesResponseModel.fromJson(json.decode(str));

String getMessagesResponseModelToJson(GetMessagesResponseModel data) =>
    json.encode(data.toJson());

class GetMessagesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<MessagesListData>? data;

  GetMessagesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetMessagesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetMessagesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<MessagesListData>.from(
                json["data"]!.map((x) => MessagesListData.fromJson(x))),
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

class MessagesListData {
  final List<ExpressInterestRequestModel>? chat;
  final int? count;

  MessagesListData({
    this.chat,
    this.count,
  });

  factory MessagesListData.fromJson(Map<String, dynamic> json) =>
      MessagesListData(
        chat: json["chat"] == null
            ? []
            : List<ExpressInterestRequestModel>.from(json["chat"]!
                .map((x) => ExpressInterestRequestModel.fromJson(x))),
        count: json["count"],
      );

  Map<String, dynamic> toJson() => {
        "chat": chat == null
            ? []
            : List<dynamic>.from(chat!.map((x) => x.toJson())),
        "count": count,
      };
}

class ExpressInterestRequestModel {
  final String? messageId;
  final String? senderRegisterId;
  final String? senderProfileId;
  final String? receiverRegisterId;
  final String? receiverProfileId;
  final String? message;
  final String? datecreated;
  final String? pmStatus;
  final String? isDecline;
  final String? isAccept;
  final String? status;
  final String? blocktext;
  final String? blockedby;

  ExpressInterestRequestModel({
    this.messageId,
    this.senderRegisterId,
    this.senderProfileId,
    this.receiverRegisterId,
    this.receiverProfileId,
    this.message,
    this.datecreated,
    this.pmStatus,
    this.isDecline,
    this.isAccept,
    this.status,
    this.blocktext,
    this.blockedby,
  });

  factory ExpressInterestRequestModel.fromJson(Map<String, dynamic> json) =>
      ExpressInterestRequestModel(
        messageId: json["message_id"],
        senderRegisterId: json["sender_register_id"],
        senderProfileId: json["sender_profile_id"],
        receiverRegisterId: json["receiver_register_id"],
        receiverProfileId: json["receiver_profile_id"],
        message: json["message"],
        datecreated: json["datecreated"],
        pmStatus: json["pm_status"],
        isDecline: json["isDecline"],
        isAccept: json["isAccept"],
        status: json["status"],
        blocktext: json["blocktext"],
        blockedby: json["blockedby"],
      );

  Map<String, dynamic> toJson() => {
        "message_id": messageId,
        "sender_register_id": senderRegisterId,
        "sender_profile_id": senderProfileId,
        "receiver_register_id": receiverRegisterId,
        "receiver_profile_id": receiverProfileId,
        "message": message,
        "datecreated": datecreated,
        "pm_status": pmStatus,
        "isDecline": isDecline,
        "isAccept": isAccept,
        "status": status,
        "blocktext": blocktext,
        "blockedby": blockedby,
      };
}
