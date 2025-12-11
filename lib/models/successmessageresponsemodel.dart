// To parse this JSON data, do
//
//     final saveRecordResponse = saveRecordResponseFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

SuccessMessageResponseModel saveRecordResponseFromJson(String str) =>
    SuccessMessageResponseModel.fromJson(json.decode(str));

String saveRecordResponseToJson(SuccessMessageResponseModel data) =>
    json.encode(data.toJson());

class SuccessMessageResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SuccessMessageData>? data;

  SuccessMessageResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory SuccessMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      SuccessMessageResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SuccessMessageData>.from(
                json["data"]!.map((x) => SuccessMessageData.fromJson(x))),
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

class SuccessMessageData {
  final String? success;

  SuccessMessageData({
    this.success,
  });

  factory SuccessMessageData.fromJson(Map<String, dynamic> json) =>
      SuccessMessageData(
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
      };
}

// To parse this JSON data, do
//
//     final saveRecordResponse2 = saveRecordResponse2FromJson(jsonString);

SaveRecordResponse2 saveRecordResponse2FromJson(String str) =>
    SaveRecordResponse2.fromJson(json.decode(str));

String saveRecordResponse2ToJson(SaveRecordResponse2 data) =>
    json.encode(data.toJson());

class SaveRecordResponse2 {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<SuccessData1Key>? data;

  SaveRecordResponse2({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory SaveRecordResponse2.fromJson(Map<String, dynamic> json) =>
      SaveRecordResponse2(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<SuccessData1Key>.from(
                json["data"]!.map((x) => SuccessData1Key.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<PPAPIErrorModel>.from(errorDetails!.map((x) => x)),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SuccessData1Key {
  final String? the1;

  SuccessData1Key({
    this.the1,
  });

  factory SuccessData1Key.fromJson(Map<String, dynamic> json) =>
      SuccessData1Key(
        the1: json["1"],
      );

  Map<String, dynamic> toJson() => {
        "1": the1,
      };
}

// To parse this JSON data, do
//
//     final expressInterestSentResponseModel = expressInterestSentResponseModelFromJson(jsonString);

ExpressInterestSentResponseModel expressInterestSentResponseModelFromJson(
        String str) =>
    ExpressInterestSentResponseModel.fromJson(json.decode(str));

String expressInterestSentResponseModelToJson(
        ExpressInterestSentResponseModel data) =>
    json.encode(data.toJson());

class ExpressInterestSentResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<ExpressInterestSuccess>? data;

  ExpressInterestSentResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory ExpressInterestSentResponseModel.fromJson(
          Map<String, dynamic> json) =>
      ExpressInterestSentResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<ExpressInterestSuccess>.from(
                json["data"]!.map((x) => ExpressInterestSuccess.fromJson(x))),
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

class ExpressInterestSuccess {
  final String? eicount;

  ExpressInterestSuccess({
    this.eicount,
  });

  factory ExpressInterestSuccess.fromJson(Map<String, dynamic> json) =>
      ExpressInterestSuccess(
        eicount: json["eicount"],
      );

  Map<String, dynamic> toJson() => {
        "eicount": eicount,
      };
}
