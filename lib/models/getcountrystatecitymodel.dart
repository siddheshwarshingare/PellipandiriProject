// To parse this JSON data, do
//
//     final getCountriesResponseModel = getCountriesResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetCountriesResponseModel getCountriesResponseModelFromJson(String str) =>
    GetCountriesResponseModel.fromJson(json.decode(str));

String getCountriesResponseModelToJson(GetCountriesResponseModel data) =>
    json.encode(data.toJson());

class GetCountriesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CountryModel>? data;

  GetCountriesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetCountriesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetCountriesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CountryModel>.from(
                json["data"]!.map((x) => CountryModel.fromJson(x))),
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

class CountryModel {
  final String? countryId;
  final String? countryName;

  CountryModel({
    this.countryId,
    this.countryName,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        countryId: json["country_id"],
        countryName: json["country_name"],
      );

  Map<String, dynamic> toJson() => {
        "country_id": countryId,
        "country_name": countryName,
      };
}
// To parse this JSON data, do
//
//     final getStatesResponseModel = getStatesResponseModelFromJson(jsonString);

GetStatesResponseModel getStatesResponseModelFromJson(String str) =>
    GetStatesResponseModel.fromJson(json.decode(str));

String getStatesResponseModelToJson(GetStatesResponseModel data) =>
    json.encode(data.toJson());

class GetStatesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<StateModel>? data;

  GetStatesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetStatesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetStatesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<StateModel>.from(
                json["data"]!.map((x) => StateModel.fromJson(x))),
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

class StateModel {
  final String? stateId;
  final String? stateName;
  final String? countryId;

  StateModel({
    this.stateId,
    this.stateName,
    this.countryId,
  });

  // Factory constructor for JSON deserialization
  factory StateModel.fromJson(Map<String, dynamic> json) => StateModel(
        stateId: json["state_id"],
        stateName: json["state_name"],
        countryId: json["country_id"],
      );

  // Method for JSON serialization
  Map<String, dynamic> toJson() => {
        "state_id": stateId,
        "state_name": stateName,
        "country_id": countryId,
      };

  // Override equality operator to compare based on `stateId`
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! StateModel) return false;
    return stateId == other.stateId;
  }

  // Override hashCode to match `stateId`
  @override
  int get hashCode => stateId.hashCode;
}

// To parse this JSON data, do
//
//     final getCityResponseModel = getCityResponseModelFromJson(jsonString);

GetCityResponseModel getCityResponseModelFromJson(String str) =>
    GetCityResponseModel.fromJson(json.decode(str));

String getCityResponseModelToJson(GetCityResponseModel data) =>
    json.encode(data.toJson());

class GetCityResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<CityModel>? data;

  GetCityResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetCityResponseModel.fromJson(Map<String, dynamic> json) =>
      GetCityResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<CityModel>.from(
                json["data"]!.map((x) => CityModel.fromJson(x))),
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

class CityModel {
  final String? cityId;
  final String? cityName;
  final String? stateId;
  final String? countryId;

  CityModel({
    this.cityId,
    this.cityName,
    this.stateId,
    this.countryId,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        cityId: json["city_id"],
        cityName: json["city_name"],
        stateId: json["state_id"],
        countryId: json["country_id"],
      );

  Map<String, dynamic> toJson() => {
        "city_id": cityId,
        "city_name": cityName,
        "state_id": stateId,
        "country_id": countryId,
      };
}
