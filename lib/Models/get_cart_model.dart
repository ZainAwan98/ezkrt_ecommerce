import 'dart:convert';

class GetCartModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  GetCartModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  GetCartModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      GetCartModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory GetCartModel.fromRawJson(String str) =>
      GetCartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GetCartModel.fromJson(Map<String, dynamic> json) => GetCartModel(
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
  String? gift;
  String? giftMessage;
  int? idCarrier;
  String? subTotal;
  String? discountAmount;
  String? shippingPrice;
  String? totalPrice;
  List<CartRule>? cartRule;
  List<Product>? products;
  List<dynamic>? highlightedDiscounts;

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
    String? gift,
    String? giftMessage,
    int? idCarrier,
    String? subTotal,
    String? discountAmount,
    String? shippingPrice,
    String? totalPrice,
    List<CartRule>? cartRule,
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
            : List<CartRule>.from(
                json["cart_rule"]!.map((x) => CartRule.fromJson(x))),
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
        "cart_rule": cartRule == null
            ? []
            : List<dynamic>.from(cartRule!.map((x) => x.toJson())),
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "highlighted_discounts": highlightedDiscounts == null
            ? []
            : List<dynamic>.from(highlightedDiscounts!.map((x) => x.toJson())),
      };
}

class CartRule {
  int? idCartRule;
  String? name;
  String? code;
  String? reductionPercent;
  dynamic reductionCurrency;
  dynamic freeShipping;
  dynamic reductionAmount;
  dynamic reductionFormatted;

  CartRule({
    this.idCartRule,
    this.name,
    this.code,
    this.reductionPercent,
    this.reductionCurrency,
    this.freeShipping,
    this.reductionAmount,
    this.reductionFormatted,
  });

  CartRule copyWith({
    int? idCartRule,
    String? name,
    String? code,
    String? reductionPercent,
    String? reductionCurrency,
    String? freeShipping,
    String? reductionAmount,
    String? reductionFormatted,
  }) =>
      CartRule(
        idCartRule: idCartRule ?? this.idCartRule,
        name: name ?? this.name,
        code: code ?? this.code,
        reductionPercent: reductionPercent ?? this.reductionPercent,
        reductionCurrency: reductionCurrency ?? this.reductionCurrency,
        freeShipping: freeShipping ?? this.freeShipping,
        reductionAmount: reductionAmount ?? this.reductionAmount,
        reductionFormatted: reductionFormatted ?? this.reductionFormatted,
      );

  factory CartRule.fromRawJson(String str) =>
      CartRule.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartRule.fromJson(Map<String, dynamic> json) => CartRule(
        idCartRule: json["id_cart_rule"],
        name: json["name"],
        code: json["code"],
        reductionPercent: json["reduction_percent"],
        reductionCurrency: json["reduction_currency"],
        freeShipping: json["free_shipping"],
        reductionAmount: json["reduction_amount"],
        reductionFormatted: json["reduction_formatted"],
      );

  Map<String, dynamic> toJson() => {
        "id_cart_rule": idCartRule,
        "name": name,
        "code": code,
        "reduction_percent": reductionPercent,
        "reduction_currency": reductionCurrency,
        "free_shipping": freeShipping,
        "reduction_amount": reductionAmount,
        "reduction_formatted": reductionFormatted,
      };
}

class HighlightedDiscount {
  int? idCartRule;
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
    int? idCartRule,
    String? code,
    String? name,
    DateTime? dateFrom,
    DateTime? dateTo,
    String? reductionAmount,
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
  dynamic idCustomization;
  String? name;
  String? image;
  int? availableNow;
  int? onSale;
  String? ecotax;
  String? additionalShippingCost;
  String? availableForOrder;
  dynamic price;
  int? active;
  int? quantityAvailable;
  int? quantity;
  String? linkRewrite;
  String? deliveryMessage;
  int? idAddressDelivery;
  dynamic reduction;
  dynamic reductionWithoutTax;
  dynamic priceWithoutReduction;
  dynamic priceWithoutReductionWithoutTax;
  dynamic priceWithReduction;
  dynamic priceWithReductionWithoutTax;

  dynamic originalPrice;
  bool? hasDiscount;
  dynamic total;
  bool qtycollapse;
  String? attributes;
  bool? inStock;
  String? attributesSmall;

  Product({
    this.idProductAttribute,
    this.idProduct,
    this.cartQuantity,
    this.idCustomization,
    this.name,
    this.image,
    this.availableNow,
    this.hasDiscount,
    this.onSale,
    this.ecotax,
    this.deliveryMessage,
    this.additionalShippingCost,
    this.availableForOrder,
    this.price,
    this.active,
    this.quantityAvailable,
    this.quantity,
    this.linkRewrite,
    this.originalPrice,
    this.idAddressDelivery,
    this.reduction,
    this.reductionWithoutTax,
    this.priceWithoutReduction,
    this.priceWithoutReductionWithoutTax,
    this.priceWithReduction,
    this.priceWithReductionWithoutTax,
    this.total,
    this.attributes,
    this.inStock,
    this.attributesSmall,
    this.qtycollapse = false,
  });

