import 'dart:convert';

class RegionsResponseModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  RegionsResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  RegionsResponseModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      RegionsResponseModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory RegionsResponseModel.fromRawJson(String str) =>
      RegionsResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RegionsResponseModel.fromJson(Map<String, dynamic> json) =>
      RegionsResponseModel(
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
  List<Region>? regions;

  Data({
    this.regions,
  });

  Data copyWith({
    List<Region>? regions,
  }) =>
      Data(
        regions: regions ?? this.regions,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        regions: json["regions"] == null
            ? []
            : List<Region>.from(
                json["regions"]!.map((x) => Region.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "regions": regions == null
            ? []
            : List<dynamic>.from(regions!.map((x) => x.toJson())),
      };
}

class Region {
  String? id;
  String? name;
  String? parent;

  Region({
    this.id,
    this.name,
    this.parent,
  });

  Region copyWith({
    String? id,
    String? name,
    String? parent,
  }) =>
      Region(
        id: id ?? this.id,
        name: name ?? this.name,
        parent: parent ?? this.parent,
      );

  factory Region.fromRawJson(String str) => Region.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Region.fromJson(Map<String, dynamic> json) => Region(
        id: json["id"],
        name: json["name"],
        parent: json["parent"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "parent": parent,
      };
}
