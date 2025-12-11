// To parse this JSON data, do
//
//     final getAadharDetailsResponseModel = getAadharDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

GetAadharDetailsResponseModel getAadharDetailsResponseModelFromJson(
        String str) =>
    GetAadharDetailsResponseModel.fromJson(json.decode(str));

String getAadharDetailsResponseModelToJson(
        GetAadharDetailsResponseModel data) =>
    json.encode(data.toJson());

class GetAadharDetailsResponseModel {
  final int? status;
  final List<ErrorDetail>? errorDetails;
  final List<AadharData>? data;

  GetAadharDetailsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetAadharDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetAadharDetailsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<ErrorDetail>.from(
                json["errorDetails"]!.map((x) => ErrorDetail.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<AadharData>.from(
                json["data"]!.map((x) => AadharData.fromJson(x))),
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

class AadharData {
  final String? hypId;
  final String? hypaadharno;
  final String? hypname;
  final String? hypgender;
  final String? hypdob;

  AadharData({
    this.hypId,
    this.hypaadharno,
    this.hypname,
    this.hypgender,
    this.hypdob,
  });

  factory AadharData.fromJson(Map<String, dynamic> json) => AadharData(
        hypId: json["hyp_id"],
        hypaadharno: json["hypaadharno"],
        hypname: json["hypname"],
        hypgender: json["hypgender"],
        hypdob: json["hypdob"],
      );

  Map<String, dynamic> toJson() => {
        "hyp_id": hypId,
        "hypaadharno": hypaadharno,
        "hypname": hypname,
        "hypgender": hypgender,
        "hypdob": hypdob,
      };
}

class ErrorDetail {
  final String? errorCode;
  final String? errorDescription;

  ErrorDetail({
    this.errorCode,
    this.errorDescription,
  });

  factory ErrorDetail.fromJson(Map<String, dynamic> json) => ErrorDetail(
        errorCode: json["errorCode"],
        errorDescription: json["errorDescription"],
      );

  Map<String, dynamic> toJson() => {
        "errorCode": errorCode,
        "errorDescription": errorDescription,
      };
}
