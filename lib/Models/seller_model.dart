import 'dart:convert';

class SellerModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  SellerModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory SellerModel.fromRawJson(String str) =>
      SellerModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SellerModel.fromJson(Map<String, dynamic> json) => SellerModel(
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
  String? idSeller;
  String? shopNameUnique;
  String? shopName;
  String? profileImage;
  String? profileBanner;
  String? shopLink;
  String? sellerFirstname;
  String? sellerLastname;
  DateTime? dateAdd;
  List<dynamic>? sellerReviews;
  final String? viewAll;

  Data(
      {this.idSeller,
      this.shopNameUnique,
      this.shopName,
      this.profileImage,
      this.profileBanner,
      this.shopLink,
      this.sellerFirstname,
      this.sellerLastname,
      this.dateAdd,
      this.sellerReviews,
      this.viewAll});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        idSeller: json["id_seller"],
        shopNameUnique: json["shop_name_unique"],
        shopName: json["shop_name"],
        profileImage: json["profile_image"],
        profileBanner: json["profile_banner"],
        shopLink: json["shop_link"],
        sellerFirstname: json["seller_firstname"],
        sellerLastname: json["seller_lastname"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
        sellerReviews: json["seller_reviews"] == null
            ? []
            : List<dynamic>.from(json["seller_reviews"]!.map((x) => x)),
        viewAll: json["view_all"],
      );

  Map<String, dynamic> toJson() => {
        "id_seller": idSeller,
        "shop_name_unique": shopNameUnique,
        "shop_name": shopName,
        "profile_image": profileImage,
        "profile_banner": profileBanner,
        "shop_link": shopLink,
        "seller_firstname": sellerFirstname,
        "seller_lastname": sellerLastname,
        "date_add": dateAdd?.toIso8601String(),
        "seller_reviews": sellerReviews == null
            ? []
            : List<dynamic>.from(sellerReviews!.map((x) => x)),
        "view_all": viewAll,
      };
}
