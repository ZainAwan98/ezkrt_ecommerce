import 'dart:convert';

class BuyNowModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  BuyNowModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  BuyNowModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      BuyNowModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory BuyNowModel.fromRawJson(String str) =>
      BuyNowModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BuyNowModel.fromJson(Map<String, dynamic> json) => BuyNowModel(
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
  CartDetails? cartDetails;

  Data({
    this.cartDetails,
  });

  Data copyWith({
    CartDetails? cartDetails,
  }) =>
      Data(
        cartDetails: cartDetails ?? this.cartDetails,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        cartDetails: json["cart_details"] == null
            ? null
            : CartDetails.fromJson(json["cart_details"]),
      );

  Map<String, dynamic> toJson() => {
        "cart_details": cartDetails?.toJson(),
      };
}

class CartDetails {
  int? idCart;
  int? idShopGroup;
  int? idShop;
  int? idAddressDelivery;
  int? idAddressInvoice;
  int? idCurrency;
  int? idCustomer;
  int? idLang;
  dynamic gift;
  dynamic giftMessage;
  int? idCarrier;
  dynamic subTotal;
  dynamic discountAmount;
  dynamic shippingPrice;
  dynamic totalPrice;
  List<dynamic>? cartRule;
  List<Product>? products;
  List<HighlightedDiscount>? highlightedDiscounts;

  CartDetails({
    this.idCart,
    this.idShopGroup,
    this.idShop,
    this.idAddressDelivery,
    this.idAddressInvoice,
    this.idCurrency,
    this.idCustomer,
    this.idLang,
    this.gift,
    this.giftMessage,
    this.idCarrier,
    this.subTotal,
    this.discountAmount,
    this.shippingPrice,
    this.totalPrice,
    this.cartRule,
    this.products,
    this.highlightedDiscounts,
  });

  CartDetails copyWith({
    int? idCart,
    int? idShopGroup,
    int? idShop,
    int? idAddressDelivery,
    int? idAddressInvoice,
    int? idCurrency,
    int? idCustomer,
    int? idLang,
    dynamic gift,
    dynamic giftMessage,
    int? idCarrier,
    dynamic subTotal,
    dynamic discountAmount,
    dynamic shippingPrice,
    dynamic totalPrice,
    List<dynamic>? cartRule,
    List<Product>? products,
    List<HighlightedDiscount>? highlightedDiscounts,
  }) =>
      CartDetails(
        idCart: idCart ?? this.idCart,
        idShopGroup: idShopGroup ?? this.idShopGroup,
        idShop: idShop ?? this.idShop,
        idAddressDelivery: idAddressDelivery ?? this.idAddressDelivery,
        idAddressInvoice: idAddressInvoice ?? this.idAddressInvoice,
        idCurrency: idCurrency ?? this.idCurrency,
        idCustomer: idCustomer ?? this.idCustomer,
        idLang: idLang ?? this.idLang,
        gift: gift ?? this.gift,
        giftMessage: giftMessage ?? this.giftMessage,
        idCarrier: idCarrier ?? this.idCarrier,
        subTotal: subTotal ?? this.subTotal,
        discountAmount: discountAmount ?? this.discountAmount,
        shippingPrice: shippingPrice ?? this.shippingPrice,
        totalPrice: totalPrice ?? this.totalPrice,
        cartRule: cartRule ?? this.cartRule,
        products: products ?? this.products,
        highlightedDiscounts: highlightedDiscounts ?? this.highlightedDiscounts,
      );

  factory CartDetails.fromRawJson(String str) =>
      CartDetails.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartDetails.fromJson(Map<String, dynamic> json) => CartDetails(
        idCart: json["id_cart"],
        idShopGroup: json["id_shop_group"],
        idShop: json["id_shop"],
        idAddressDelivery: json["id_address_delivery"],
        idAddressInvoice: json["id_address_invoice"],
        idCurrency: json["id_currency"],
        idCustomer: json["id_customer"],
        idLang: json["id_lang"],
        gift: json["gift"],
        giftMessage: json["gift_message"],
        idCarrier: json["id_carrier"],
        subTotal: json["sub_total"],
        discountAmount: json["discount_amount"],
        shippingPrice: json["shipping_price"],
        totalPrice: json["total_price"],
        cartRule: json["cart_rule"] == null
            ? []
            : List<dynamic>.from(json["cart_rule"]!.map((x) => x)),
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x))),
        highlightedDiscounts: json["highlighted_discounts"] == null
            ? []
            : List<HighlightedDiscount>.from(json["highlighted_discounts"]!
                .map((x) => HighlightedDiscount.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id_cart": idCart,
        "id_shop_group": idShopGroup,
        "id_shop": idShop,
        "id_address_delivery": idAddressDelivery,
        "id_address_invoice": idAddressInvoice,
        "id_currency": idCurrency,
        "id_customer": idCustomer,
        "id_lang": idLang,
        "gift": gift,
        "gift_message": giftMessage,
        "id_carrier": idCarrier,
        "sub_total": subTotal,
        "discount_amount": discountAmount,
        "shipping_price": shippingPrice,
        "total_price": totalPrice,
        "cart_rule":
            cartRule == null ? [] : List<dynamic>.from(cartRule!.map((x) => x)),
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "highlighted_discounts": highlightedDiscounts == null
            ? []
            : List<dynamic>.from(highlightedDiscounts!.map((x) => x.toJson())),
      };
}

class HighlightedDiscount {
  String? idCartRule;
  String? code;
  String? name;
  DateTime? dateFrom;
  DateTime? dateTo;
  String? reductionAmount;

