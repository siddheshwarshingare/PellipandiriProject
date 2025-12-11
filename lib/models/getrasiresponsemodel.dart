// To parse this JSON data, do
//
//     final getRasiResponseModel = getRasiResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetRasiResponseModel getRasiResponseModelFromJson(String str) =>
    GetRasiResponseModel.fromJson(json.decode(str));

String getRasiResponseModelToJson(GetRasiResponseModel data) =>
    json.encode(data.toJson());

class GetRasiResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<RasiModel>? data;

  GetRasiResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetRasiResponseModel.fromJson(Map<String, dynamic> json) =>
      GetRasiResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<RasiModel>.from(
                json["data"]!.map((x) => RasiModel.fromJson(x))),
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

class RasiModel {
  final String? raasiId;
  final String? raasi;

  RasiModel({
    this.raasiId,
    this.raasi,
  });

  factory RasiModel.fromJson(Map<String, dynamic> json) => RasiModel(
        raasiId: json["raasi_id"],
        raasi: json["raasi"],
      );

  Map<String, dynamic> toJson() => {
        "raasi_id": raasiId,
        "raasi": raasi,
      };
}

GetStarsResponseModel getGetStarsResponseModelFromJson(String str) =>
    GetStarsResponseModel.fromJson(json.decode(str));

String getGetStarsResponseModelToJson(GetStarsResponseModel data) =>
    json.encode(data.toJson());

class GetStarsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<StarModel>? data;

  GetStarsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetStarsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetStarsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<StarModel>.from(
                json["data"]!.map((x) => StarModel.fromJson(x))),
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

class StarModel {
  final String? starId;
  final String? star;

  StarModel({
    this.starId,
    this.star,
  });

  factory StarModel.fromJson(Map<String, dynamic> json) => StarModel(
        starId: json["star_id"],
        star: json["star"],
      );

  Map<String, dynamic> toJson() => {
        "star_id": starId,
        "star": star,
      };
}

GetIncomeTypesResponseModel getGetIncomeTypesResponseModelFromJson(
        String str) =>
    GetIncomeTypesResponseModel.fromJson(json.decode(str));

String getGetIncomeTypesResponseModelToJson(GetIncomeTypesResponseModel data) =>
    json.encode(data.toJson());

class GetIncomeTypesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<IncomeTypeModel>? data;

  GetIncomeTypesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetIncomeTypesResponseModel.fromJson(Map<String, dynamic> json) =>
      GetIncomeTypesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<IncomeTypeModel>.from(
                json["data"]!.map((x) => IncomeTypeModel.fromJson(x))),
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

class IncomeTypeModel {
  final String? incomeId;
  final String? income;

  IncomeTypeModel({
    this.incomeId,
    this.income,
  });

  factory IncomeTypeModel.fromJson(Map<String, dynamic> json) {
    final String inId = json['incomeid'] ?? json['income_id'];
    return IncomeTypeModel(
      incomeId: inId,
      income: json["income"],
    );
  }

  Map<String, dynamic> toJson() => {
        "income_id": incomeId,
        "income": income,
      };

  // Override == operator and hashCode
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is IncomeTypeModel &&
        other.incomeId == incomeId &&
        other.income == income;
  }

  @override
  int get hashCode => incomeId.hashCode ^ income.hashCode;
}

// To parse this JSON data, do
//
//     final getNonWorkingJobsResponseModel = getNonWorkingJobsResponseModelFromJson(jsonString);

GetWorkingEmployeeResponseModel getNonWorkingJobsResponseModelFromJson(
        String str) =>
    GetWorkingEmployeeResponseModel.fromJson(json.decode(str));

String getNonWorkingJobsResponseModelToJson(
        GetWorkingEmployeeResponseModel data) =>
    json.encode(data.toJson());

class GetWorkingEmployeeResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<WorkingEmployeeModel>? data;

  GetWorkingEmployeeResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetWorkingEmployeeResponseModel.fromJson(Map<String, dynamic> json) =>
      GetWorkingEmployeeResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<WorkingEmployeeModel>.from(
                json["data"]!.map((x) => WorkingEmployeeModel.fromJson(x))),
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

class WorkingEmployeeModel {
  final String? catId;
  final String? catName;
  final String? occupationId;
  final String? occupation;

  WorkingEmployeeModel({
    this.catId,
    this.catName,
    this.occupationId,
    this.occupation,
  });

  factory WorkingEmployeeModel.fromJson(Map<String, dynamic> json) =>
      WorkingEmployeeModel(
        catId: json["cat_id"],
        catName: json["cat_name"],
        occupationId: json["occupation_id"],
        occupation: json["occupation"],
      );

  Map<String, dynamic> toJson() => {
        "cat_id": catId,
        "cat_name": catName,
        "occupation_id": occupationId,
        "occupation": occupation,
      };
}

// To parse this JSON data, do
//
//     final getHeightsResponseModel = getHeightsResponseModelFromJson(jsonString);

GetHeightsResponseModel getHeightsResponseModelFromJson(String str) =>
    GetHeightsResponseModel.fromJson(json.decode(str));

String getHeightsResponseModelToJson(GetHeightsResponseModel data) =>
    json.encode(data.toJson());

class GetHeightsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<HeightModel>? data;

  GetHeightsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetHeightsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetHeightsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<HeightModel>.from(
                json["data"]!.map((x) => HeightModel.fromJson(x))),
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

class HeightModel {
  final String? heightid;
  final String? height;
  final String? status;

  HeightModel({
    this.heightid,
    this.height,
    this.status,
  });

  // Factory constructor for JSON deserialization
  factory HeightModel.fromJson(Map<String, dynamic> json) => HeightModel(
        heightid: json["heightid"],
        height: json["height"],
        status: json["status"],
      );

  // Method for JSON serialization
  Map<String, dynamic> toJson() => {
        "heightid": heightid,
        "height": height,
        "status": status,
      };

  // Override equality operator to compare based on `heightid`
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HeightModel) return false;
    return heightid == other.heightid;
  }

  // Override hashCode to match `heightid`
  @override
  int get hashCode => heightid.hashCode;
}

// To parse this JSON data, do
//
//     final getMotherTongueResponseModel = getMotherTongueResponseModelFromJson(jsonString);

GetMotherTongueResponseModel getMotherTongueResponseModelFromJson(String str) =>
    GetMotherTongueResponseModel.fromJson(json.decode(str));

String getMotherTongueResponseModelToJson(GetMotherTongueResponseModel data) =>
    json.encode(data.toJson());

class GetMotherTongueResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<LanguageModel>? data;

  GetMotherTongueResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetMotherTongueResponseModel.fromJson(Map<String, dynamic> json) =>
      GetMotherTongueResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<LanguageModel>.from(
                json["data"]!.map((x) => LanguageModel.fromJson(x))),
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

class LanguageModel {
  final String langId;
  final String langName;

  LanguageModel({
    this.langId = "",
    this.langName = "",
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
        langId: json["lang_id"],
        langName: json["lang_name"],
      );

  Map<String, dynamic> toJson() => {
        "lang_id": langId,
        "lang_name": langName,
      };
}

// To parse this JSON data, do

GetEducationsResponseModel getGetEducationsResponseModelFromJson(String str) =>
    GetEducationsResponseModel.fromJson(json.decode(str));

String getGetEducationsResponseModelToJson(GetEducationsResponseModel data) =>
    json.encode(data.toJson());

class GetEducationsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<EducationModel>? data;

  GetEducationsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetEducationsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetEducationsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<EducationModel>.from(
                json["data"]!.map((x) => EducationModel.fromJson(x))),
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

class EducationModel {
  final String? eduId;
  final String? eduName;

  EducationModel({
    this.eduId,
    this.eduName,
  });

  factory EducationModel.fromJson(Map<String, dynamic> json) => EducationModel(
        eduId: json["edu_id"],
        eduName: json["edu_name"],
      );

  Map<String, dynamic> toJson() => {
        "edu_id": eduId,
        "edu_name": eduName,
      };
}

// To parse this JSON data, do

GetDisciplineResponseModel getGetDisciplineResponseModelFromJson(String str) =>
    GetDisciplineResponseModel.fromJson(json.decode(str));

String getGetDisciplineResponseModelToJson(GetDisciplineResponseModel data) =>
    json.encode(data.toJson());

class GetDisciplineResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<DisciplineModel>? data;

  GetDisciplineResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetDisciplineResponseModel.fromJson(Map<String, dynamic> json) =>
      GetDisciplineResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<DisciplineModel>.from(
                json["data"]!.map((x) => DisciplineModel.fromJson(x))),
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

class DisciplineModel {
  final String? disciplineId;
  final String? discipline;

  DisciplineModel({
    this.disciplineId,
    this.discipline,
  });

  factory DisciplineModel.fromJson(Map<String, dynamic> json) =>
      DisciplineModel(
        disciplineId: json["discipline_id"],
        discipline: json["discipline"],
      );

  Map<String, dynamic> toJson() => {
        "discipline_id": disciplineId,
        "discipline": discipline,
      };
}

// To parse this JSON data, do

GetOccupationModelResponseModel getGetOccupationModelResponseModelFromJson(
        String str) =>
    GetOccupationModelResponseModel.fromJson(json.decode(str));

String getGetOccupationModelResponseModelToJson(
        GetDisciplineResponseModel data) =>
    json.encode(data.toJson());

class GetOccupationModelResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<OccupationModel>? data;

  GetOccupationModelResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetOccupationModelResponseModel.fromJson(Map<String, dynamic> json) =>
      GetOccupationModelResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<OccupationModel>.from(
                json["data"]!.map((x) => OccupationModel.fromJson(x))),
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

class OccupationModel {
  final String? occupationId;
  final String? occupation;

  OccupationModel({
    this.occupationId,
    this.occupation,
  });

  factory OccupationModel.fromJson(Map<String, dynamic> json) =>
      OccupationModel(
        occupationId: json["occupation_id"],
        occupation: json["occupation"],
      );

  Map<String, dynamic> toJson() => {
        "occupation_id": occupationId,
        "occupation": occupation,
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OccupationModel &&
          runtimeType == other.runtimeType &&
          occupationId == other.occupationId &&
          occupation == other.occupation;

  @override
  int get hashCode => occupationId.hashCode ^ occupation.hashCode;
}
