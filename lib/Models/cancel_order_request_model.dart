import 'dart:convert';

class CancelOrderRequestModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  CancelOrderRequestModel({this.message, this.status, this.data, this.error});
  factory CancelOrderRequestModel.fromRawJson(String str) =>
      CancelOrderRequestModel.fromJson(json.decode(str));
  CancelOrderRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = error;
    return data;
  }
}

class Data {
  OrderCancellation? orderCancellation;

  Data({this.orderCancellation});

  Data.fromJson(Map<String, dynamic> json) {
    orderCancellation = json['order_cancellation'] != null
        ? OrderCancellation.fromJson(json['order_cancellation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (orderCancellation != null) {
      data['order_cancellation'] = orderCancellation!.toJson();
    }
    return data;
  }
}

class OrderCancellation {
  String? id;
  String? idCustomer;
  String? idProduct;
  String? idProductAttribute;
  String? idOrder;
  String? isCancelRequest;
  String? isExchangeRequest;
  String? reason;
  String? status;
  String? isRequestCancel;
  String? cancelReason;
  String? dateAdd;
  String? dateUpd;
  String? productName;

  OrderCancellation(
      {this.id,
      this.idCustomer,
      this.idProduct,
      this.idProductAttribute,
      this.idOrder,
      this.isCancelRequest,
      this.isExchangeRequest,
      this.reason,
      this.status,
      this.isRequestCancel,
      this.cancelReason,
      this.dateAdd,
      this.dateUpd,
      this.productName});

  OrderCancellation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    idCustomer = json['id_customer'];
    idProduct = json['id_product'];
    idProductAttribute = json['id_product_attribute'];
    idOrder = json['id_order'];
    isCancelRequest = json['is_cancel_request'];
    isExchangeRequest = json['is_exchange_request'];
    reason = json['reason'];
    status = json['status'];
    isRequestCancel = json['is_request_cancel'];
    cancelReason = json['cancel_reason'];
    dateAdd = json['date_add'];
    dateUpd = json['date_upd'];
    productName = json['product_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['id_customer'] = idCustomer;
    data['id_product'] = idProduct;
    data['id_product_attribute'] = idProductAttribute;
    data['id_order'] = idOrder;
    data['is_cancel_request'] = isCancelRequest;
    data['is_exchange_request'] = isExchangeRequest;
    data['reason'] = reason;
    data['status'] = status;
    data['is_request_cancel'] = isRequestCancel;
    data['cancel_reason'] = cancelReason;
    data['date_add'] = dateAdd;
    data['date_upd'] = dateUpd;
    data['product_name'] = productName;
    return data;
  }
}
