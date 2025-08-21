import 'dart:convert';

class OrderReturnListModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  OrderReturnListModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  OrderReturnListModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      OrderReturnListModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory OrderReturnListModel.fromRawJson(String str) =>
      OrderReturnListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderReturnListModel.fromJson(Map<String, dynamic> json) =>
      OrderReturnListModel(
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
  List<ReturnRequestList>? returnRequestList;
  Pagination? pagination;

  Data({
    this.returnRequestList,
    this.pagination,
  });

  Data copyWith({
    List<ReturnRequestList>? returnRequestList,
    Pagination? pagination,
  }) =>
      Data(
        returnRequestList: returnRequestList ?? this.returnRequestList,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        returnRequestList: json["return_request_list"] == null
            ? []
            : List<ReturnRequestList>.from(json["return_request_list"]!
                .map((x) => ReturnRequestList.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "return_request_list": returnRequestList == null
            ? []
            : List<dynamic>.from(returnRequestList!.map((x) => x.toJson())),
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

class ReturnRequestList {
  String? idRmaRequest;
  String? orderReference;
  String? productName;
  String? productQuantity;
  String? returnType;
  String? statusName;
  DateTime? dateAdd;

  ReturnRequestList({
    this.idRmaRequest,
    this.orderReference,
    this.productName,
    this.productQuantity,
    this.returnType,
    this.statusName,
    this.dateAdd,
  });

  ReturnRequestList copyWith({
    String? idRmaRequest,
    String? orderReference,
    String? productName,
    String? productQuantity,
    String? returnType,
    String? statusName,
    dynamic dateAdd,
  }) =>
      ReturnRequestList(
        idRmaRequest: idRmaRequest ?? this.idRmaRequest,
        orderReference: orderReference ?? this.orderReference,
        productName: productName ?? this.productName,
        productQuantity: productQuantity ?? this.productQuantity,
        returnType: returnType ?? this.returnType,
        statusName: statusName ?? this.statusName,
        dateAdd: dateAdd ?? this.dateAdd,
      );

  factory ReturnRequestList.fromRawJson(String str) =>
      ReturnRequestList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReturnRequestList.fromJson(Map<String, dynamic> json) =>
      ReturnRequestList(
        idRmaRequest: json["id_rma_request"],
        orderReference: json["order_reference"],
        productName: json["product_name"],
        productQuantity: json["product_quantity"],
        returnType: json["return_type"],
        statusName: json["status_name"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "id_rma_request": idRmaRequest,
        "order_reference": orderReference,
        "product_name": productName,
        "product_quantity": productQuantity,
        "return_type": returnType,
        "status_name": statusName,
        "date_add": dateAdd?.toIso8601String(),
      };
}