  HighlightedDiscount({
    this.idCartRule,
    this.code,
    this.name,
    this.dateFrom,
    this.dateTo,
    this.reductionAmount,
  });

  HighlightedDiscount copyWith({
    String? idCartRule,
    String? code,
    String? name,
    DateTime? dateFrom,
    DateTime? dateTo,
    dynamic reductionAmount,
  }) =>
      HighlightedDiscount(
        idCartRule: idCartRule ?? this.idCartRule,
        code: code ?? this.code,
        name: name ?? this.name,
        dateFrom: dateFrom ?? this.dateFrom,
        dateTo: dateTo ?? this.dateTo,
        reductionAmount: reductionAmount ?? this.reductionAmount,
      );

  factory HighlightedDiscount.fromRawJson(String str) =>
      HighlightedDiscount.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HighlightedDiscount.fromJson(Map<String, dynamic> json) =>
      HighlightedDiscount(
        idCartRule: json["id_cart_rule"],
        code: json["code"],
        name: json["name"],
        dateFrom: json["date_from"] == null
            ? null
            : DateTime.parse(json["date_from"]),
        dateTo:
            json["date_to"] == null ? null : DateTime.parse(json["date_to"]),
        reductionAmount: json["reduction_amount"],
      );

  Map<String, dynamic> toJson() => {
        "id_cart_rule": idCartRule,
        "code": code,
        "name": name,
        "date_from": dateFrom?.toIso8601String(),
        "date_to": dateTo?.toIso8601String(),
        "reduction_amount": reductionAmount,
      };
}

class Product {
  int? idProductAttribute;
  int? idProduct;
  int? cartQuantity;
  String? idCustomization;
  String? name;
  String? image;
  String? productUrl;
  String? onSale;
  dynamic originalPrice;
  dynamic price;
  int? quantity;
  String? idAddressDelivery;
  int? reduction;
  dynamic total;
  bool? inStock;
  dynamic attributes;
  dynamic attributesSmall;
  String? deliveryMessage;
  bool? isWishlist;
  bool? hasDiscount;

  Product({
    this.idProductAttribute,
    this.idProduct,
    this.cartQuantity,
    this.idCustomization,
    this.name,
    this.image,
    this.productUrl,
    this.onSale,
    this.originalPrice,
    this.price,
    this.quantity,
    this.idAddressDelivery,
    this.reduction,
    this.total,
    this.inStock,
    this.attributes,
    this.attributesSmall,
    this.deliveryMessage,
    this.isWishlist,
    this.hasDiscount,
  });

  Product copyWith({
    int? idProductAttribute,
    int? idProduct,
    int? cartQuantity,
    String? idCustomization,
    String? name,
    String? image,
    String? productUrl,
    String? onSale,
    dynamic originalPrice,
    dynamic price,
    int? quantity,
    String? idAddressDelivery,
    int? reduction,
    dynamic total,
    bool? inStock,
    dynamic attributes,
    dynamic attributesSmall,
    String? deliveryMessage,
    bool? isWishlist,
    bool? hasDiscount,
  }) =>
      Product(
        idProductAttribute: idProductAttribute ?? this.idProductAttribute,
        idProduct: idProduct ?? this.idProduct,
        cartQuantity: cartQuantity ?? this.cartQuantity,
        idCustomization: idCustomization ?? this.idCustomization,
        name: name ?? this.name,
        image: image ?? this.image,
        productUrl: productUrl ?? this.productUrl,
        onSale: onSale ?? this.onSale,
        originalPrice: originalPrice ?? this.originalPrice,
        price: price ?? this.price,
        quantity: quantity ?? this.quantity,
        idAddressDelivery: idAddressDelivery ?? this.idAddressDelivery,
        reduction: reduction ?? this.reduction,
        total: total ?? this.total,
        inStock: inStock ?? this.inStock,
        attributes: attributes ?? this.attributes,
        attributesSmall: attributesSmall ?? this.attributesSmall,
        deliveryMessage: deliveryMessage ?? this.deliveryMessage,
        isWishlist: isWishlist ?? this.isWishlist,
        hasDiscount: hasDiscount ?? this.hasDiscount,
      );

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        idProductAttribute: json["id_product_attribute"],
        idProduct: json["id_product"],
        cartQuantity: json["cart_quantity"],
        idCustomization: json["id_customization"],
        name: json["name"],
        image: json["image"],
        productUrl: json["product_url"],
        onSale: json["on_sale"],
        originalPrice: json["original_price"],
        price: json["price"],
        quantity: json["quantity"],
        idAddressDelivery: json["id_address_delivery"],
        reduction: json["reduction"],
        total: json["total"],
        inStock: json["in_stock"],
        attributes: json["attributes"],
        attributesSmall: json["attributes_small"],
        deliveryMessage: json["delivery_message"],
        isWishlist: json["is_wishlist"],
        hasDiscount: json["has_discount"],
      );

  Map<String, dynamic> toJson() => {
        "id_product_attribute": idProductAttribute,
        "id_product": idProduct,
        "cart_quantity": cartQuantity,
        "id_customization": idCustomization,
        "name": name,
        "image": image,
        "product_url": productUrl,
        "on_sale": onSale,
        "original_price": originalPrice,
        "price": price,
        "quantity": quantity,
        "id_address_delivery": idAddressDelivery,
        "reduction": reduction,
        "total": total,
        "in_stock": inStock,
        "attributes": attributes,
        "attributes_small": attributesSmall,
        "delivery_message": deliveryMessage,
        "is_wishlist": isWishlist,
        "has_discount": hasDiscount,
      };
}
