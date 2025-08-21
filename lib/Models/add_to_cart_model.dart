import 'dart:convert';

class AddToCartModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  AddToCartModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory AddToCartModel.fromRawJson(String str) =>
      AddToCartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddToCartModel.fromJson(Map<String, dynamic> json) => AddToCartModel(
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
            : List<dynamic>.from(json["highlighted_discounts"]!.map((x) => x)),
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
            : List<dynamic>.from(highlightedDiscounts!.map((x) => x)),
      };
}

class Product {
  int? idProductAttribute;
  int? idProduct;
  int? cartQuantity;
  dynamic idCustomization;
  String? name;
  String? image;
  dynamic availableNow;
  dynamic onSale;
  dynamic ecotax;
  dynamic additionalShippingCost;
  dynamic availableForOrder;
  dynamic price;
  dynamic active;
  dynamic quantityAvailable;
  dynamic quantity;
  String? linkRewrite;
  dynamic idAddressDelivery;
  dynamic reduction;
  dynamic reductionWithoutTax;
  dynamic priceWithoutReduction;
  dynamic priceWithoutReductionWithoutTax;
  dynamic priceWithReduction;
  dynamic priceWithReductionWithoutTax;
  dynamic total;
  dynamic attributes;
  dynamic attributesSmall;

  Product({
    this.idProductAttribute,
    this.idProduct,
    this.cartQuantity,
    this.idCustomization,
    this.name,
    this.image,
    this.availableNow,
    this.onSale,
    this.ecotax,
    this.additionalShippingCost,
    this.availableForOrder,
    this.price,
    this.active,
    this.quantityAvailable,
    this.quantity,
    this.linkRewrite,
    this.idAddressDelivery,
    this.reduction,
    this.reductionWithoutTax,
    this.priceWithoutReduction,
    this.priceWithoutReductionWithoutTax,
    this.priceWithReduction,
    this.priceWithReductionWithoutTax,
    this.total,
    this.attributes,
    this.attributesSmall,
  });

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
        "total": total,
        "attributes": attributes,
        "attributes_small": attributesSmall,
      };
}
