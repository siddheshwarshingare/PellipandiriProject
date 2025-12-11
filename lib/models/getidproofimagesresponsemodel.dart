// To parse this JSON data, do
//
//     final getIdProofListResponseModel = getIdProofListResponseModelFromJson(jsonString);

import 'dart:convert';
import 'package:pellipandiri/services/apiservice.dart';

GetIdProofListResponseModel getIdProofListResponseModelFromJson(String str) =>
    GetIdProofListResponseModel.fromJson(json.decode(str));

String getIdProofListResponseModelToJson(GetIdProofListResponseModel data) =>
    json.encode(data.toJson());

class GetIdProofListResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<IDProofModel>? data;

  GetIdProofListResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetIdProofListResponseModel.fromJson(Map<String, dynamic> json) =>
      GetIdProofListResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<IDProofModel>.from(
                json["data"]!.map((x) => IDProofModel.fromJson(x))),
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

class IDProofModel {
  final String? idmstId;
  final String? idmstName;
  final String? idmstDesc;

  IDProofModel({
    this.idmstId,
    this.idmstName,
    this.idmstDesc,
  });

  factory IDProofModel.fromJson(Map<String, dynamic> json) => IDProofModel(
        idmstId: json["idmst_id"],
        idmstName: json["idmst_name"],
        idmstDesc: json["idmst_desc"],
      );

  Map<String, dynamic> toJson() => {
        "idmst_id": idmstId,
        "idmst_name": idmstName,
        "idmst_desc": idmstDesc,
      };
}
