import 'dart:convert';

class SavedCartDetailModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  SavedCartDetailModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  SavedCartDetailModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      SavedCartDetailModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory SavedCartDetailModel.fromRawJson(String str) =>
      SavedCartDetailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCartDetailModel.fromJson(Map<String, dynamic> json) =>
      SavedCartDetailModel(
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
  String? savedCartName;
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
  List<dynamic>? cartRule;
  List<Product>? products;
  List<dynamic>? highlightedDiscounts;

  CartDetails({
    this.idCart,
    this.savedCartName,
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
    String? savedCartName,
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
    List<dynamic>? cartRule,
    List<Product>? products,
    List<dynamic>? highlightedDiscounts,
  }) =>
      CartDetails(
        idCart: idCart ?? this.idCart,
        savedCartName: savedCartName ?? this.savedCartName,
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
        savedCartName: json["saved_cart_name"],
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
            : List<dynamic>.from(json["highlighted_discounts"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id_cart": idCart,
        "saved_cart_name": savedCartName,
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
            : List<dynamic>.from(highlightedDiscounts!.map((x) => x)),
      };
}

class Product {
  int? idProductAttribute;
  int? idProduct;
  int? cartQuantity;
  int? idCustomization;
  String? name;
  String? image;
  String? productUrl;
  int? availableNow;
  int? onSale;
  String? additionalShippingCost;
  String? availableForOrder;
  String? price;
  String? originalPrice;
  bool? hasDiscount;
  bool isWishlist;
  int? active;
  int? quantityAvailable;
  int? quantity;
  String? linkRewrite;
  int? idAddressDelivery;
  String? reduction;
  String? total;
  String? attributes;
  String? attributesSmall;

  Product(
      {this.idProductAttribute,
      this.idProduct,
      this.cartQuantity,
      this.idCustomization,
      this.name,
      this.image,
      this.productUrl,
      this.availableNow,
      this.onSale,
      this.additionalShippingCost,
      this.availableForOrder,
      this.price,
      this.active,
      this.quantityAvailable,
      this.quantity,
      this.linkRewrite,
      this.idAddressDelivery,
      this.reduction,
      this.total,
      this.attributes,
      this.attributesSmall,
      this.hasDiscount,
      this.isWishlist = false,
      this.originalPrice});

  Product copyWith({
    int? idProductAttribute,
    int? idProduct,
    int? cartQuantity,
    int? idCustomization,
    String? name,
    String? image,
    String? productUrl,
    int? availableNow,
    int? onSale,
    String? additionalShippingCost,
    String? availableForOrder,
    String? price,
    String? originalPrice,
    bool? hasDiscount,
    bool? isWishlist,
    int? active,
    int? quantityAvailable,
    int? quantity,
    String? linkRewrite,
    int? idAddressDelivery,
    String? reduction,
    String? reductionWithoutTax,
    String? priceWithoutReduction,
    String? priceWithoutReductionWithoutTax,
    String? priceWithReduction,
    String? priceWithReductionWithoutTax,
    String? total,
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
        productUrl: productUrl ?? this.productUrl,
        availableNow: availableNow ?? this.availableNow,
        onSale: onSale ?? this.onSale,
        additionalShippingCost:
            additionalShippingCost ?? this.additionalShippingCost,
        hasDiscount: hasDiscount ?? this.hasDiscount,
        originalPrice: originalPrice ?? originalPrice,
        isWishlist: isWishlist ?? this.isWishlist,
        availableForOrder: availableForOrder ?? this.availableForOrder,
        price: price ?? this.price,
        active: active ?? this.active,
        quantityAvailable: quantityAvailable ?? this.quantityAvailable,
        quantity: quantity ?? this.quantity,
        linkRewrite: linkRewrite ?? this.linkRewrite,
        idAddressDelivery: idAddressDelivery ?? this.idAddressDelivery,
        reduction: reduction ?? this.reduction,
        total: total ?? this.total,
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
        productUrl: json["product_url"],
        availableNow: json["available_now"],
        onSale: json["on_sale"],
        additionalShippingCost: json["additional_shipping_cost"],
        availableForOrder: json["available_for_order"],
        price: json["price"],
        originalPrice: json["original_price"],
        hasDiscount: json["has_discount"],
        isWishlist: json["is_wishlist"],
        active: json["active"],
        quantityAvailable: json["quantity_available"],
        quantity: json["quantity"],
        linkRewrite: json["link_rewrite"],
        idAddressDelivery: json["id_address_delivery"],
        reduction: json["reduction"],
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
        "product_url": productUrl,
        "available_now": availableNow,
        "on_sale": onSale,
        "additional_shipping_cost": additionalShippingCost,
        "available_for_order": availableForOrder,
        "price": price,
        "original_price": originalPrice,
        "has_discount": hasDiscount,
        "is_wishlist": isWishlist,
        "active": active,
        "quantity_available": quantityAvailable,
        "quantity": quantity,
        "link_rewrite": linkRewrite,
        "id_address_delivery": idAddressDelivery,
        "reduction": reduction,
        "total": total,
        "attributes": attributes,
        "attributes_small": attributesSmall,
      };
}
