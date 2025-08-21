import 'dart:convert';

class OrderReturnDetailsModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  OrderReturnDetailsModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  OrderReturnDetailsModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      OrderReturnDetailsModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory OrderReturnDetailsModel.fromRawJson(String str) =>
      OrderReturnDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderReturnDetailsModel.fromJson(Map<String, dynamic> json) =>
      OrderReturnDetailsModel(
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
  ReturnRequest? returnRequest;

  Data({
    this.returnRequest,
  });

  Data copyWith({
    ReturnRequest? returnRequest,
  }) =>
      Data(
        returnRequest: returnRequest ?? this.returnRequest,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        returnRequest: json["return_request"] == null
            ? null
            : ReturnRequest.fromJson(json["return_request"]),
      );

  Map<String, dynamic> toJson() => {
        "return_request": returnRequest?.toJson(),
      };
}

class ReturnRequest {
  RmaRequestDetail? rmaRequestDetail;
  List<RmaState>? rmaStates;
  String? currentRmaState;
  List<Conversation>? conversation;
  String? payment;

  ReturnRequest({
    this.rmaRequestDetail,
    this.rmaStates,
    this.currentRmaState,
    this.conversation,
    this.payment,
  });

  ReturnRequest copyWith({
    RmaRequestDetail? rmaRequestDetail,
    List<RmaState>? rmaStates,
    String? currentRmaState,
    List<Conversation>? conversation,
    String? payment,
  }) =>
      ReturnRequest(
        rmaRequestDetail: rmaRequestDetail ?? this.rmaRequestDetail,
        rmaStates: rmaStates ?? this.rmaStates,
        currentRmaState: currentRmaState ?? this.currentRmaState,
        conversation: conversation ?? this.conversation,
        payment: payment ?? this.payment,
      );

  factory ReturnRequest.fromRawJson(String str) =>
      ReturnRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReturnRequest.fromJson(Map<String, dynamic> json) => ReturnRequest(
        rmaRequestDetail: json["rma_request_detail"] == null
            ? null
            : RmaRequestDetail.fromJson(json["rma_request_detail"]),
        rmaStates: json["rma_states"] == null
            ? []
            : List<RmaState>.from(
                json["rma_states"]!.map((x) => RmaState.fromJson(x))),
        currentRmaState: json["current_rma_state"],
        conversation: json["conversation"] == null
            ? []
            : List<Conversation>.from(
                json["conversation"]!.map((x) => Conversation.fromJson(x))),
        payment: json["payment"],
      );

  Map<String, dynamic> toJson() => {
        "rma_request_detail": rmaRequestDetail?.toJson(),
        "rma_states": rmaStates == null
            ? []
            : List<dynamic>.from(rmaStates!.map((x) => x.toJson())),
        "current_rma_state": currentRmaState,
        "conversation": conversation == null
            ? []
            : List<dynamic>.from(conversation!.map((x) => x.toJson())),
        "payment": payment,
      };
}

class Conversation {
  int? idDiscussion;
  int? idRmaRequest;
  int? replyFrom;
  String? message;
  DateTime? dateAdd;
  int? read;
  int? private;
  String? fileName;

  Conversation({
    this.idDiscussion,
    this.idRmaRequest,
    this.replyFrom,
    this.message,
    this.dateAdd,
    this.read,
    this.private,
    this.fileName,
  });

  Conversation copyWith({
    int? idDiscussion,
    int? idRmaRequest,
    int? replyFrom,
    String? message,
    DateTime? dateAdd,
    int? read,
    int? private,
    String? fileName,
  }) =>
      Conversation(
        idDiscussion: idDiscussion ?? this.idDiscussion,
        idRmaRequest: idRmaRequest ?? this.idRmaRequest,
        replyFrom: replyFrom ?? this.replyFrom,
        message: message ?? this.message,
        dateAdd: dateAdd ?? this.dateAdd,
        read: read ?? this.read,
        private: private ?? this.private,
        fileName: fileName ?? this.fileName,
      );

