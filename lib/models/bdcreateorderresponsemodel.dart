// To parse this JSON data, do
//
//     final bdCreateOrderResponseModel = bdCreateOrderResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/models/loginsuccessresponse.dart';

BDCreateOrderResponseModel bdCreateOrderResponseModelFromJson(String str) =>
    BDCreateOrderResponseModel.fromJson(json.decode(str));

String bdCreateOrderResponseModelToJson(BDCreateOrderResponseModel data) =>
    json.encode(data.toJson());

class BDCreateOrderResponseModel {
  final String objectid;
  final String orderid;
  final String bdorderid;
  final String mercid;
  final DateTime orderDate;
  final String amount;
  final String currency;
  final String ru;
  final AdditionalInfo additionalInfo;
  final String itemcode;
  final DateTime createdon;
  final String nextStep;
  final List<Link> links;
  final String status;

  BDCreateOrderResponseModel({
    required this.objectid,
    required this.orderid,
    required this.bdorderid,
    required this.mercid,
    required this.orderDate,
    required this.amount,
    required this.currency,
    required this.ru,
    required this.additionalInfo,
    required this.itemcode,
    required this.createdon,
    required this.nextStep,
    required this.links,
    required this.status,
  });

  factory BDCreateOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      BDCreateOrderResponseModel(
        objectid: json["objectid"],
        orderid: json["orderid"],
        bdorderid: json["bdorderid"],
        mercid: json["mercid"],
        orderDate: DateTime.parse(json["order_date"]),
        amount: json["amount"],
        currency: json["currency"],
        ru: json["ru"],
        additionalInfo: AdditionalInfo.fromJson(json["additional_info"]),
        itemcode: json["itemcode"],
        createdon: DateTime.parse(json["createdon"]),
        nextStep: json["next_step"],
        links: List<Link>.from(json["links"].map((x) => Link.fromJson(x))),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "objectid": objectid,
        "orderid": orderid,
        "bdorderid": bdorderid,
        "mercid": mercid,
        "order_date": orderDate.toIso8601String(),
        "amount": amount,
        "currency": currency,
        "ru": ru,
        "additional_info": additionalInfo.toJson(),
        "itemcode": itemcode,
        "createdon": createdon.toIso8601String(),
        "next_step": nextStep,
        "links": List<dynamic>.from(links.map((x) => x.toJson())),
        "status": status,
      };
}

class AdditionalInfo {
  final String additionalInfo1;
  final String additionalInfo2;
  final String additionalInfo3;
  final String additionalInfo4;
  final String additionalInfo5;
  final String additionalInfo6;
  final String additionalInfo7;
  final String additionalInfo8;
  final String additionalInfo9;
  final String additionalInfo10;

  AdditionalInfo({
    required this.additionalInfo1,
    required this.additionalInfo2,
    required this.additionalInfo3,
    required this.additionalInfo4,
    required this.additionalInfo5,
    required this.additionalInfo6,
    required this.additionalInfo7,
    required this.additionalInfo8,
    required this.additionalInfo9,
    required this.additionalInfo10,
  });

  factory AdditionalInfo.fromJson(Map<String, dynamic> json) => AdditionalInfo(
        additionalInfo1: json["additional_info1"],
        additionalInfo2: json["additional_info2"],
        additionalInfo3: json["additional_info3"],
        additionalInfo4: json["additional_info4"],
        additionalInfo5: json["additional_info5"],
        additionalInfo6: json["additional_info6"],
        additionalInfo7: json["additional_info7"],
        additionalInfo8: json["additional_info8"],
        additionalInfo9: json["additional_info9"],
        additionalInfo10: json["additional_info10"],
      );

  Map<String, dynamic> toJson() => {
        "additional_info1": additionalInfo1,
        "additional_info2": additionalInfo2,
        "additional_info3": additionalInfo3,
        "additional_info4": additionalInfo4,
        "additional_info5": additionalInfo5,
        "additional_info6": additionalInfo6,
        "additional_info7": additionalInfo7,
        "additional_info8": additionalInfo8,
        "additional_info9": additionalInfo9,
        "additional_info10": additionalInfo10,
      };
}

