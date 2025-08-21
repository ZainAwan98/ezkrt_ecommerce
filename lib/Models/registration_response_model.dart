// To parse this JSON data, do
//
//     final registrationRepsonseModel = registrationRepsonseModelFromJson(jsonString);

import 'dart:convert';

RegistrationRepsonseModel registrationRepsonseModelFromJson(String str) =>
    RegistrationRepsonseModel.fromJson(json.decode(str));

String registrationRepsonseModelToJson(RegistrationRepsonseModel data) =>
    json.encode(data.toJson());

class RegistrationRepsonseModel {
  String? message;
  Data? data;
  int? status;

  RegistrationRepsonseModel({
    this.message,
    this.data,
    this.status,
  });

  factory RegistrationRepsonseModel.fromJson(Map<String, dynamic> json) =>
      RegistrationRepsonseModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
        "status": status,
      };
}

class Data {
  String? id;
  bool? isGuest;
  String? firstname;
  String? lastname;
  String? email;
  String? idGuest;
  String? token;

  Data({
    this.id,
    this.isGuest,
    this.firstname,
    this.lastname,
    this.email,
    this.idGuest,
    this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        isGuest: json["is_guest"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        email: json["email"],
        idGuest: json["id_guest"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "is_guest": isGuest,
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "id_guest": idGuest,
        "token": token,
      };
}
