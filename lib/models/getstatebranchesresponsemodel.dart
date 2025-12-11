// To parse this JSON data, do
//
//     final getStateBranchesModel = getStateBranchesModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetStateBranchesModel getStateBranchesModelFromJson(String str) =>
    GetStateBranchesModel.fromJson(json.decode(str));

String getStateBranchesModelToJson(GetStateBranchesModel data) =>
    json.encode(data.toJson());

class GetStateBranchesModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<BranchDataModel>? data;

  GetStateBranchesModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetStateBranchesModel.fromJson(Map<String, dynamic> json) =>
      GetStateBranchesModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<BranchDataModel>.from(
                json["data"]!.map((x) => BranchDataModel.fromJson(x))),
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

class BranchDataModel {
  final String? branchesId;
  final String? stateId;
  final String? districtName;
  final String? branchName;
  final String? districtId;
  final String? locationAddress;

  BranchDataModel({
    this.branchesId,
    this.stateId,
    this.districtName,
    this.branchName,
    this.districtId,
    this.locationAddress,
  });

  factory BranchDataModel.fromJson(Map<String, dynamic> json) =>
      BranchDataModel(
        branchesId: json["branches_id"],
        stateId: json["state_id"],
        districtName: json["district_name"],
        branchName: json["branch_name"],
        districtId: json["district_id"],
        locationAddress: json["location_address"],
      );

  Map<String, dynamic> toJson() => {
        "branches_id": branchesId,
        "state_id": stateId,
        "district_name": districtName,
        "branch_name": branchName,
        "district_id": districtId,
        "location_address": locationAddress,
      };
}
