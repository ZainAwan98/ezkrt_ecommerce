// To parse this JSON data, do
//
//     final createWishlistModel = createWishlistModelFromJson(jsonString);

import 'dart:convert';

class CreateWishlistModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  CreateWishlistModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  factory CreateWishlistModel.fromRawJson(String str) =>
      CreateWishlistModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CreateWishlistModel.fromJson(Map<String, dynamic> json) =>
      CreateWishlistModel(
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
  List<WishList>? wishList;

  Data({
    this.wishList,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        wishList: json["wish_list"] == null
            ? []
            : List<WishList>.from(
                json["wish_list"]!.map((x) => WishList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "wish_list": wishList == null
            ? []
            : List<dynamic>.from(wishList!.map((x) => x.toJson())),
      };
}

class WishList {
  int? idWishlist;
  String? name;
  String? token;

  WishList({
    this.idWishlist,
    this.name,
    this.token,
  });

  factory WishList.fromRawJson(String str) =>
      WishList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WishList.fromJson(Map<String, dynamic> json) => WishList(
        idWishlist: json["id_wishlist"],
        name: json["name"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "id_wishlist": idWishlist,
        "name": name,
        "token": token,
      };
}
