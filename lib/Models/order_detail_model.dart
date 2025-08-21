import 'dart:convert';

class OrderDetailModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  OrderDetailModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  OrderDetailModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      OrderDetailModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory OrderDetailModel.fromRawJson(String str) =>
      OrderDetailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) =>
      OrderDetailModel(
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
  OrderDetail? orderDetail;

  Data({
    this.orderDetail,
  });

  Data copyWith({
    OrderDetail? orderDetail,
  }) =>
      Data(
        orderDetail: orderDetail ?? this.orderDetail,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderDetail: json["order_detail"] == null
            ? null
            : OrderDetail.fromJson(json["order_detail"]),
      );

  Map<String, dynamic> toJson() => {
        "order_detail": orderDetail?.toJson(),
      };
}

class OrderDetail {
  int? idOrder;
  String? reference;
  String? carrier;
  String? payment;
  bool? isInvoiceDownload;
  String? invoiceUrl;
  String? trackDelivery;
  DateTime? dateAdd;
  Address? deliveryAddress;
  Address? invoiceAddress;
  String? orderStatus;
  bool? isReturnable;
  List<ProductList>? productList;
  Shipping? shipping;
  List<History>? history;
  List<dynamic>? orderDiscount;
  Totals? totals;
  List<Message>? messages;

  bool? isPaymentSuccess;

  OrderDetail({
    this.idOrder,
    this.reference,
    this.carrier,
    this.payment,
    this.isInvoiceDownload,
    this.invoiceUrl,
    this.trackDelivery,
    this.dateAdd,
    this.deliveryAddress,
    this.invoiceAddress,
    this.orderStatus,
    this.isReturnable,
    this.productList,
    this.shipping,
    this.history,
    this.orderDiscount,
    this.totals,
    this.messages,
    this.isPaymentSuccess,
  });

  OrderDetail copyWith({
    int? idOrder,
    String? reference,
    String? carrier,
    String? payment,
    bool? isInvoiceDownload,
    String? invoiceUrl,
    String? trackDelivery,
    DateTime? dateAdd,
    Address? deliveryAddress,
    Address? invoiceAddress,
    String? orderStatus,
    bool? isReturnable,
    List<ProductList>? productList,
    Shipping? shipping,
    List<History>? history,
    List<dynamic>? orderDiscount,
    Totals? totals,
    List<Message>? messages,
    bool? isPaymentSuccess,
  }) =>
      OrderDetail(
        idOrder: idOrder ?? this.idOrder,
        reference: reference ?? this.reference,
        carrier: carrier ?? this.carrier,
        payment: payment ?? this.payment,
        isInvoiceDownload: isInvoiceDownload ?? this.isInvoiceDownload,
        invoiceUrl: invoiceUrl ?? this.invoiceUrl,
        trackDelivery: trackDelivery ?? this.trackDelivery,
        dateAdd: dateAdd ?? this.dateAdd,
        deliveryAddress: deliveryAddress ?? this.deliveryAddress,
        invoiceAddress: invoiceAddress ?? this.invoiceAddress,
        orderStatus: orderStatus ?? this.orderStatus,
        isReturnable: isReturnable ?? this.isReturnable,
        productList: productList ?? this.productList,
        shipping: shipping ?? this.shipping,
        history: history ?? this.history,
        orderDiscount: orderDiscount ?? this.orderDiscount,
        totals: totals ?? this.totals,
        messages: messages ?? this.messages,
        isPaymentSuccess: isPaymentSuccess ?? this.isPaymentSuccess,
      );

  factory OrderDetail.fromRawJson(String str) =>
      OrderDetail.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
        idOrder: json["id_order"],
        reference: json["reference"],
        carrier: json["carrier"],
        payment: json["payment"],
        isInvoiceDownload: json["is_invoice_download"],
        invoiceUrl: json["invoice_url"],
        trackDelivery: json["track_delivery"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
        deliveryAddress: json["delivery_address"] == null
            ? null
            : Address.fromJson(json["delivery_address"]),
        invoiceAddress: json["invoice_address"] == null
            ? null
            : Address.fromJson(json["invoice_address"]),
        orderStatus: json["order_status"],
        isReturnable: json["is_returnable"],
        productList: json["product_list"] == null
            ? []
            : List<ProductList>.from(
                json["product_list"]!.map((x) => ProductList.fromJson(x))),
        shipping: json["shipping"] == null
            ? null
            : Shipping.fromJson(json["shipping"]),
        history: json["history"] == null
            ? []
            : List<History>.from(
                json["history"]!.map((x) => History.fromJson(x))),
        orderDiscount: json["order_discount"] == null
            ? []
            : List<dynamic>.from(json["order_discount"]!.map((x) => x)),
        totals: json["totals"] == null ? null : Totals.fromJson(json["totals"]),
        messages: json["messages"] == null
            ? []
            : List<Message>.from(
                json["messages"]!.map((x) => Message.fromJson(x))),
        isPaymentSuccess: json["is_payment_success"],
      );