class Link {
  final String href;
  final String rel;
  final String method;
  final Parameters? parameters;
  final DateTime? validDate;
  final Headers? headers;

  Link({
    required this.href,
    required this.rel,
    required this.method,
    this.parameters,
    this.validDate,
    this.headers,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        href: json["href"],
        rel: json["rel"],
        method: json["method"],
        parameters: json["parameters"] == null
            ? null
            : Parameters.fromJson(json["parameters"]),
        validDate: json["valid_date"] == null
            ? null
            : DateTime.parse(json["valid_date"]),
        headers:
            json["headers"] == null ? null : Headers.fromJson(json["headers"]),
      );

  Map<String, dynamic> toJson() => {
        "href": href,
        "rel": rel,
        "method": method,
        "parameters": parameters?.toJson(),
        "valid_date": validDate?.toIso8601String(),
        "headers": headers?.toJson(),
      };
}

class Headers {
  final String authorization;

  Headers({
    required this.authorization,
  });

  factory Headers.fromJson(Map<String, dynamic> json) => Headers(
        authorization: json["authorization"],
      );

  Map<String, dynamic> toJson() => {
        "authorization": authorization,
      };
}

class Parameters {
  final String mercid;
  final String bdorderid;
  final String rdata;

  Parameters({
    required this.mercid,
    required this.bdorderid,
    required this.rdata,
  });

  factory Parameters.fromJson(Map<String, dynamic> json) => Parameters(
        mercid: json["mercid"],
        bdorderid: json["bdorderid"],
        rdata: json["rdata"],
      );

  Map<String, dynamic> toJson() => {
        "mercid": mercid,
        "bdorderid": bdorderid,
        "rdata": rdata,
      };
}

// To parse this JSON data, do
//
//     final txnInfoMapModel = txnInfoMapModelFromJson(jsonString);

TxnInfoMapModel txnInfoMapModelFromJson(String str) =>
    TxnInfoMapModel.fromJson(json.decode(str));

String txnInfoMapModelToJson(TxnInfoMapModel data) =>
    json.encode(data.toJson());

class TxnInfoMapModel {
  final bool isCancelledByUser;
  final String orderId;
  final String customerRefId;
  final String merchantId;

  TxnInfoMapModel({
    required this.isCancelledByUser,
    required this.orderId,
    required this.customerRefId,
    required this.merchantId,
  });

  factory TxnInfoMapModel.fromJson(Map<String, dynamic> json) =>
      TxnInfoMapModel(
        isCancelledByUser: json["isCancelledByUser"],
        orderId: json["orderId"],
        customerRefId: json["customerRefId"],
        merchantId: json["merchantId"],
      );

  Map<String, dynamic> toJson() => {
        "isCancelledByUser": isCancelledByUser,
        "orderId": orderId,
        "customerRefId": customerRefId,
        "merchantId": merchantId,
      };
}

// To parse this JSON data, do
//
//     final transactionStatusResponseModel = transactionStatusResponseModelFromJson(jsonString);

TransactionStatusResponseModel transactionStatusResponseModelFromJson(
        String str) =>
    TransactionStatusResponseModel.fromJson(json.decode(str));

String transactionStatusResponseModelToJson(
        TransactionStatusResponseModel data) =>
    json.encode(data.toJson());

class TransactionStatusResponseModel {
  final int status;
  final String message;
  final TransactionData transactionData;
  final UserModel userData;

  TransactionStatusResponseModel({
    required this.status,
    required this.message,
    required this.transactionData,
    required this.userData,
  });

  factory TransactionStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      TransactionStatusResponseModel(
        status: json["status"],
        message: json["message"],
        transactionData: TransactionData.fromJson(json["transactionData"]),
        userData: UserModel.fromJson(json["userData"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "transactionData": transactionData.toJson(),
        "userData": userData.toJson(),
      };
}

class TransactionData {
  final String transactionid;
  final String amount;
  final String status;

  TransactionData({
    required this.transactionid,
    required this.amount,
    required this.status,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) =>
      TransactionData(
        transactionid: json["transactionid"]?.toString() ?? '',
        amount: json["amount"]?.toString() ?? '0',
        status: json["status"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "transactionid": transactionid,
        "amount": amount,
        "status": status,
      };
}
