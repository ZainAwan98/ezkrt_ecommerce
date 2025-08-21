import 'dart:convert';

class ReturnAvailableQuantityModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ReturnAvailableQuantityModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  ReturnAvailableQuantityModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      ReturnAvailableQuantityModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory ReturnAvailableQuantityModel.fromRawJson(String str) =>
      ReturnAvailableQuantityModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReturnAvailableQuantityModel.fromJson(Map<String, dynamic> json) =>
      ReturnAvailableQuantityModel(
        message: json["message"],
        status: json["status"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data?.toJson(),
        "error": error,
      };
}

class Data {
  int? availableQuantity;

  Data({
    this.availableQuantity,
  });

  Data copyWith({
    int? availableQuantity,
  }) =>
      Data(
        availableQuantity: availableQuantity ?? this.availableQuantity,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        availableQuantity: json["available_quantity"],
      );

  Map<String, dynamic> toJson() => {
        "available_quantity": availableQuantity,
      };
}
