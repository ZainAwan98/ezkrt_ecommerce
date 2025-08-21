import 'dart:convert';

class GdprModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  GdprModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });
  factory GdprModel.fromRawJson(String str) =>
      GdprModel.fromJson(json.decode(str));
  factory GdprModel.fromJson(Map<String, dynamic> json) => GdprModel(
        message: json["message"],
        status: json["status"],
        data: Data.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data!.toJson(),
        "error": error,
      };
}

class Data {
  String gdprUrl;

  Data({
    required this.gdprUrl,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        gdprUrl: json["gdpr_url"],
      );

  Map<String, dynamic> toJson() => {
        "gdpr_url": gdprUrl,
      };
}
