// To parse this JSON data, do
//
//     final getPersonalChatMessagesResponseModel = getPersonalChatMessagesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetPersonalChatMessagesResponseModel
    getPersonalChatMessagesResponseModelFromJson(String str) =>
        GetPersonalChatMessagesResponseModel.fromJson(json.decode(str));

String getPersonalChatMessagesResponseModelToJson(
        GetPersonalChatMessagesResponseModel data) =>
    json.encode(data.toJson());

class GetPersonalChatMessagesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ChatMessageModel>? data;

  GetPersonalChatMessagesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetPersonalChatMessagesResponseModel.fromJson(
          Map<String, dynamic> json) =>
      GetPersonalChatMessagesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<ChatMessageModel>.from(
                json["data"]!.map((x) => ChatMessageModel.fromJson(x))),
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

class ChatMessageModel {
  final String? messageId;
  final String? senderRegisterId;
  final String? senderProfileId;
  final String? receiverRegisterId;
  final String? receiverProfileId;
  final String? datumMessageType;
  final String? isAccept;
  final String? isDecline;
  final String? isFlag;
  final String? orgMessageId;
  String? message;
  final String? datecreated;
  final String? datereceived;
  final String? status;
  final String? isSenderTrashed;
  final String? isReceiverTrashed;
  final String? isSenderDeleted;
  final String? isReceiverDeleted;
  final String? messageType;
  final String? pmStatus;
  final String? blocktext;
  final String? blockedby;

  ChatMessageModel({
    this.messageId,
    this.senderRegisterId,
    this.senderProfileId,
    this.receiverRegisterId,
    this.receiverProfileId,
    this.datumMessageType,
    this.isAccept,
    this.isDecline,
    this.isFlag,
    this.orgMessageId,
    this.message,
    this.datecreated,
    this.datereceived,
    this.status,
    this.isSenderTrashed,
    this.isReceiverTrashed,
    this.isSenderDeleted,
    this.isReceiverDeleted,
    this.messageType,
    this.pmStatus,
    this.blocktext,
    this.blockedby,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      ChatMessageModel(
        messageId: json["message_id"],
        senderRegisterId: json["sender_register_id"],
        senderProfileId: json["sender_profile_id"],
        receiverRegisterId: json["receiver_register_id"],
        receiverProfileId: json["receiver_profile_id"],
        datumMessageType: json["message_type"],
        isAccept: json["isAccept"],
        isDecline: json["isDecline"],
        isFlag: json["isFlag"],
        orgMessageId: json["org_message_id"],
        message: json["message"],
        datecreated: json["datecreated"],
        datereceived: json["datereceived"],
        status: json["status"],
        isSenderTrashed: json["isSenderTrashed"],
        isReceiverTrashed: json["isReceiverTrashed"],
        isSenderDeleted: json["isSenderDeleted"],
        isReceiverDeleted: json["isReceiverDeleted"],
        messageType: json["messageType"],
        pmStatus: json["pm_status"],
        blocktext: json["blocktext"],
        blockedby: json["blockedby"],
      );

  Map<String, dynamic> toJson() => {
        "message_id": messageId,
        "sender_register_id": senderRegisterId,
        "sender_profile_id": senderProfileId,
        "receiver_register_id": receiverRegisterId,
        "receiver_profile_id": receiverProfileId,
        "message_type": datumMessageType,
        "isAccept": isAccept,
        "isDecline": isDecline,
        "isFlag": isFlag,
        "org_message_id": orgMessageId,
        "message": message,
        "datecreated": datecreated,
        "datereceived": datereceived,
        "status": status,
        "isSenderTrashed": isSenderTrashed,
        "isReceiverTrashed": isReceiverTrashed,
        "isSenderDeleted": isSenderDeleted,
        "isReceiverDeleted": isReceiverDeleted,
        "messageType": messageType,
        "pm_status": pmStatus,
        "blocktext": blocktext,
        "blockedby": blockedby,
      };
}