  Map<String, dynamic> toJson() => {
        "id_order": idOrder,
        "reference": reference,
        "carrier": carrier,
        "payment": payment,
        "is_invoice_download": isInvoiceDownload,
        "invoice_url": invoiceUrl,
        "track_delivery": trackDelivery,
        "date_add": dateAdd?.toIso8601String(),
        "delivery_address": deliveryAddress?.toJson(),
        "invoice_address": invoiceAddress?.toJson(),
        "order_status": orderStatus,
        "is_returnable": isReturnable,
        "product_list": productList == null
            ? []
            : List<dynamic>.from(productList!.map((x) => x.toJson())),
        "shipping": shipping?.toJson(),
        "history": history == null
            ? []
            : List<dynamic>.from(history!.map((x) => x.toJson())),
        "order_discount": orderDiscount == null
            ? []
            : List<dynamic>.from(orderDiscount!.map((x) => x)),
        "totals": totals?.toJson(),
        "messages": messages == null
            ? []
            : List<dynamic>.from(messages!.map((x) => x.toJson())),
        "is_payment_success": isPaymentSuccess,
      };
}

class Message {
  int? idCustomerMessage;
  int? idCustomerThread;
  String? message;
  String? name;
  String? messageDate;
  bool? isAdmin;

  Message({
    this.idCustomerMessage,
    this.idCustomerThread,
    this.message,
    this.name,
    this.messageDate,
    this.isAdmin,
  });

