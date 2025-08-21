import 'dart:convert';

class GetWishlistModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  GetWishlistModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  GetWishlistModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      GetWishlistModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory GetWishlistModel.fromRawJson(String str) =>
      GetWishlistModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetWishlistModel.fromJson(Map<String, dynamic> json) =>
      GetWishlistModel(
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
  Pagination? pagination;

  Data({
    this.wishList,
    this.pagination,
  });

  Data copyWith({
    List<WishList>? wishList,
    Pagination? pagination,
  }) =>
      Data(
        wishList: wishList ?? this.wishList,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        wishList: json["wish_list"] == null
            ? []
            : List<WishList>.from(
                json["wish_list"]!.map((x) => WishList.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "wish_list": wishList == null
            ? []
            : List<dynamic>.from(wishList!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? totalItems;
  int? totalPages;
  int? currentPage;
  int? itemsPerPage;

  Pagination({
    this.totalItems,
    this.totalPages,
    this.currentPage,
    this.itemsPerPage,
  });

  Pagination copyWith({
    int? totalItems,
    int? totalPages,
    int? currentPage,
    int? itemsPerPage,
  }) =>
      Pagination(
        totalItems: totalItems ?? this.totalItems,
        totalPages: totalPages ?? this.totalPages,
        currentPage: currentPage ?? this.currentPage,
        itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        totalItems: json["total_items"],
        totalPages: json["total_pages"],
        currentPage: json["current_page"],
        itemsPerPage: json["items_per_page"],
      );

  Map<String, dynamic> toJson() => {
        "total_items": totalItems,
        "total_pages": totalPages,
        "current_page": currentPage,
        "items_per_page": itemsPerPage,
      };
}

class WishList {
  String? idWishlist;
  String? name;
  String? token;
  dynamic dateAdd;

  WishList({
    this.idWishlist,
    this.name,
    this.token,
    this.dateAdd,
  });

  WishList copyWith({
    String? idWishlist,
    String? name,
    String? token,
    DateTime? dateAdd,
  }) =>
      WishList(
        idWishlist: idWishlist ?? this.idWishlist,
        name: name ?? this.name,
        token: token ?? this.token,
        dateAdd: dateAdd ?? this.dateAdd,
      );

  factory WishList.fromRawJson(String str) =>
      WishList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WishList.fromJson(Map<String, dynamic> json) => WishList(
        idWishlist: json["id_wishlist"],
        name: json["name"],
        token: json["token"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "id_wishlist": idWishlist,
        "name": name,
        "token": token,
        "date_add": dateAdd?.toIso8601String(),
      };
}
