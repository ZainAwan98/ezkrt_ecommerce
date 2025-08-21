// To parse this JSON data, do
//
//     final recoverPasswordModel = recoverPasswordModelFromJson(jsonString);

import 'dart:convert';

RecoverPasswordModel recoverPasswordModelFromJson(String str) =>
    RecoverPasswordModel.fromJson(json.decode(str));

String recoverPasswordModelToJson(RecoverPasswordModel data) =>
    json.encode(data.toJson());

class RecoverPasswordModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  RecoverPasswordModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  factory RecoverPasswordModel.fromJson(Map<String, dynamic> json) =>
      RecoverPasswordModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        status: json["status"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
        "status": status,
        "error": error,
      };
}

class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => Data();

  Map<String, dynamic> toJson() => {};
}
