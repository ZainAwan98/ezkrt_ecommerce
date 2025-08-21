import 'dart:convert';

class EmiratesResponseModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  EmiratesResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  EmiratesResponseModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      EmiratesResponseModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory EmiratesResponseModel.fromRawJson(String str) =>
      EmiratesResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory EmiratesResponseModel.fromJson(Map<String, dynamic> json) =>
      EmiratesResponseModel(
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
  List<Emirate>? emirates;

  Data({
    this.emirates,
  });

  Data copyWith({
    List<Emirate>? emirates,
  }) =>
      Data(
        emirates: emirates ?? this.emirates,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        emirates: json["emirates"] == null
            ? []
            : List<Emirate>.from(
                json["emirates"]!.map((x) => Emirate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "emirates": emirates == null
            ? []
            : List<dynamic>.from(emirates!.map((x) => x.toJson())),
      };
}

class Emirate {
  String? id;
  String? name;

  Emirate({
    this.id,
    this.name,
  });

  Emirate copyWith({
    String? id,
    String? name,
  }) =>
      Emirate(
        id: id ?? this.id,
        name: name ?? this.name,
      );

  factory Emirate.fromRawJson(String str) => Emirate.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Emirate.fromJson(Map<String, dynamic> json) => Emirate(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
