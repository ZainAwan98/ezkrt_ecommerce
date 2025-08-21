// To parse this JSON data, do
//
//     final productSmartSearchModel = productSmartSearchModelFromJson(jsonString);

import 'dart:convert';

ProductSmartSearchModel productSmartSearchModelFromJson(String str) =>
    ProductSmartSearchModel.fromJson(json.decode(str));

String productSmartSearchModelToJson(ProductSmartSearchModel data) =>
    json.encode(data.toJson());

class ProductSmartSearchModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ProductSmartSearchModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory ProductSmartSearchModel.fromJson(Map<String, dynamic> json) =>
      ProductSmartSearchModel(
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

  Data({
    this.searchResult,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        searchResult: json["search_result"] == null
            ? []
            : List<SearchResult>.from(
                json["search_result"]!.map((x) => SearchResult.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "search_result": searchResult == null
            ? []
            : List<dynamic>.from(searchResult!.map((x) => x.toJson())),
      };
}

class SearchResult {
  String? idProduct;
  String? name;
  String? price;
  String? coverImageUrl;

  SearchResult({
    this.idProduct,
    this.name,
    this.price,
    this.coverImageUrl,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) => SearchResult(
        idProduct: json["id_product"],
        name: json["name"],
        price: json["price"],
        coverImageUrl: json["cover_image_url"],
      );

  Map<String, dynamic> toJson() => {
        "id_product": idProduct,
        "name": name,
        "price": price,
        "cover_image_url": coverImageUrl,
      };
}
