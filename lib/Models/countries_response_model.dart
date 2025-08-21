// To parse this JSON data, do
//
//     final countriesResponseModel = countriesResponseModelFromJson(jsonString);

import 'dart:convert';

CountriesResponseModel countriesResponseModelFromJson(String str) =>
    CountriesResponseModel.fromJson(json.decode(str));

String countriesResponseModelToJson(CountriesResponseModel data) =>
    json.encode(data.toJson());

class CountriesResponseModel {
  String? message;
  int? status;
  List<Datum>? data;
  bool? error;

  CountriesResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory CountriesResponseModel.fromJson(Map<String, dynamic> json) =>
      CountriesResponseModel(
        message: json["message"],
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "error": error,
      };
}

class Datum {
  String? idCountry;
  String? name;
  String? isoCode;

  Datum({
    this.idCountry,
    this.name,
    this.isoCode,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        idCountry: json["id_country"],
        name: json["name"],
        isoCode: json["iso_code"],
      );

  Map<String, dynamic> toJson() => {
        "id_country": idCountry,
        "name": name,
        "iso_code": isoCode,
      };
}
