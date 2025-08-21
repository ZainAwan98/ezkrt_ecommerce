// To parse this JSON data, do
//
//     final DeleteAccountModel = DeleteAccountModelFromJson(jsonString);

import 'dart:convert';

class DeleteAccountModel {
  String message;
  int status;
  Data data;
  bool error;

  DeleteAccountModel({
    required this.message,
    required this.status,
    required this.data,
    required this.error,
  });

  factory DeleteAccountModel.fromRawJson(String str) =>
      DeleteAccountModel.fromJson(json.decode(str));

  factory DeleteAccountModel.fromJson(Map<String, dynamic> json) =>
      DeleteAccountModel(
        message: json["message"],
        status: json["status"],
        data: Data.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data.toJson(),
        "error": error,
      };
}

class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => Data();

  Map<String, dynamic> toJson() => {};
}
