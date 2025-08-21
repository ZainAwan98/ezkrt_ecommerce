import 'dart:convert';

import 'package:ezkrt/Models/product_listing_model.dart';

class SellerProductListModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  SellerProductListModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory SellerProductListModel.fromRawJson(String str) =>
      SellerProductListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SellerProductListModel.fromJson(Map<String, dynamic> json) =>
      SellerProductListModel(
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
  List<SearchResult>? searchResult;
  PaginationParams? paginationParams;
  List<Category>? categories;
  List<Sorting>? sortings;

  Data({
    this.searchResult,
    this.paginationParams,
    this.categories,
    this.sortings,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        searchResult: json["search_result"] == null
            ? []
            : List<SearchResult>.from(
                json["search_result"]!.map((x) => SearchResult.fromJson(x)),
              ),
        paginationParams: json["pagination_params"] == null
            ? null
            : PaginationParams.fromJson(json["pagination_params"]),
        categories: json["categories"] == null
            ? []
            : List<Category>.from(
                json["categories"]!.map((x) => Category.fromJson(x)),
              ),
        sortings: json["sortings"] == null
            ? []
            : List<Sorting>.from(
                json["sortings"]!.map((x) => Sorting.fromJson(x)),
              ),
      );
  Map<String, dynamic> toJson() => {
        "search_result": searchResult == null
            ? []
            : List<dynamic>.from(searchResult!.map((x) => x.toJson())),
        "pagination_params": paginationParams?.toJson(),
        "categories": categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        "sortings": sortings == null
            ? []
            : List<dynamic>.from(sortings!.map((x) => x.toJson())),
      };
}

class Category {
  String? idCategory;
  String? name;
  int? productCount;

  Category({
    this.idCategory,
    this.name,
    this.productCount,
  });

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        idCategory: json["id_category"],
        name: json["name"],
        productCount: json["product_count"],
      );

  Map<String, dynamic> toJson() => {
        "id_category": idCategory,
        "name": name,
        "product_count": productCount,
      };
}

class PaginationParams {
  int? totalItems;
  int? currentPage;
  int? pagesCount;

  PaginationParams({
    this.totalItems,
    this.currentPage,
    this.pagesCount,
  });

  factory PaginationParams.fromRawJson(String str) =>
      PaginationParams.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaginationParams.fromJson(Map<String, dynamic> json) =>
      PaginationParams(
        totalItems: json["total_items"],
        currentPage: json["current_page"],
        pagesCount: json["pages_count"],
      );

  Map<String, dynamic> toJson() => {
        "total_items": totalItems,
        "current_page": currentPage,
        "pages_count": pagesCount,
      };
}

class SearchResult {
  int? productId;
  String? name;
  String? coverImageUrl;
  List<String>? allImageUrls;
  String? productUrl;
  String? price;
  String? discountedPrice;
  String? deliveryMessage;
  Review? review;
  SpecificPrices? specificPrices;
  String? active;
  bool? isWishlist;
  bool? hasDiscount;
  int imageIndex;
  bool? onSale;
  String? condition;
  OmaDiscount? omaDiscount;

  SearchResult(
      {this.productId,
      this.name,
      this.coverImageUrl,
      this.allImageUrls,
      this.productUrl,
      this.price,
      this.discountedPrice,
      this.deliveryMessage,
      this.review,
      this.specificPrices,
      this.active,
      this.isWishlist,
      this.hasDiscount,
      this.imageIndex = 0,
      this.onSale,
      this.condition,
      this.omaDiscount});

  factory SearchResult.fromRawJson(String str) =>
      SearchResult.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SearchResult.fromJson(Map<String, dynamic> json) => SearchResult(
        productId: json["product_id"],
        name: json["name"],
        coverImageUrl: json["cover_image_url"],
        allImageUrls: json["all_image_urls"] == null
            ? []
            : List<String>.from(json["all_image_urls"]!.map((x) => x)),
        productUrl: json["product_url"],
        price: json["price"],
        discountedPrice: json["discounted_price"],
        deliveryMessage: json["delivery_message"],
        review: json["review"] == null ? null : Review.fromJson(json["review"]),
        specificPrices: json["specific_prices"] == null
            ? null
            : SpecificPrices.fromJson(json["specific_prices"]),
        active: json["active"],
        isWishlist: json["is_wishlist"],
        hasDiscount: json["has_discount"],
        onSale: json["on_sale"],
        condition: json["condition"],
        omaDiscount: OmaDiscount.fromMap(json["oma_discount"]),
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "name": name,
        "cover_image_url": coverImageUrl,
        "all_image_urls": allImageUrls == null
            ? []
            : List<dynamic>.from(allImageUrls!.map((x) => x)),
        "product_url": productUrl,
        "price": price,
        "discounted_price": discountedPrice,
        "delivery_message": deliveryMessage,
        "review": review?.toJson(),
        "specific_prices": specificPrices?.toJson(),
        "active": active,
        "is_wishlist": isWishlist,
        "has_discount": hasDiscount,
        "on_sale": onSale,
        "condition": condition,
        "oma_discount": omaDiscount!.toMap(),
      };
}

class Review {
  Review();

  factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Review.fromJson(Map<String, dynamic> json) => Review();

  Map<String, dynamic> toJson() => {};
}

class Sorting {
  String? entity;
  String? field;
  String? direction;
  String? label;
  String? urlParameter;
  bool? current;

  Sorting({
    this.entity,
    this.field,
    this.direction,
    this.label,
    this.urlParameter,
    this.current,
  });

  factory Sorting.fromRawJson(String str) => Sorting.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sorting.fromJson(Map<String, dynamic> json) => Sorting(
        entity: json["entity"],
        field: json["field"],
        direction: json["direction"],
        label: json["label"],
        urlParameter: json["urlParameter"],
        current: json["current"],
      );

  Map<String, dynamic> toJson() => {
        "entity": entity,
        "field": field,
        "direction": direction,
        "label": label,
        "urlParameter": urlParameter,
        "current": current,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

class SpecificPrices {
  dynamic reduction;
  String? reductionType;
  String? from;
  String? to;

  SpecificPrices({
    this.reduction,
    this.reductionType,
    this.from,
    this.to,
  });

  SpecificPrices copyWith({
    dynamic reduction,
    String? reductionType,
    String? from,
    String? to,
  }) =>
      SpecificPrices(
        reduction: reduction ?? this.reduction,
        reductionType: reductionType ?? this.reductionType,
        from: from ?? this.from,
        to: to ?? this.to,
      );

  factory SpecificPrices.fromRawJson(String str) =>
      SpecificPrices.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecificPrices.fromJson(Map<String, dynamic> json) => SpecificPrices(
        reduction: json["reduction"],
        reductionType: json["reduction_type"],
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "reduction": reduction,
        "reduction_type": reductionType,
        "from": from,
        "to": to,
      };
}
