import 'dart:convert';

import 'product_listing_model.dart';

class WishlistProductsModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  WishlistProductsModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  WishlistProductsModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      WishlistProductsModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory WishlistProductsModel.fromRawJson(String str) =>
      WishlistProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WishlistProductsModel.fromJson(Map<String, dynamic> json) =>
      WishlistProductsModel(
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

  Data copyWith({
    List<ProductList>? productList,
  }) =>
      Data(
        productList: productList ?? this.productList,
      );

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
  int? idWishlistProduct;
  int? idProduct;
  int? idProductAttribute;
  String? name;
  int? quantity;
  String? image;
  String? productUrl;
  String? price;
  String? discountedPrice;
  bool? hasDiscount;
  OmaDiscount? omaDiscount;

  ProductList({
    this.idWishlistProduct,
    this.idProduct,
    this.idProductAttribute,
    this.name,
    this.quantity,
    this.image,
    this.productUrl,
    this.price,
    this.discountedPrice,
    this.hasDiscount,
    this.omaDiscount,
  });

  ProductList copyWith({
    int? idWishlistProduct,
    int? idProduct,
    int? idProductAttribute,
    String? name,
    int? quantity,
    String? image,
    String? productUrl,
    String? price,
    String? discountedPrice,
    bool? hasDiscount,
  }) =>
      ProductList(
        idWishlistProduct: idWishlistProduct ?? this.idWishlistProduct,
        idProduct: idProduct ?? this.idProduct,
        idProductAttribute: idProductAttribute ?? this.idProductAttribute,
        name: name ?? this.name,
        quantity: quantity ?? this.quantity,
        image: image ?? this.image,
        productUrl: productUrl ?? this.productUrl,
        price: price ?? this.price,
        discountedPrice: discountedPrice ?? this.discountedPrice,
        hasDiscount: hasDiscount ?? this.hasDiscount,
      );

  factory ProductList.fromRawJson(String str) =>
      ProductList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        idWishlistProduct: json["id_wishlist_product"],
        idProduct: json["id_product"],
        idProductAttribute: json["id_product_attribute"],
        name: json["name"],
        quantity: json["quantity"],
        image: json["image"],
        productUrl: json["product_url"],
        price: json["price"],
        discountedPrice: json["discounted_price"],
        hasDiscount: json["has_discount"],
        omaDiscount: OmaDiscount.fromMap(json["oma_discount"]),
      );

  Map<String, dynamic> toJson() => {
        "id_wishlist_product": idWishlistProduct,
        "id_product": idProduct,
        "id_product_attribute": idProductAttribute,
        "name": name,
        "quantity": quantity,
        "image": image,
        "product_url": productUrl,
        "price": price,
        "discounted_price": discountedPrice,
        "has_discount": hasDiscount,
        "oma_discount": omaDiscount!.toMap(),
      };
}
