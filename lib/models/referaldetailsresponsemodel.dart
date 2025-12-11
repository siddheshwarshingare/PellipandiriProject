class ReferalDetailsResponseModel {
  int? status;
  List<ErrorDetail>? errorDetails;
  List<Data>? data;

  ReferalDetailsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  ReferalDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] != null) {
      errorDetails = <ErrorDetail>[];
      json['errorDetails'].forEach((v) {
        errorDetails!.add(ErrorDetail.fromJson(v));
      });
    }
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (errorDetails != null) {
      data['errorDetails'] = errorDetails!.map((v) => v.toJson()).toList();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ErrorDetail {
  String? errorDescription;

  ErrorDetail({this.errorDescription});

  ErrorDetail.fromJson(Map<String, dynamic> json) {
    errorDescription = json['error_description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error_description'] = errorDescription;
    return data;
  }
}

class Data {
  String? referredProfileId;
  String? referredRegisterId;
  String? referredIdvVerified;
  String? referrerIdvVerified;
  String? referrerProfileId;
  String? usedCnt;

  Data({
    this.referredProfileId,
    this.referredRegisterId,
    this.referredIdvVerified,
    this.referrerIdvVerified,
    this.referrerProfileId,
    this.usedCnt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    referredProfileId = json['referred_profile_id'];
    referredRegisterId = json['referred_register_id'];
    referredIdvVerified = json['referred_idv_verified'];
    referrerIdvVerified = json['referrer_idv_verified'];
    referrerProfileId = json['referrer_profile_id'];
    usedCnt = json['usedCnt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['referred_profile_id'] = referredProfileId;
    data['referred_register_id'] = referredRegisterId;
    data['referred_idv_verified'] = referredIdvVerified;
    data['referrer_idv_verified'] = referrerIdvVerified;
    data['referrer_profile_id'] = referrerProfileId;
    data['usedCnt'] = referrerProfileId;
    return data;
  }
}
