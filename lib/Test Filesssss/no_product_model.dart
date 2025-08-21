import 'dart:convert';

class NoProductModel {
  final String? message;
  final Data? data;
  final int? status;
  final bool? error;

  NoProductModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  factory NoProductModel.fromRawJson(String str) =>
      NoProductModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NoProductModel.fromJson(json) => NoProductModel(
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

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(json) => Data();

  Map<String, dynamic> toJson() => {};
}
