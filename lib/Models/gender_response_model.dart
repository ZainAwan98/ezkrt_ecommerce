// To parse this JSON data, do
//
//     final genderResponseModel = genderResponseModelFromJson(jsonString);

import 'dart:convert';

GenderResponseModel genderResponseModelFromJson(String str) =>
    GenderResponseModel.fromJson(json.decode(str));

String genderResponseModelToJson(GenderResponseModel data) =>
    json.encode(data.toJson());

class GenderResponseModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  GenderResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory GenderResponseModel.fromJson(Map<String, dynamic> json) =>
      GenderResponseModel(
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
  List<Gender>? genders;

  Data({
    this.genders,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        genders: json["genders"] == null
            ? []
            : List<Gender>.from(
                json["genders"]!.map((x) => Gender.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "genders": genders == null
            ? []
            : List<dynamic>.from(genders!.map((x) => x.toJson())),
      };
}

class Gender {
  String? idGender;
  String? name;
  String? type;

  Gender({
    this.idGender,
    this.name,
    this.type,
  });

  factory Gender.fromJson(Map<String, dynamic> json) => Gender(
        idGender: json["id_gender"],
        name: json["name"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id_gender": idGender,
        "name": name,
        "type": type,
      };
}
