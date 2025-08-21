// To parse this JSON data, do
//
//     final customerProfileModel = customerProfileModelFromJson(jsonString);

import 'dart:convert';

class CustomerProfileModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  CustomerProfileModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory CustomerProfileModel.fromRawJson(String str) =>
      CustomerProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerProfileModel.fromJson(Map<String, dynamic> json) =>
      CustomerProfileModel(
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
  int? id;
  int? idShop;
  int? idShopGroup;
  int? idGender;
  int? idDefaultGroup;
  int? idLang;
  String? lastname;
  String? firstname;
  DateTime? birthday;
  String? email;
  String? phoneMobile;
  int? newsletter;
  String? newsletterDateAdd;
  int? optin;
  String? website;
  String? company;
  String? siret;
  String? ape;
  int? isGuest;
  int? geolocIdCountry;
  int? geolocIdState;
  String? geolocPostcode;
  int? logged;
  int? idGuest;

  Data({
    this.id,
    this.idShop,
    this.idShopGroup,
    this.idGender,
    this.idDefaultGroup,
    this.idLang,
    this.lastname,
    this.firstname,
    this.birthday,
    this.email,
    this.phoneMobile,
    this.newsletter,
    this.newsletterDateAdd,
    this.optin,
    this.website,
    this.company,
    this.siret,
    this.ape,
    this.isGuest,
    this.geolocIdCountry,
    this.geolocIdState,
    this.geolocPostcode,
    this.logged,
    this.idGuest,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        idShop: json["id_shop"],
        idShopGroup: json["id_shop_group"],
        idGender: json["id_gender"],
        idDefaultGroup: json["id_default_group"],
        idLang: json["id_lang"],
        lastname: json["lastname"],
        firstname: json["firstname"],
        birthday:
            json["birthday"] == null ? null : DateTime.parse(json["birthday"]),
        email: json["email"],
        phoneMobile: json["phone_mobile"],
        newsletter: json["newsletter"],
        newsletterDateAdd: json["newsletter_date_add"],
        optin: json["optin"],
        website: json["website"],
        company: json["company"],
        siret: json["siret"],
        ape: json["ape"],
        isGuest: json["is_guest"],
        geolocIdCountry: json["geoloc_id_country"],
        geolocIdState: json["geoloc_id_state"],
        geolocPostcode: json["geoloc_postcode"],
        logged: json["logged"],
        idGuest: json["id_guest"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_shop": idShop,
        "id_shop_group": idShopGroup,
        "id_gender": idGender,
        "id_default_group": idDefaultGroup,
        "id_lang": idLang,
        "lastname": lastname,
        "firstname": firstname,
        "birthday":
            "${birthday!.year.toString().padLeft(4, '0')}-${birthday!.month.toString().padLeft(2, '0')}-${birthday!.day.toString().padLeft(2, '0')}",
        "email": email,
        "phone_mobile": phoneMobile,
        "newsletter": newsletter,
        "newsletter_date_add": newsletterDateAdd,
        "optin": optin,
        "website": website,
        "company": company,
        "siret": siret,
        "ape": ape,
        "is_guest": isGuest,
        "geoloc_id_country": geolocIdCountry,
        "geoloc_id_state": geolocIdState,
        "geoloc_postcode": geolocPostcode,
        "logged": logged,
        "id_guest": idGuest,
      };
}
