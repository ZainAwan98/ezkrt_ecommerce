// To parse this JSON data, do
//
//     final deliveryOptionListModel = deliveryOptionListModelFromJson(jsonString);

import 'dart:convert';

class DeliveryOptionListModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  DeliveryOptionListModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  factory DeliveryOptionListModel.fromRawJson(String str) =>
      DeliveryOptionListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DeliveryOptionListModel.fromJson(Map<String, dynamic> json) =>
      DeliveryOptionListModel(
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
  List<Carrier>? carriers;

  Data({
    this.carriers,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        carriers: json["carriers"] == null
            ? []
            : List<Carrier>.from(
                json["carriers"]!.map((x) => Carrier.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "carriers": carriers == null
            ? []
            : List<dynamic>.from(carriers!.map((x) => x.toJson())),
      };
}

class Carrier {
  int? idCarrier;
  String? name;
  String? idReference;
  String? image;
  String? delayText;
  String? price;
  String? address;
  String? city;

  Carrier({
    this.idCarrier,
    this.name,
    this.idReference,
    this.image,
    this.delayText,
    this.price,
    this.address,
    this.city,
  });

  factory Carrier.fromRawJson(String str) => Carrier.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Carrier.fromJson(Map<String, dynamic> json) => Carrier(
        idCarrier: json["id_carrier"],
        name: json["name"],
        idReference: json["id_reference"],
        image: json["image"],
        delayText: json["delay_text"],
        price: json["price"],
        address: json["address"],
        city: json["city"],
      );

  Map<String, dynamic> toJson() => {
        "id_carrier": idCarrier,
        "name": name,
        "id_reference": idReference,
        "image": image,
        "delay_text": delayText,
        "price": price,
        "address": address,
        "city": city,
      };
}
