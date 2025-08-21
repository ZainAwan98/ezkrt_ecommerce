// To parse this JSON data, do
//
//     final accountDeletionReasons = accountDeletionReasonsFromJson(jsonString);

import 'dart:convert';

class AccountDeletionReasonsModel {
  String message;
  int status;
  Data data;
  bool error;

  AccountDeletionReasonsModel({
    required this.message,
    required this.status,
    required this.data,
    required this.error,
  });

  factory AccountDeletionReasonsModel.fromRawJson(String str) =>
      AccountDeletionReasonsModel.fromJson(json.decode(str));

  factory AccountDeletionReasonsModel.fromJson(Map<String, dynamic> json) =>
      AccountDeletionReasonsModel(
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
  List<DeleteReason> deleteReasons;

  Data({
    required this.deleteReasons,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        deleteReasons: List<DeleteReason>.from(
            json["delete_reasons"].map((x) => DeleteReason.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "delete_reasons":
            List<dynamic>.from(deleteReasons.map((x) => x.toJson())),
      };
}

class DeleteReason {
  String id;
  String reason;

  DeleteReason({
    required this.id,
    required this.reason,
  });

  factory DeleteReason.fromJson(Map<String, dynamic> json) => DeleteReason(
        id: json["id"],
        reason: json["reason"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "reason": reason,
      };
}
