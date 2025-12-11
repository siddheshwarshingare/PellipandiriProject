class RewardsModel {
  int? status;
  List<ErrorDetail>? errorDetails;
  List<Data>? data;

  RewardsModel({this.status, this.errorDetails, this.data});

  RewardsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];

    if (json['errorDetails'] != null) {
      errorDetails = <ErrorDetail>[];
      json['errorDetails'].forEach((v) {
        if (v is Map<String, dynamic>) {
          errorDetails!.add(ErrorDetail.fromJson(v));
        } else {
          errorDetails!.add(ErrorDetail(errorDescription: v?.toString()));
        }
      });
    }

    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        if (v is Map<String, dynamic>) {
          data!.add(Data.fromJson(v));
        } else {
          data!.add(Data(description: v?.toString()));
        }
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['status'] = status;
    if (errorDetails != null) {
      dataMap['errorDetails'] = errorDetails!.map((v) => v.toJson()).toList();
    }
    if (data != null) {
      dataMap['data'] = data!.map((v) => v.toJson()).toList();
    }
    return dataMap;
  }
}

class Data {
  String? id;
  String? description;
  String? cuponcode;
  String? createddate;
  String? action;
  String? scratch_status;

  Data({
    this.id,
    this.description,
    this.cuponcode,
    this.createddate,
    this.action,
    this.scratch_status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    description = json['description']?.toString();
    cuponcode = json['cuponcode']?.toString();
    createddate = json['createddate']?.toString();
    action = json['action']?.toString();
    scratch_status = json['scratch_status']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['id'] = id;
    dataMap['description'] = description;
    dataMap['cuponcode'] = cuponcode;
    dataMap['createddate'] = createddate;
    dataMap['action'] = action;
    dataMap['scratch_status'] = scratch_status;
    return dataMap;
  }
}

class ErrorDetail {
  String? errorCode;
  String? errorDescription;

  ErrorDetail({this.errorCode, this.errorDescription});

  ErrorDetail.fromJson(Map<String, dynamic> json) {
    errorCode = json['errorCode']?.toString();
    errorDescription = json['errorDescription']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = <String, dynamic>{};
    dataMap['errorCode'] = errorCode;
    dataMap['errorDescription'] = errorDescription;
    return dataMap;
  }
}
