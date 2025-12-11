import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pellipandiri/services/apiconstants.dart';
import 'package:pellipandiri/services/apierrors.dart';

class ApiService {
  Future<http.Response> get(
    String endPoint,
  ) async {
    try {
      var apiUrl = Uri.https(ApiConstants.baseDomainUrl, endPoint);
      var response = await http.get(apiUrl);
      log(response.toString());
      debugPrint('Got the response');
      return response;
    } catch (e) {
      log(e.toString());
      throw FetchDataException(e.toString());
    }
  }

  Future<http.Response> delete(
    String endPoint,
  ) async {
    try {
      var apiUrl = Uri.https(ApiConstants.baseDomainUrl, endPoint);
      var response = await http.delete(apiUrl);
      log(response.toString());
      var responseJson = json.decode(response.body.toString());
      debugPrint(responseJson);
      log(responseJson.toString());
      return response;
    } catch (e) {
      log(e.toString());
      throw FetchDataException(e.toString());
    }
  }

// TESTING
  // Future<http.Response> post(
  //   String endPoint,
  //   Map<String, dynamic> jsonBody,
  // ) async {
  //   try {
  //     Uri apiUrl = Uri.parse(ApiConstants.baseDomainUrl + endPoint);
  //     log(apiUrl.toString());
  //     log(jsonBody.toString());
  //     String body = jsonEncode(jsonBody);
  //     int contentLength = utf8.encode(body).length;
  //     var response = await http.post(apiUrl,
  //         headers: {
  //           'Content-Type': 'application/json',
  //           // 'Host': ApiConstants.baseDomainUrl,
  //           'User-Agent': 'Mozilla/5.0',
  //           // 'Content-Length': contentLength.toString()
  //         },
  //         body: jsonEncode(jsonBody));
  //     String responseBody = utf8.decoder.convert(response.bodyBytes);
  //     // debugPrint(response.headers);
  //     log(response.toString());
  //     log('Url is $apiUrl \n $responseBody');
  //     return response;
  //   } catch (e) {
  //     log('Erros is ==> ${e.toString()} \n Url is ==> $endPoint');
  //     throw FetchDataException(e.toString());
  //   }
  // }

  Future<http.Response> post(
    String endPoint,
    Map<String, dynamic> jsonBody,
  ) async {
    try {
      Uri apiUrl = Uri.https(ApiConstants.baseDomainUrl, endPoint);
      log(apiUrl.toString());
      log(jsonBody.toString());
      String body = jsonEncode(jsonBody);
      int contentLength = utf8.encode(body).length;
      var response = await http.post(apiUrl,
          headers: {
            'Content-Type': 'application/json',
            'Host': ApiConstants.baseDomainUrl,
            'User-Agent': 'Mozilla/5.0',
            'Content-Length': contentLength.toString()
          },
          body: jsonEncode(jsonBody));
      String responseBody = utf8.decoder.convert(response.bodyBytes);
      log(response.toString());
      log('Url is $apiUrl \n $responseBody');
      return response;
    } catch (e) {
      log('Erros is ==> ${e.toString()} \n Url is ==> $endPoint');
      throw FetchDataException(e.toString());
    }
  }

  Future<http.Response> put(
    String endPoint,
    Map<String, dynamic> jsonBody,
  ) async {
    try {
      var apiUrl = Uri.https(ApiConstants.baseDomainUrl, endPoint);
      var response = await http.put(apiUrl, body: jsonEncode(jsonBody));
      log(response.toString());
      debugPrint('Got the response');
      return response;
    } catch (e) {
      log(e.toString());
      throw FetchDataException(e.toString());
    }
  }

  Future<http.Response> getBillDeskAuthToken({
    required String userProfileId,
    required String userRegisterId,
    required String userName,
    required String packageId,
    required String packageValidInDays,
    required String packagecategory,
    required String payableamt,
    required String orgamt,
    required String emailId,
    required String addonId,
    required String addonAmount,
    required String totalamount,
  }) async {
    var params = {
      "type": "",
      "Authkey": "",
      "params": {
        "payment":
            payableamt, // amount of the package must be in float and add gst 18%
        // amount of the package must be in float and add gst 18%
        "email": emailId,
        "userprofileid": userProfileId, // user profile id
        "packagetype": packageId, // package id
        "adinfo1": userRegisterId, // user register id
        "adinfo2": userProfileId, // user profile id
        "adinfo3": packageId, // package id
        "adinfo6": packageValidInDays.replaceAll(
            'నెలలు', 'months'), // package valid in days
        "adinfo7": userName, // user name
        "adinfo8": emailId, // email id
        "adinfo9": "NA",
        "adinfo10": "NA",
        "addonid": addonId,
        "addonAmount": addonAmount,
        "totalamount": totalamount
      }
    };

    var apiUrl = Uri.https(ApiConstants.baseDomainUrl, ApiConstants.getOToken);

    try {
      log(apiUrl.toString());
      log(params.toString());

      String bodys = jsonEncode(params);
      int contentLength = utf8.encode(bodys).length;
      var response = await http.post(
        apiUrl,
        headers: {
          'Content-Type': 'application/json',
          'Host': ApiConstants.baseDomainUrl,
          'User-Agent': 'Mozilla/5.0',
          'Content-Length': contentLength.toString()
        },
        body: jsonEncode(params),
      );
      log('\n Headers are ${response.headers} \n');
      log('Secret Key is ${ApiConstants.bdsecretKey} \n');
      log('JSON Body is $params \n');
      log('responseBody \n $response');
      String responseBody = utf8.decoder.convert(response.bodyBytes);
      log('Url is $apiUrl responseBody \n $responseBody');
      return response;
    } catch (e) {
      log('Erros is ==> ${e.toString()} \n Url is ==> $apiUrl');
      throw FetchDataException(e.toString());
    }
  }
}

class ErrorResponseModel {
  String? message;
  bool? error;

  ErrorResponseModel({
    this.message,
    this.error,
  });

  ErrorResponseModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
    message = json['non_field_errors'].toString();
    if (json['message'] != null) {
      message = json['message'];
    }
    if (json['non_field_errors'] != null) {
      message = json['non_field_errors'].toString();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['error'] = error;
    return data;
  }
}

class PPAPIErrorModel {
  final String? errorCode;
  final String? errorDescription;

  PPAPIErrorModel({
    this.errorCode,
    this.errorDescription,
  });

  factory PPAPIErrorModel.fromJson(Map<String, dynamic> json) =>
      PPAPIErrorModel(
        errorCode: json["errorCode"],
        errorDescription: json["errorDescription"],
      );

  Map<String, dynamic> toJson() => {
        "errorCode": errorCode,
        "errorDescription": errorDescription,
      };
}
