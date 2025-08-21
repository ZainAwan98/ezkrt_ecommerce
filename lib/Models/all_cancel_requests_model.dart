import 'dart:convert';

class ListAllCancelRequestModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ListAllCancelRequestModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  ListAllCancelRequestModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      ListAllCancelRequestModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory ListAllCancelRequestModel.fromRawJson(String str) =>
      ListAllCancelRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ListAllCancelRequestModel.fromJson(Map<String, dynamic> json) =>
      ListAllCancelRequestModel(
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
  List<OrderCancellation>? orderCancellation;
  Pagination? pagination;

  Data({
    this.orderCancellation,
    this.pagination,
  });

  Data copyWith({
    List<OrderCancellation>? orderCancellation,
    Pagination? pagination,
  }) =>
      Data(
        orderCancellation: orderCancellation ?? this.orderCancellation,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderCancellation: json["order_cancellation"] == null
            ? []
            : List<OrderCancellation>.from(json["order_cancellation"]!
                .map((x) => OrderCancellation.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "order_cancellation": orderCancellation == null
            ? []
            : List<dynamic>.from(orderCancellation!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class OrderCancellation {
  int? id;
  int? idProduct;
  int? idOrder;
  String? reason;
  String? orderReference;
  String? status;
  String? productName;
  String? requestType;
  dynamic quantity;

  OrderCancellation({
    this.id,
    this.idProduct,
    this.idOrder,
    this.reason,
    this.status,
    this.orderReference,
    this.productName,
    this.requestType,
    this.quantity,
  });

  OrderCancellation copyWith({
    int? id,
    int? idProduct,
    int? idOrder,
    String? reason,
    String? status,
    String? orderReference,
    String? productName,
    String? requestType,
    int? quantity,
  }) =>
      OrderCancellation(
        id: id ?? this.id,
        idProduct: idProduct ?? this.idProduct,
        idOrder: idOrder ?? this.idOrder,
        reason: reason ?? this.reason,
        status: status ?? this.status,
        orderReference: orderReference ?? this.orderReference,
        productName: productName ?? this.productName,
        requestType: requestType ?? this.requestType,
        quantity: quantity ?? this.quantity,
      );

  factory OrderCancellation.fromRawJson(String str) =>
      OrderCancellation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderCancellation.fromJson(Map<String, dynamic> json) =>
      OrderCancellation(
        id: json["id"],
        idProduct: json["id_product"],
        idOrder: json["id_order"],
        reason: json["reason"],
        status: json["status"],
        orderReference: json["order_reference"],
        productName: json["product_name"],
        requestType: json["request_type"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_product": idProduct,
        "id_order": idOrder,
        "reason": reason,
        "status": status,
        "order_reference": orderReference,
        "product_name": productName,
        "request_type": requestType,
        "quantity": quantity,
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
