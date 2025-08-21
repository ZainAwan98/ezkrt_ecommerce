// To parse this JSON data, do
//
//     final addToWishlistModel = addToWishlistModelFromJson(jsonString);

import 'dart:convert';

class AddToWishlistModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  AddToWishlistModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  factory AddToWishlistModel.fromRawJson(String str) =>
      AddToWishlistModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddToWishlistModel.fromJson(Map<String, dynamic> json) =>
      AddToWishlistModel(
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
  List<ProductList>? productList;

  Data({
    this.productList,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productList: json["product_list"] == null
            ? []
            : List<ProductList>.from(
                json["product_list"]!.map((x) => ProductList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product_list": productList == null
            ? []
            : List<dynamic>.from(productList!.map((x) => x.toJson())),
      };
}

class ProductList {
  int? idProduct;
  String? name;
  int? quantity;
  String? image;

  ProductList({
    this.idProduct,
    this.name,
    this.quantity,
    this.image,
  });

  factory ProductList.fromRawJson(String str) =>
      ProductList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        idProduct: json["id_product"],
        name: json["name"],
        quantity: json["quantity"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
        "id_product": idProduct,
        "name": name,
        "quantity": quantity,
        "image": image,
      };
}
