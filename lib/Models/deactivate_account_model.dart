// To parse this JSON data, do
//
//     final deactivateAccountModel = deactivateAccountModelFromJson(jsonString);

import 'dart:convert';

class DeactivateAccountModel {
  String message;
  int status;
  Data data;
  bool error;

  DeactivateAccountModel({
    required this.message,
    required this.status,
    required this.data,
    required this.error,
  });

  factory DeactivateAccountModel.fromRawJson(String str) =>
      DeactivateAccountModel.fromJson(json.decode(str));

  factory DeactivateAccountModel.fromJson(Map<String, dynamic> json) =>
      DeactivateAccountModel(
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