  factory Conversation.fromRawJson(String str) =>
      Conversation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Conversation.fromJson(Map<String, dynamic> json) => Conversation(
        idDiscussion: json["id_discussion"],
        idRmaRequest: json["id_rma_request"],
        replyFrom: json["reply_from"],
        message: json["message"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
        read: json["read"],
        private: json["private"],
        fileName: json["file_name"],
      );

  Map<String, dynamic> toJson() => {
        "id_discussion": idDiscussion,
        "id_rma_request": idRmaRequest,
        "reply_from": replyFrom,
        "message": message,
        "date_add": dateAdd?.toIso8601String(),
        "read": read,
        "private": private,
        "file_name": fileName,
      };
}

class RmaRequestDetail {
  int? idRmaRequest;
  String? idOrder;
  String? description;
  DateTime? dateAdd;
  String? orderReference;
  Address? address;
  Totals? totals;
  String? returnType;
  String? returnReason;
  Product? product;

  RmaRequestDetail({
    this.idRmaRequest,
    this.idOrder,
    this.description,
    this.dateAdd,
    this.orderReference,
    this.address,
    this.totals,
    this.returnType,
    this.returnReason,
    this.product,
  });

  RmaRequestDetail copyWith({
    int? idRmaRequest,
    String? idOrder,
    String? description,
    DateTime? dateAdd,
    String? orderReference,
    Address? address,
    Totals? totals,
    String? returnType,
    String? returnReason,
    Product? product,
  }) =>
      RmaRequestDetail(
        idRmaRequest: idRmaRequest ?? this.idRmaRequest,
        idOrder: idOrder ?? this.idOrder,
        description: description ?? this.description,
        dateAdd: dateAdd ?? this.dateAdd,
        orderReference: orderReference ?? this.orderReference,
        address: address ?? this.address,
        totals: totals ?? this.totals,
        returnType: returnType ?? this.returnType,
        returnReason: returnReason ?? this.returnReason,
        product: product ?? this.product,
      );

  factory RmaRequestDetail.fromRawJson(String str) =>
      RmaRequestDetail.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RmaRequestDetail.fromJson(Map<String, dynamic> json) =>
      RmaRequestDetail(
        idRmaRequest: json["id_rma_request"],
        idOrder: json["id_order"],
        description: json["description"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
        orderReference: json["order_reference"],
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
        totals: json["totals"] == null ? null : Totals.fromJson(json["totals"]),
        returnType: json["return_type"],
        returnReason: json["return_reason"],
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id_rma_request": idRmaRequest,
        "id_order": idOrder,
        "description": description,
        "date_add": dateAdd?.toIso8601String(),
        "order_reference": orderReference,
        "address": address?.toJson(),
        "totals": totals?.toJson(),
        "return_type": returnType,
        "return_reason": returnReason,
        "product": product?.toJson(),
      };
}

class Address {
  String? title;
  String? address1;
  String? city;
  String? state;
  String? region;
  String? phoneMobile;

  Address({
    this.title,
    this.address1,
    this.city,
    this.state,
    this.region,
    this.phoneMobile,
  });

  Address copyWith({
    String? title,
    String? address1,
    String? city,
    String? state,
    String? region,
    String? phoneMobile,
  }) =>
      Address(
        title: title ?? this.title,
        address1: address1 ?? this.address1,
        city: city ?? this.city,
        state: state ?? this.state,
        region: region ?? this.region,
        phoneMobile: phoneMobile ?? this.phoneMobile,
      );

  factory Address.fromRawJson(String str) => Address.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        title: json["title"],
        address1: json["address1"],
        city: json["city"],
        state: json["state"],
        region: json["region"],
        phoneMobile: json["phone_mobile"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "address1": address1,
        "city": city,
        "state": state,
        "region": region,
        "phone_mobile": phoneMobile,
      };
}

class Product {
  String? productQuantity;
  String? productName;
  String? unitPriceTaxIncl;
  String? productImage;

  Product({
    this.productQuantity,
    this.productName,
    this.unitPriceTaxIncl,
    this.productImage,
  });

  Product copyWith({
    String? productQuantity,
    String? productName,
    String? unitPriceTaxIncl,
    String? productImage,
  }) =>
      Product(
        productQuantity: productQuantity ?? this.productQuantity,
        productName: productName ?? this.productName,
        unitPriceTaxIncl: unitPriceTaxIncl ?? this.unitPriceTaxIncl,
        productImage: productImage ?? this.productImage,
      );

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        productQuantity: json["product_quantity"],
        productName: json["product_name"],
        unitPriceTaxIncl: json["unit_price_tax_incl"],
        productImage: json["product_image"],
      );