  Product copyWith({
    int? idProductAttribute,
    int? idProduct,
    int? cartQuantity,
    String? idCustomization,
    String? name,
    String? image,
    int? availableNow,
    int? onSale,
    String? ecotax,
    String? additionalShippingCost,
    String? availableForOrder,
    int? price,
    int? active,
    int? quantityAvailable,
    int? quantity,
    dynamic originalPrice,
    String? linkRewrite,
    int? idAddressDelivery,
    bool? inStock,
    int? reduction,
    dynamic reductionWithoutTax,
    dynamic priceWithoutReduction,
    dynamic priceWithoutReductionWithoutTax,
    dynamic priceWithReduction,
    dynamic priceWithReductionWithoutTax,
    dynamic total,
    String? attributes,
    String? attributesSmall,
  }) =>
      Product(
        idProductAttribute: idProductAttribute ?? this.idProductAttribute,
        idProduct: idProduct ?? this.idProduct,
        cartQuantity: cartQuantity ?? this.cartQuantity,
        idCustomization: idCustomization ?? this.idCustomization,
        name: name ?? this.name,
        image: image ?? this.image,
        availableNow: availableNow ?? this.availableNow,
        onSale: onSale ?? this.onSale,
        ecotax: ecotax ?? this.ecotax,
        additionalShippingCost:
            additionalShippingCost ?? this.additionalShippingCost,
        availableForOrder: availableForOrder ?? this.availableForOrder,
        price: price ?? this.price,
        active: active ?? this.active,
        quantityAvailable: quantityAvailable ?? this.quantityAvailable,
        quantity: quantity ?? this.quantity,
        linkRewrite: linkRewrite ?? this.linkRewrite,
        idAddressDelivery: idAddressDelivery ?? this.idAddressDelivery,
        reduction: reduction ?? this.reduction,
        reductionWithoutTax: reductionWithoutTax ?? this.reductionWithoutTax,
        priceWithoutReduction:
            priceWithoutReduction ?? this.priceWithoutReduction,
        priceWithoutReductionWithoutTax: priceWithoutReductionWithoutTax ??
            this.priceWithoutReductionWithoutTax,
        priceWithReduction: priceWithReduction ?? this.priceWithReduction,
        priceWithReductionWithoutTax:
            priceWithReductionWithoutTax ?? this.priceWithReductionWithoutTax,
        total: total ?? this.total,
        inStock: inStock ?? this.inStock,
        attributes: attributes ?? this.attributes,
        attributesSmall: attributesSmall ?? this.attributesSmall,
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
        availableNow: json["available_now"],
        onSale: json["on_sale"],
        originalPrice: json["original_price"],
        hasDiscount: json["has_discount"],
        deliveryMessage: json["delivery_message"],
        ecotax: json["ecotax"],
        additionalShippingCost: json["additional_shipping_cost"],
        availableForOrder: json["available_for_order"],
        price: json["price"],
        active: json["active"],
        quantityAvailable: json["quantity_available"],
        quantity: json["quantity"],
        linkRewrite: json["link_rewrite"],
        idAddressDelivery: json["id_address_delivery"],
        reduction: json["reduction"],
        inStock: json["in_stock"],
        reductionWithoutTax: json["reduction_without_tax"],
        priceWithoutReduction: json["price_without_reduction"],
        priceWithoutReductionWithoutTax:
            json["price_without_reduction_without_tax"],
        priceWithReduction: json["price_with_reduction"],
        priceWithReductionWithoutTax: json["price_with_reduction_without_tax"],
        total: json["total"],
        attributes: json["attributes"],
        attributesSmall: json["attributes_small"],
      );

  Map<String, dynamic> toJson() => {
        "id_product_attribute": idProductAttribute,
        "id_product": idProduct,
        "cart_quantity": cartQuantity,
        "id_customization": idCustomization,
        "name": name,
        "image": image,
        "available_now": availableNow,
        "on_sale": onSale,
        "ecotax": ecotax,
        "additional_shipping_cost": additionalShippingCost,
        "available_for_order": availableForOrder,
        "price": price,
        "active": active,
        "quantity_available": quantityAvailable,
        "quantity": quantity,
        "link_rewrite": linkRewrite,
        "id_address_delivery": idAddressDelivery,
        "reduction": reduction,
        "reduction_without_tax": reductionWithoutTax,
        "price_without_reduction": priceWithoutReduction,
        "price_without_reduction_without_tax": priceWithoutReductionWithoutTax,
        "price_with_reduction": priceWithReduction,
        "price_with_reduction_without_tax": priceWithReductionWithoutTax,
        "in_stock": inStock,
        "total": total,
        "attributes": attributes,
        "attributes_small": attributesSmall,
      };
}
