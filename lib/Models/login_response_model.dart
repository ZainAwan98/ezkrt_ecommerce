// To parse this JSON data, do
//
//     final loginRepsonseModel = loginRepsonseModelFromJson(jsonString);

import 'dart:convert';

LoginRepsonseModel loginRepsonseModelFromJson(String str) =>
    LoginRepsonseModel.fromJson(json.decode(str));

String loginRepsonseModelToJson(LoginRepsonseModel data) =>
    json.encode(data.toJson());

class LoginRepsonseModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  LoginRepsonseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory LoginRepsonseModel.fromRawJson(String str) =>
      LoginRepsonseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginRepsonseModel.fromJson(Map<String, dynamic> json) =>
      LoginRepsonseModel(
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

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