  Message copyWith({
    int? idCustomerMessage,
    int? idCustomerThread,
    String? message,
    String? name,
    String? messageDate,
    bool? isAdmin,
  }) =>
      Message(
        idCustomerMessage: idCustomerMessage ?? this.idCustomerMessage,
        idCustomerThread: idCustomerThread ?? this.idCustomerThread,
        message: message ?? this.message,
        name: name ?? this.name,
        messageDate: messageDate ?? this.messageDate,
        isAdmin: isAdmin ?? this.isAdmin,
      );

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        idCustomerMessage: json["id_customer_message"],
        idCustomerThread: json["id_customer_thread"],
        message: json["message"],
        name: json["name"],
        messageDate: json["message_date"],
        isAdmin: json["is_admin"],
      );

  Map<String, dynamic> toJson() => {
        "id_customer_message": idCustomerMessage,
        "id_customer_thread": idCustomerThread,
        "message": message,
        "name": name,
        "message_date": messageDate,
        "is_admin": isAdmin,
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

class History {
  int? idOrderState;
  String? statusName;
  String? color;
  DateTime? dateAdd;

  History({
    this.idOrderState,
    this.statusName,
    this.color,
    this.dateAdd,
  });

  History copyWith({
    int? idOrderState,
    String? statusName,
    String? color,
    DateTime? dateAdd,
  }) =>
      History(
        idOrderState: idOrderState ?? this.idOrderState,
        statusName: statusName ?? this.statusName,
        color: color ?? this.color,
        dateAdd: dateAdd ?? this.dateAdd,
      );

  factory History.fromRawJson(String str) => History.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory History.fromJson(Map<String, dynamic> json) => History(
        idOrderState: json["id_order_state"],
        statusName: json["status_name"],
        color: json["color"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "id_order_state": idOrderState,
        "status_name": statusName,
        "color": color,
        "date_add": dateAdd?.toIso8601String(),
      };
}

class ProductList {
  int? idOrderDetail;
  int? productId;
  int? productAttributeId;
  String? name;
  String? coverImageUrl;
  List<String>? allImageUrls;
  String? productUrl;
  dynamic originalPrice;
  dynamic price;
  Review? specificPrice;
  String? deliveryMessage;
  int? productQuantity;
  Review? review;
  String? active;
  bool? isReturned;
  bool? canCancel;
  bool? canReturn;
  bool? isCancelled;
  String? returnEligibleDate;
  bool? isWishlist;
  bool? hasDiscount;

  ProductList({
    this.idOrderDetail,
    this.productId,
    this.productAttributeId,
    this.name,
    this.coverImageUrl,
    this.allImageUrls,
    this.productUrl,
    this.originalPrice,
    this.price,
    this.specificPrice,
    this.deliveryMessage,
    this.productQuantity,
    this.review,
    this.active,
    this.isReturned,
    this.canCancel,
    this.canReturn,
    this.isCancelled,
    this.returnEligibleDate,
    this.isWishlist,
    this.hasDiscount,
  });

  ProductList copyWith({
    int? idOrderDetail,
    int? productId,
    int? productAttributeId,
    String? name,
    String? coverImageUrl,
    List<String>? allImageUrls,
    String? productUrl,
    String? originalPrice,
    String? price,
    Review? specificPrice,
    String? deliveryMessage,
    int? productQuantity,
    Review? review,
    String? active,
    bool? isReturned,
    bool? canCancel,
    bool? canReturn,
    bool? isCancelled,
    String? returnEligibleDate,
    bool? isWishlist,
    bool? hasDiscount,
  }) =>
      ProductList(
        idOrderDetail: idOrderDetail ?? this.idOrderDetail,
        productId: productId ?? this.productId,
        productAttributeId: productAttributeId ?? this.productAttributeId,
        name: name ?? this.name,
        coverImageUrl: coverImageUrl ?? this.coverImageUrl,
        allImageUrls: allImageUrls ?? this.allImageUrls,
        productUrl: productUrl ?? this.productUrl,
        originalPrice: originalPrice ?? this.originalPrice,
        price: price ?? this.price,
        specificPrice: specificPrice ?? this.specificPrice,
        deliveryMessage: deliveryMessage ?? this.deliveryMessage,
        productQuantity: productQuantity ?? this.productQuantity,
        review: review ?? this.review,
        active: active ?? this.active,
        isReturned: isReturned ?? this.isReturned,
        canCancel: canCancel ?? this.canCancel,
        canReturn: canReturn ?? this.canReturn,
        isCancelled: isCancelled ?? this.isCancelled,
        returnEligibleDate: returnEligibleDate ?? this.returnEligibleDate,
        isWishlist: isWishlist ?? this.isWishlist,
        hasDiscount: hasDiscount ?? this.hasDiscount,
      );

  factory ProductList.fromRawJson(String str) =>
      ProductList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductList.fromJson(Map<String, dynamic> json) => ProductList(
        idOrderDetail: json["id_order_detail"],
        productId: json["product_id"],
        productAttributeId: json["product_attribute_id"],
        name: json["name"],
        coverImageUrl: json["cover_image_url"],
        allImageUrls: json["all_image_urls"] == null
            ? []
            : List<String>.from(json["all_image_urls"]!.map((x) => x)),
        productUrl: json["product_url"],
        originalPrice: json["original_price"],
        price: json["price"],
        specificPrice: json["specific_price"] == null
            ? null
            : Review.fromJson(json["specific_price"]),
        deliveryMessage: json["delivery_message"],
        productQuantity: json["product_quantity"],
        review: json["review"] == null ? null : Review.fromJson(json["review"]),
        active: json["active"],
        isReturned: json["is_returned"],
        canCancel: json["can_cancel"],
        canReturn: json["can_return"],
        isCancelled: json["is_cancelled"],
        returnEligibleDate: json["return_eligible_date"],
        isWishlist: json["is_wishlist"],
        hasDiscount: json["has_discount"],
      );

  Map<String, dynamic> toJson() => {
        "id_order_detail": idOrderDetail,
        "product_id": productId,
        "product_attribute_id": productAttributeId,
        "name": name,
        "cover_image_url": coverImageUrl,
        "all_image_urls": allImageUrls == null
            ? []
            : List<dynamic>.from(allImageUrls!.map((x) => x)),
        "product_url": productUrl,
        "original_price": originalPrice,
        "price": price,
        "specific_price": specificPrice?.toJson(),
        "delivery_message": deliveryMessage,
        "product_quantity": productQuantity,
        "review": review?.toJson(),
        "active": active,
        "is_returned": isReturned,
        "can_cancel": canCancel,
        "can_return": canReturn,
        "is_cancelled": isCancelled,
        "return_eligible_date": returnEligibleDate,
        "is_wishlist": isWishlist,
        "has_discount": hasDiscount,
      };
}

class Review {
  Review();

  // Review copyWith({
  // }) =>
  //     Review(
  //     );

  factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Review.fromJson(Map<String, dynamic> json) => Review();

  Map<String, dynamic> toJson() => {};
}

class Shipping {
  String? idCarrier;
  String? carrierName;
  String? type;
  String? trackingNumber;
  String? orderStateName;
  String? stateName;
  DateTime? shippingDate;
  String? shippingCost;
  String? tracking;

  Shipping({
    this.idCarrier,
    this.carrierName,
    this.type,
    this.trackingNumber,
    this.orderStateName,
    this.stateName,
    this.shippingDate,
    this.shippingCost,
    this.tracking,
  });

  Shipping copyWith({
    String? idCarrier,
    String? carrierName,
    String? type,
    String? trackingNumber,
    String? orderStateName,
    String? stateName,
    DateTime? shippingDate,
    String? shippingCost,
    String? tracking,
  }) =>
      Shipping(
        idCarrier: idCarrier ?? this.idCarrier,
        carrierName: carrierName ?? this.carrierName,
        type: type ?? this.type,
        trackingNumber: trackingNumber ?? this.trackingNumber,
        orderStateName: orderStateName ?? this.orderStateName,
        stateName: stateName ?? this.stateName,
        shippingDate: shippingDate ?? this.shippingDate,
        shippingCost: shippingCost ?? this.shippingCost,
        tracking: tracking ?? this.tracking,
      );

  factory Shipping.fromRawJson(String str) =>
      Shipping.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
        idCarrier: json["id_carrier"],
        carrierName: json["carrier_name"],
        type: json["type"],
        trackingNumber: json["tracking_number"],
        orderStateName: json["order_state_name"],
        stateName: json["state_name"],
        shippingDate: json["shipping_date"] == null
            ? null
            : DateTime.parse(json["shipping_date"]),
        shippingCost: json["shipping_cost"],
        tracking: json["tracking"],
      );

  Map<String, dynamic> toJson() => {
        "id_carrier": idCarrier,
        "carrier_name": carrierName,
        "type": type,
        "tracking_number": trackingNumber,
        "order_state_name": orderStateName,
        "state_name": stateName,
        "shipping_date":
            "${shippingDate!.year.toString().padLeft(4, '0')}-${shippingDate!.month.toString().padLeft(2, '0')}-${shippingDate!.day.toString().padLeft(2, '0')}",
        "shipping_cost": shippingCost,
        "tracking": tracking,
      };
}

class Totals {
  String? paymentFeeLabel;
  String? subTotal;
  String? discountedPrice;
  String? shipping;
  String? total;
  String? paymentFee;

  Totals(
      {this.subTotal,
      this.paymentFeeLabel,
      this.discountedPrice,
      this.shipping,
      this.total,
      this.paymentFee});

  Totals copyWith({
    String? subTotal,
    String? paymentFeeLabel,
    String? discountedPrice,
    String? shipping,
    String? total,
    String? paymentFee,
  }) =>
      Totals(
        subTotal: subTotal ?? this.subTotal,
        paymentFeeLabel: paymentFeeLabel ?? this.paymentFeeLabel,
        discountedPrice: discountedPrice ?? this.discountedPrice,
        shipping: shipping ?? this.shipping,
        total: total ?? this.total,
        paymentFee: paymentFee ?? this.paymentFee,
      );

  factory Totals.fromRawJson(String str) => Totals.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Totals.fromJson(Map<String, dynamic> json) => Totals(
        paymentFeeLabel: json["payment_fee_label"],
        subTotal: json["sub_total"],
        discountedPrice: json["discounted_price"],
        shipping: json["shipping"],
        total: json["total"],
        paymentFee: json["payment_fee"],
      );

  Map<String, dynamic> toJson() => {
        "payment_fee_label": paymentFeeLabel,
        "sub_total": subTotal,
        "discounted_price": discountedPrice,
        "shipping": shipping,
        "total": total,
        "payment_fee": paymentFee,
      };
}