  Map<String, dynamic> toJson() => {
        "product_quantity": productQuantity,
        "product_name": productName,
        "unit_price_tax_incl": unitPriceTaxIncl,
        "product_image": productImage,
      };
}

class Totals {
  String? total;
  String? totalPaid;
  String? totalIncludingTax;
  String? totalExcludingTax;
  String? shippingTotal;

  Totals({
    this.total,
    this.totalPaid,
    this.totalIncludingTax,
    this.totalExcludingTax,
    this.shippingTotal,
  });

  Totals copyWith({
    String? total,
    String? totalPaid,
    String? totalIncludingTax,
    String? totalExcludingTax,
    String? shippingTotal,
  }) =>
      Totals(
        total: total ?? this.total,
        totalPaid: totalPaid ?? this.totalPaid,
        totalIncludingTax: totalIncludingTax ?? this.totalIncludingTax,
        totalExcludingTax: totalExcludingTax ?? this.totalExcludingTax,
        shippingTotal: shippingTotal ?? this.shippingTotal,
      );

  factory Totals.fromRawJson(String str) => Totals.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Totals.fromJson(Map<String, dynamic> json) => Totals(
        total: json["total"],
        totalPaid: json["total_paid"],
        totalIncludingTax: json["total_including_tax"],
        totalExcludingTax: json["total_excluding_tax"],
        shippingTotal: json["shipping_total"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "total_paid": totalPaid,
        "total_including_tax": totalIncludingTax,
        "total_excluding_tax": totalExcludingTax,
        "shipping_total": shippingTotal,
      };
}

class RmaState {
  String? idRmaState;
  String? name;
  List<History>? history;

  RmaState({
    this.idRmaState,
    this.name,
    this.history,
  });

  RmaState copyWith({
    String? idRmaState,
    String? name,
    List<History>? history,
  }) =>
      RmaState(
        idRmaState: idRmaState ?? this.idRmaState,
        name: name ?? this.name,
        history: history ?? this.history,
      );

  factory RmaState.fromRawJson(String str) =>
      RmaState.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RmaState.fromJson(Map<String, dynamic> json) => RmaState(
        idRmaState: json["id_rma_state"],
        name: json["name"],
        history: json["history"] == null
            ? []
            : List<History>.from(
                json["history"]!.map((x) => History.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id_rma_state": idRmaState,
        "name": name,
        "history": history == null
            ? []
            : List<dynamic>.from(history!.map((x) => x.toJson())),
      };
}

class History {
  String? idRmaStatus;
  String? isPickup;
  String? isReceived;
  String? isRefunded;
  String? active;
  String? description;
  String? status;
  DateTime? dateAdd;

  History({
    this.idRmaStatus,
    this.isPickup,
    this.isReceived,
    this.isRefunded,
    this.active,
    this.description,
    this.status,
    this.dateAdd,
  });

  History copyWith({
    String? idRmaStatus,
    String? isPickup,
    String? isReceived,
    String? isRefunded,
    String? active,
    String? description,
    String? status,
    DateTime? dateAdd,
  }) =>
      History(
        idRmaStatus: idRmaStatus ?? this.idRmaStatus,
        isPickup: isPickup ?? this.isPickup,
        isReceived: isReceived ?? this.isReceived,
        isRefunded: isRefunded ?? this.isRefunded,
        active: active ?? this.active,
        description: description ?? this.description,
        status: status ?? this.status,
        dateAdd: dateAdd ?? this.dateAdd,
      );

  factory History.fromRawJson(String str) => History.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory History.fromJson(Map<String, dynamic> json) => History(
        idRmaStatus: json["id_rma_status"],
        isPickup: json["is_pickup"],
        isReceived: json["is_received"],
        isRefunded: json["is_refunded"],
        active: json["active"],
        description: json["description"],
        status: json["status"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "id_rma_status": idRmaStatus,
        "is_pickup": isPickup,
        "is_received": isReceived,
        "is_refunded": isRefunded,
        "active": active,
        "description": description,
        "status": status,
        "date_add": dateAdd?.toIso8601String(),
      };
}
