// Model Classes
class ParseContactResponseModel {
  int? status;
  List<ErrorDetails>? errorDetails;
  List<dynamic>? data;

  ParseContactResponseModel({this.status, this.errorDetails, this.data});

  ParseContactResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['errorDetails'] != null) {
      errorDetails = <ErrorDetails>[];
      json['errorDetails'].forEach((v) {
        errorDetails!.add(ErrorDetails.fromJson(v));
      });
    }
    if (json['data'] != null) {
      data = <dynamic>[];
      json['data'].forEach((v) {
        data!.add(v);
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
      data['data'] = this.data!.map((v) => v).toList();
    }
    return data;
  }
}

class ErrorDetails {
  String? s1;

  ErrorDetails({this.s1});

  ErrorDetails.fromJson(Map<String, dynamic> json) {
    s1 = json['1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['1'] = s1;
    return data;
  }
}
