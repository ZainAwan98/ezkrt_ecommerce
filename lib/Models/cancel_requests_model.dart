import 'dart:convert';

class FetchCancelRequestModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  FetchCancelRequestModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  FetchCancelRequestModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      FetchCancelRequestModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory FetchCancelRequestModel.fromRawJson(String str) =>
      FetchCancelRequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FetchCancelRequestModel.fromJson(Map<String, dynamic> json) =>
      FetchCancelRequestModel(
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
  OrderCancellation? orderCancellation;

  Data({
    this.orderCancellation,
  });

  Data copyWith({
    OrderCancellation? orderCancellation,
  }) =>
      Data(
        orderCancellation: orderCancellation ?? this.orderCancellation,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderCancellation: json["order_cancellation"] == null
            ? null
            : OrderCancellation.fromJson(json["order_cancellation"]),
      );

  Map<String, dynamic> toJson() => {
        "order_cancellation": orderCancellation?.toJson(),
      };
}

class OrderCancellation {
  int? id;
  int? idProduct;
  int? idProductAttribute;
  int? idOrder;
  String? orderReference;
  String? reason;
  String? status;
  String? productName;
  String? requestType;
  int? quantity;

  OrderCancellation({
    this.id,
    this.idProduct,
    this.idProductAttribute,
    this.idOrder,
    this.orderReference,
    this.reason,
    this.status,
    this.productName,
    this.requestType,
    this.quantity,
  });

  OrderCancellation copyWith({
    int? id,
    int? idProduct,
    int? idProductAttribute,
    int? idOrder,
    String? orderReference,
    String? reason,
    String? status,
    String? productName,
    String? requestType,
    int? quantity,
  }) =>
      OrderCancellation(
        id: id ?? this.id,
        idProduct: idProduct ?? this.idProduct,
        idProductAttribute: idProductAttribute ?? this.idProductAttribute,
        idOrder: idOrder ?? this.idOrder,
        orderReference: orderReference ?? this.orderReference,
        reason: reason ?? this.reason,
        status: status ?? this.status,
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
        idProductAttribute: json["id_product_attribute"],
        idOrder: json["id_order"],
        orderReference: json["order_reference"],
        reason: json["reason"],
        status: json["status"],
        productName: json["product_name"],
        requestType: json["request_type"],
        quantity: json["quantity"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_product": idProduct,
        "id_product_attribute": idProductAttribute,
        "id_order": idOrder,
        "order_reference": orderReference,
        "reason": reason,
        "status": status,
        "product_name": productName,
        "request_type": requestType,
        "quantity": quantity,
      };
}
