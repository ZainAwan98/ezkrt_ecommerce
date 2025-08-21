import 'dart:convert';

class UpdateCartModel {
    final String? message;
    final int? status;
    final Data? data;
    final bool? error;

    UpdateCartModel({
        this.message,
        this.status,
        this.data,
        this.error,
    });

    factory UpdateCartModel.fromRawJson(String str) => UpdateCartModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory UpdateCartModel.fromJson(Map<String, dynamic> json) => UpdateCartModel(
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
    final CartDetails? cartDetails;

    Data({
        this.cartDetails,
    });

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        cartDetails: json["cart_details"] == null ? null : CartDetails.fromJson(json["cart_details"]),
    );

    Map<String, dynamic> toJson() => {
        "cart_details": cartDetails?.toJson(),
    };
}

class CartDetails {
    final int? idCart;
    final int? idShopGroup;
    final int? idShop;
    final int? idAddressDelivery;
    final int? idAddressInvoice;
    final int? idCurrency;
    final int? idCustomer;
    final int? idLang;
    final String? gift;
    final String? giftMessage;
    final int? idCarrier;
    final String? subTotal;
    final String? discountAmount;
    final String? shippingPrice;
    final String? totalPrice;
    final List<dynamic>? cartRule;
    final List<Product>? products;
    final List<dynamic>? highlightedDiscounts;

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

    factory CartDetails.fromRawJson(String str) => CartDetails.fromJson(json.decode(str));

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
        cartRule: json["cart_rule"] == null ? [] : List<dynamic>.from(json["cart_rule"]!.map((x) => x)),
        products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
        highlightedDiscounts: json["highlighted_discounts"] == null ? [] : List<dynamic>.from(json["highlighted_discounts"]!.map((x) => x)),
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
        "cart_rule": cartRule == null ? [] : List<dynamic>.from(cartRule!.map((x) => x)),
        "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
        "highlighted_discounts": highlightedDiscounts == null ? [] : List<dynamic>.from(highlightedDiscounts!.map((x) => x)),
    };
}

class Product {
    final int? idProductAttribute;
    final int? idProduct;
    final int? cartQuantity;
    final int? idCustomization;
    final String? name;
    final String? image;
    final String? productUrl;
    final int? onSale;
    final String? originalPrice;
    final String? price;
    final int? quantity;
    final bool? inStock;
    final int? idAddressDelivery;
    final String? reduction;
    final String? total;
    final String? attributes;
    final String? attributesSmall;
    final String? deliveryMessage;
    final bool? isWishlist;
    final bool? hasDiscount;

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
        this.inStock,
        this.idAddressDelivery,
        this.reduction,
        this.total,
        this.attributes,
        this.attributesSmall,
        this.deliveryMessage,
        this.isWishlist,
        this.hasDiscount,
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
        productUrl: json["product_url"],
        onSale: json["on_sale"],
        originalPrice: json["original_price"],
        price: json["price"],
        quantity: json["quantity"],
        inStock: json["in_stock"],
        idAddressDelivery: json["id_address_delivery"],
        reduction: json["reduction"],
        total: json["total"],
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
        "in_stock": inStock,
        "id_address_delivery": idAddressDelivery,
        "reduction": reduction,
        "total": total,
        "attributes": attributes,
        "attributes_small": attributesSmall,
        "delivery_message": deliveryMessage,
        "is_wishlist": isWishlist,
        "has_discount": hasDiscount,
    };
}
