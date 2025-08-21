import 'dart:convert';

class DailyDealsResponseModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  DailyDealsResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  DailyDealsResponseModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      DailyDealsResponseModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory DailyDealsResponseModel.fromRawJson(String str) =>
      DailyDealsResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DailyDealsResponseModel.fromJson(Map<String, dynamic> json) =>
      DailyDealsResponseModel(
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
  List<ProductListHook>? productListHook;

  Data({
    this.productListHook,
  });

  Data copyWith({
    List<ProductListHook>? productListHook,
  }) =>
      Data(
        productListHook: productListHook ?? this.productListHook,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        productListHook: json["product_list_hook"] == null
            ? []
            : List<ProductListHook>.from(json["product_list_hook"]!
                .map((x) => ProductListHook.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "product_list_hook": productListHook == null
            ? []
            : List<dynamic>.from(productListHook!.map((x) => x.toJson())),
      };
}

class ProductListHook {
  int? productId;
  String? name;
  String? coverImageUrl;
  List<String>? allImageUrls;
  String? productUrl;
  String? originalPrice;
  String? price;
  String? deliveryMessage;
  Review? review;
  SpecificPrices? specificPrices;
  bool? isWishlist;
  bool? hasDiscount;

  ProductListHook({
    this.productId,
    this.name,
    this.coverImageUrl,
    this.allImageUrls,
    this.productUrl,
    this.originalPrice,
    this.price,
    this.deliveryMessage,
    this.review,
    this.specificPrices,
    this.isWishlist,
    this.hasDiscount,
  });

  ProductListHook copyWith({
    int? productId,
    String? name,
    String? coverImageUrl,
    List<String>? allImageUrls,
    String? productUrl,
    String? originalPrice,
    String? price,
    String? deliveryMessage,
    Review? review,
    SpecificPrices? specificPrices,
    bool? isWishlist,
    bool? hasDiscount,
  }) =>
      ProductListHook(
        productId: productId ?? this.productId,
        name: name ?? this.name,
        coverImageUrl: coverImageUrl ?? this.coverImageUrl,
        allImageUrls: allImageUrls ?? this.allImageUrls,
        productUrl: productUrl ?? this.productUrl,
        originalPrice: originalPrice ?? this.originalPrice,
        price: price ?? this.price,
        deliveryMessage: deliveryMessage ?? this.deliveryMessage,
        review: review ?? this.review,
        specificPrices: specificPrices ?? this.specificPrices,
        isWishlist: isWishlist ?? this.isWishlist,
        hasDiscount: hasDiscount ?? this.hasDiscount,
      );

  factory ProductListHook.fromRawJson(String str) =>
      ProductListHook.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductListHook.fromJson(Map<String, dynamic> json) =>
      ProductListHook(
        productId: json["product_id"],
        name: json["name"],
        coverImageUrl: json["cover_image_url"],
        allImageUrls: json["all_image_urls"] == null
            ? []
            : List<String>.from(json["all_image_urls"]!.map((x) => x)),
        productUrl: json["product_url"],
        originalPrice: json["original_price"],
        price: json["price"],
        deliveryMessage: json["delivery_message"],
        review: json["review"] == null ? null : Review.fromJson(json["review"]),
        specificPrices: json["specific_prices"] == null
            ? null
            : SpecificPrices.fromJson(json["specific_prices"]),
        isWishlist: json["is_wishlist"],
        hasDiscount: json["has_discount"],
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "name": name,
        "cover_image_url": coverImageUrl,
        "all_image_urls": allImageUrls == null
            ? []
            : List<dynamic>.from(allImageUrls!.map((x) => x)),
        "product_url": productUrl,
        "original_price": originalPrice,
        "price": price,
        "delivery_message": deliveryMessage,
        "review": review?.toJson(),
        "specific_prices": specificPrices?.toJson(),
        "is_wishlist": isWishlist,
        "has_discount": hasDiscount,
      };
}

class Review {
  Review();

  factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Review.fromJson(Map<String, dynamic> json) => Review();

  Map<String, dynamic> toJson() => {};
}

class SpecificPrices {
  String? reduction;
  ReductionType? reductionType;
  dynamic from;
  dynamic to;

  SpecificPrices({
    this.reduction,
    this.reductionType,
    this.from,
    this.to,
  });

  SpecificPrices copyWith({
    String? reduction,
    ReductionType? reductionType,
    dynamic from,
    dynamic to,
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
        reductionType: reductionTypeValues.map[json["reduction_type"]],
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "reduction": reduction,
        "reduction_type": reductionTypeValues.reverse[reductionType],
        "from": from,
        "to": to,
      };
}

enum FromEnum { THE_00000000000000 }

final fromEnumValues =
    EnumValues({"0000-00-00 00:00:00": FromEnum.THE_00000000000000});

enum ReductionType { AMOUNT }

final reductionTypeValues = EnumValues({"amount": ReductionType.AMOUNT});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
