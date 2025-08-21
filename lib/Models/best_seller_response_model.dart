import 'dart:convert';

import 'package:ezkrt/Models/product_listing_model.dart';

class BestSellerResponseModel {
  final String? message;
  final int? status;
  final Data? data;
  final bool? error;

  BestSellerResponseModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory BestSellerResponseModel.fromRawJson(String str) =>
      BestSellerResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BestSellerResponseModel.fromJson(Map<String, dynamic> json) =>
      BestSellerResponseModel(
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
  final List<SearchResult>? searchResult;
  final PaginationParams? paginationParams;
  final FilterBy? filterBy;
  final List<Sorting>? sortings;

  Data({
    this.searchResult,
    this.paginationParams,
    this.filterBy,
    this.sortings,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        searchResult: json["search_result"] == null
            ? []
            : List<SearchResult>.from(
                json["search_result"]!.map((x) => SearchResult.fromJson(x))),
        paginationParams: json["pagination_params"] == null
            ? null
            : PaginationParams.fromJson(json["pagination_params"]),
        filterBy: json["filter_by"] == null
            ? null
            : FilterBy.fromJson(json["filter_by"]),
        sortings: json["sortings"] == null
            ? []
            : List<Sorting>.from(
                json["sortings"]!.map((x) => Sorting.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "search_result": searchResult == null
            ? []
            : List<dynamic>.from(searchResult!.map((x) => x.toJson())),
        "pagination_params": paginationParams?.toJson(),
        "filter_by": filterBy?.toJson(),
        "sortings": sortings == null
            ? []
            : List<dynamic>.from(sortings!.map((x) => x.toJson())),
      };
}

class FilterBy {
  final List<String>? filterGroupKeys;
  final List<FilterOption>? filterOptions;

  FilterBy({
    this.filterGroupKeys,
    this.filterOptions,
  });

  factory FilterBy.fromRawJson(String str) =>
      FilterBy.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FilterBy.fromJson(Map<String, dynamic> json) => FilterBy(
        filterGroupKeys: json["filter_group_keys"] == null
            ? []
            : List<String>.from(json["filter_group_keys"]!.map((x) => x)),
        filterOptions: json["filter_options"] == null
            ? []
            : List<FilterOption>.from(
                json["filter_options"]!.map((x) => FilterOption.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "filter_group_keys": filterGroupKeys == null
            ? []
            : List<dynamic>.from(filterGroupKeys!.map((x) => x)),
        "filter_options": filterOptions == null
            ? []
            : List<dynamic>.from(filterOptions!.map((x) => x.toJson())),
      };
}

class FilterOption {
  final String? idCriterionGroup;
  final String? criterionGroupType;
  final String? displayType;
  final String? range;
  final String? rangeNb;
  final String? idLang;
  final String? name;
  final List<Criterion>? criterions;
  final bool? isSelected;

  FilterOption({
    this.idCriterionGroup,
    this.criterionGroupType,
    this.displayType,
    this.range,
    this.rangeNb,
    this.idLang,
    this.name,
    this.criterions,
    this.isSelected,
  });

  factory FilterOption.fromRawJson(String str) =>
      FilterOption.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FilterOption.fromJson(Map<String, dynamic> json) => FilterOption(
        idCriterionGroup: json["id_criterion_group"],
        criterionGroupType: json["criterion_group_type"],
        displayType: json["display_type"],
        range: json["range"],
        rangeNb: json["range_nb"],
        idLang: json["id_lang"],
        name: json["name"],
        criterions: json["criterions"] == null
            ? []
            : List<Criterion>.from(
                json["criterions"]!.map((x) => Criterion.fromJson(x))),
        isSelected: json["is_selected"],
      );

  Map<String, dynamic> toJson() => {
        "id_criterion_group": idCriterionGroup,
        "criterion_group_type": criterionGroupType,
        "display_type": displayType,
        "range": range,
        "range_nb": rangeNb,
        "id_lang": idLang,
        "name": name,
        "criterions": criterions == null
            ? []
            : List<dynamic>.from(criterions!.map((x) => x.toJson())),
        "is_selected": isSelected,
      };
}

// class OmaDiscount {
//   String? discountPrice;
//   String? productPrice;
//   String? couponCode;
//   String? couponValue;
//   String? textColorCode;
//   String? bgColorCode;

//   OmaDiscount({
//     this.discountPrice,
//     this.productPrice,
//     this.couponCode,
//     this.couponValue,
//     this.textColorCode,
//     this.bgColorCode,
//   });

//   factory OmaDiscount.fromJson(String str) =>
//       OmaDiscount.fromMap(json.decode(str));

//   String toJson() => json.encode(toMap());

//   factory OmaDiscount.fromMap(Map<String, dynamic> json) => OmaDiscount(
//         discountPrice: json["discount_price"],
//         productPrice: json["product_price"],
//         couponCode: json["coupon_code"],
//         couponValue: json["coupon_value"],
//         textColorCode: json["text_color_code"],
//         bgColorCode: json["bg_color_code"],
//       );

//   Map<String, dynamic> toMap() => {
//         "discount_price": discountPrice,
//         "product_price": productPrice,
//         "coupon_code": couponCode,
//         "coupon_value": couponValue,
//         "text_color_code": textColorCode,
//         "bg_color_code": bgColorCode,
//       };
// }

class Criterion {
  final int? idCriterion;
  final int? idCriterionGroup;
  final String? color;
  final int? idParent;
  final String? visible;
  final int? idLang;
  final String? icon;
  final String? value;
  final String? decimalValue;
  final String? nbProduct;
  final bool? isSelected;
  final int? minPrice;
  final int? maxPrice;
  final String? minCurrencyFormated;
  final String? maxCurrencyFormated;

  Criterion({
    this.idCriterion,
    this.idCriterionGroup,
    this.color,
    this.idParent,
    this.visible,
    this.idLang,
    this.icon,
    this.value,
    this.decimalValue,
    this.nbProduct,
    this.isSelected,
    this.minPrice,
    this.maxPrice,
    this.minCurrencyFormated,
    this.maxCurrencyFormated,
  });

  factory Criterion.fromRawJson(String str) =>
      Criterion.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Criterion.fromJson(Map<String, dynamic> json) => Criterion(
        idCriterion: json["id_criterion"],
        idCriterionGroup: json["id_criterion_group"],
        color: json["color"],
        idParent: json["id_parent"],
        visible: json["visible"],
        idLang: json["id_lang"],
        icon: json["icon"],
        value: json["value"],
        decimalValue: json["decimal_value"],
        nbProduct: json["nb_product"],
        isSelected: json["is_selected"],
        minPrice: json["min_price"],
        maxPrice: json["max_price"],
        minCurrencyFormated: json["min_currency_formated"],
        maxCurrencyFormated: json["max_currency_formated"],
      );

  Map<String, dynamic> toJson() => {
        "id_criterion": idCriterion,
        "id_criterion_group": idCriterionGroup,
        "color": color,
        "id_parent": idParent,
        "visible": visible,
        "id_lang": idLang,
        "icon": icon,
        "value": value,
        "decimal_value": decimalValue,
        "nb_product": nbProduct,
        "is_selected": isSelected,
        "min_price": minPrice,
        "max_price": maxPrice,
        "min_currency_formated": minCurrencyFormated,
        "max_currency_formated": maxCurrencyFormated,
      };
}

class PaginationParams {
  final int? totalItems;
  final int? currentPage;
  final int? pagesCount;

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
  final int? productId;
  final String? name;
  final String? coverImageUrl;
  final List<String>? allImageUrls;
  final String? productUrl;
  final String? price;
  final String? discountedPrice;
  final String? deliveryMessage;
  final Review? review;
  final SpecificPrices? specificPrices;
  final String? active;
  int imageIndex = 0;
  final bool? isWishlist;
  final bool? hasDiscount;
  final bool? onSale;
  final String? condition;
  final OmaDiscount? omaDiscount;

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
      this.imageIndex = 0,
      this.isWishlist,
      this.hasDiscount,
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
  final String? entity;
  final String? field;
  final String? direction;
  final String? label;
  final String? urlParameter;
  final bool? current;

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
