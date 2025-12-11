import 'dart:convert';

import 'package:pellipandiri/models/homeblresponsemodel.dart';
import 'package:pellipandiri/services/apiservice.dart';

BeforeLoginHomeResponseModel blHomeBaseHttpResponseModelFromJson(String str) =>
    BeforeLoginHomeResponseModel.fromJson(json.decode(str));

String blHomeBaseHttpResponseModelToJson(BeforeLoginHomeResponseModel data) =>
    json.encode(data.toJson());

class BeforeLoginHomeResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<HomeBlResponse>? data;

  BeforeLoginHomeResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory BeforeLoginHomeResponseModel.fromJson(Map<String, dynamic> json) =>
      BeforeLoginHomeResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<HomeBlResponse>.from(
                json["data"].map((x) => HomeBlResponse.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x.toJson())),
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
        // "data": data?.toJson(),
      };
}

// To parse this JSON data, do
//
//     final getCarouselResponseModel = getCarouselResponseModelFromJson(jsonString);

GetCarouselResponseModel getCarouselResponseModelFromJson(String str) =>
    GetCarouselResponseModel.fromJson(json.decode(str));

String getCarouselResponseModelToJson(GetCarouselResponseModel data) =>
    json.encode(data.toJson());

class GetCarouselResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CarouselImages>? data;

  GetCarouselResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetCarouselResponseModel.fromJson(Map<String, dynamic> json) =>
      GetCarouselResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CarouselImages>.from(
                json["data"]!.map((x) => CarouselImages.fromJson(x))),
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

class CarouselImages {
  final List<String>? images;

  CarouselImages({
    this.images,
  });

  factory CarouselImages.fromJson(Map<String, dynamic> json) => CarouselImages(
        images: json["images"] == null
            ? []
            : List<String>.from(json["images"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "images":
            images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
      };
}
