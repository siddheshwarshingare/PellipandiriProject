// To parse this JSON data, do
//
//     final faqsResponseModel = faqsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

FaqsResponseModel faqsResponseModelFromJson(String str) =>
    FaqsResponseModel.fromJson(json.decode(str));

String faqsResponseModelToJson(FaqsResponseModel data) =>
    json.encode(data.toJson());

class FaqsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final Map<String, List<FAQModel>>? data;

  FaqsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory FaqsResponseModel.fromJson(Map<String, dynamic> json) =>
      FaqsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: Map.from(json["data"]!).map((k, v) =>
            MapEntry<String, List<FAQModel>>(
                k, List<FAQModel>.from(v.map((x) => FAQModel.fromJson(x))))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": Map.from(data!).map((k, v) => MapEntry<String, dynamic>(
            k, List<dynamic>.from(v.map((x) => x.toJson())))),
      };
}

class FAQModel {
  final String? faqId;
  final String? categoryId;
  final String? question;
  final String? answer;
  final String? orders;
  final String? datecreated;
  final String? datemodified;
  final String? status;
  final String? deleted;
  final String? categoryName;

  FAQModel({
    this.faqId,
    this.categoryId,
    this.question,
    this.answer,
    this.orders,
    this.datecreated,
    this.datemodified,
    this.status,
    this.deleted,
    this.categoryName,
  });

  factory FAQModel.fromJson(Map<String, dynamic> json) => FAQModel(
        faqId: json["faq_id"],
        categoryId: json["category_id"],
        question: json["question"],
        answer: json["answer"],
        orders: json["orders"],
        datecreated: json["datecreated"],
        datemodified: json["datemodified"],
        status: json["status"],
        deleted: json["deleted"],
        categoryName: json["category_name"],
      );

  Map<String, dynamic> toJson() => {
        "faq_id": faqId,
        "category_id": categoryId,
        "question": question,
        "answer": answer,
        "orders": orders,
        "datecreated": datecreated,
        "datemodified": datemodified,
        "status": status,
        "deleted": deleted,
        "category_name": categoryName,
      };
}
