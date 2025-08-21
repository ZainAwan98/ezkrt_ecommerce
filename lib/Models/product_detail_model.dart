/*
 * File: product_detail_model.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:convert';

import 'product_listing_model.dart';

class ProductDetailModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  ProductDetailModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  ProductDetailModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      ProductDetailModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory ProductDetailModel.fromRawJson(String str) =>
      ProductDetailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) =>
      ProductDetailModel(
        message: json["message"],
        data: json["data"] == null ||
                (json["data"] is Map && json["data"].isEmpty)
            ? null
            : Data.fromJson(json["data"]),
        status: json["status"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "data": data?.toJson(),
        "status": status,
        "error": error,
      };
}

class Data {
  Product? product;

  List<RelatedProduct>? relatedProducts;
  String? reassuranceBlock;

  Data({
    this.product,
    this.relatedProducts,
    this.reassuranceBlock,
  });

  Data copyWith({
    Product? product,
    List<RelatedProduct>? relatedProducts,
    String? reassuranceBlock,
  }) =>
      Data(
        product: product ?? this.product,
        // reviews: reviews ?? this.reviews,
        relatedProducts: relatedProducts ?? this.relatedProducts,
        reassuranceBlock: reassuranceBlock ?? this.reassuranceBlock,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        relatedProducts: json["related_products"] == null
            ? []
            : List<RelatedProduct>.from(json["related_products"]!
                .map((x) => RelatedProduct.fromJson(x))),
        reassuranceBlock: json["reassurance_block"],
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "related_products": relatedProducts == null
            ? []
            : List<dynamic>.from(relatedProducts!.map((x) => x.toJson())),
        "reassurance_block": reassuranceBlock,
      };
}

class Product {
  int? id;
  String? name;
  String? descriptionShort;
  String? description;
  int? idProductAttribute;
  // Attributes? attributes;
  Map<String, dynamic>? attributes;
  AttributeKeys? attributeKeys;
  dynamic showPrice;
  String? weightUnit;
  String? deliveryInformation;
  String? price;
  int? customizationRequired;
  String? textFields;
  String? uploadableFiles;
  List<dynamic>? condition;
  dynamic priceTaxExc;
  dynamic priceWithoutReduction;
  String? reduction;
  dynamic quantity;
  bool? onSale;
  SpecificPrices? specificPrices;
  List<dynamic>? customizations;
  String? idCustomization;
  bool? isCustomizable;
  bool? showQuantities;
  List<dynamic>? quantityDiscounts;
  List<String>? images;
  bool? hasDiscount;
  String? discountType;
  String? discountPercentage;
  String? discountPercentageAbsolute;
  String? discountAmount;
  String? discountAmountToDisplay;
  bool? showAvailability;
  String? availabilityMessage;
  String? productType;
  List<Feature>? features;
  int? pack;
  List<dynamic>? packItems;
  ReturnPolicy? returnPolicy;
  bool? isWishlist;
  SellerInfo? sellerInfo;
  String? productUrl;
  BrandInfo? brandInfo;
  OmaDiscount omaDiscount;

  Product({
    this.id,
    this.name,
    this.descriptionShort,
    this.description,
    this.idProductAttribute,
    // this.attributes,
    this.attributes,
    this.attributeKeys,
    this.showPrice,
    this.weightUnit,
    this.deliveryInformation,
    this.price,
    this.customizationRequired,
    this.textFields,
    this.uploadableFiles,
    this.condition,
    this.priceTaxExc,
    this.priceWithoutReduction,
    this.reduction,
    this.quantity,
    this.onSale,
    this.specificPrices,
    this.customizations,
    this.idCustomization,
    this.isCustomizable,
    this.showQuantities,
    this.quantityDiscounts,
    this.images,
    this.hasDiscount,
    this.discountType,
    this.discountPercentage,
    this.discountPercentageAbsolute,
    this.discountAmount,
    this.discountAmountToDisplay,
    this.showAvailability,
    this.availabilityMessage,
    this.productType,
    this.features,
    this.pack,
    this.packItems,
    this.returnPolicy,
    this.isWishlist,
    this.sellerInfo,
    this.brandInfo,
    this.productUrl,
    required this.omaDiscount,
  });

  Product copyWith({
    int? id,
    String? name,
    String? descriptionShort,
    String? description,
    int? idProductAttribute,
    // Attributes? attributes,
    AttributeKeys? attributeKeys,
    bool? showPrice,
    String? weightUnit,
    String? deliveryInformation,
    dynamic price,
    bool? customizationRequired,
    String? textFields,
    String? uploadableFiles,
    List<dynamic>? condition,
    String? priceTaxExc,
    String? priceWithoutReduction,
    String? reduction,
    bool? onSale,
    int? quantity,
    SpecificPrices? specificPrices,
    List<dynamic>? customizations,
    String? idCustomization,
    bool? isCustomizable,
    bool? showQuantities,
    List<dynamic>? quantityDiscounts,
    List<String>? images,
    bool? hasDiscount,
    String? discountType,
    String? discountPercentage,
    String? discountPercentageAbsolute,
    String? discountAmount,
    String? discountAmountToDisplay,
    bool? showAvailability,
    String? availabilityMessage,
    String? productType,
    List<Feature>? features,
    int? pack,
    List<dynamic>? packItems,
    ReturnPolicy? returnPolicy,
    bool? isWishlist,
    SellerInfo? sellerInfo,
    String? productUrl,
    BrandInfo? brandInfo,
    OmaDiscount? omaDiscount,
  }) =>
      Product(
          id: id ?? this.id,
          name: name ?? this.name,
          descriptionShort: descriptionShort ?? this.descriptionShort,
          description: description ?? this.description,
          idProductAttribute: idProductAttribute ?? this.idProductAttribute,
          // attributes: attributes ?? this.attributes,
          attributeKeys: attributeKeys ?? this.attributeKeys,
          showPrice: showPrice ?? this.showPrice,
          weightUnit: weightUnit ?? this.weightUnit,
          deliveryInformation: deliveryInformation ?? this.deliveryInformation,
          price: price ?? this.price,
          // customizationRequired:
          //     customizationRequired ?? this.customizationRequired,
          textFields: textFields ?? this.textFields,
          uploadableFiles: uploadableFiles ?? this.uploadableFiles,
          condition: condition ?? this.condition,
          priceTaxExc: priceTaxExc ?? this.priceTaxExc,
          priceWithoutReduction:
              priceWithoutReduction ?? this.priceWithoutReduction,
          reduction: reduction ?? this.reduction!,
          quantity: quantity ?? this.quantity,
          onSale: onSale ?? this.onSale,
          specificPrices: specificPrices ?? this.specificPrices,
          customizations: customizations ?? this.customizations,
          idCustomization: idCustomization ?? this.idCustomization,
          isCustomizable: isCustomizable ?? this.isCustomizable,
          showQuantities: showQuantities ?? this.showQuantities,
          quantityDiscounts: quantityDiscounts ?? this.quantityDiscounts,
          images: images ?? this.images,
          hasDiscount: hasDiscount ?? this.hasDiscount,
          brandInfo: brandInfo ?? this.brandInfo,
          discountType: discountType ?? this.discountType,
          discountPercentage: discountPercentage ?? this.discountPercentage,
          discountPercentageAbsolute:
              discountPercentageAbsolute ?? this.discountPercentageAbsolute,
          discountAmount: discountAmount ?? this.discountAmount,
          discountAmountToDisplay:
              discountAmountToDisplay ?? this.discountAmountToDisplay,
          showAvailability: showAvailability ?? this.showAvailability,
          availabilityMessage: availabilityMessage ?? this.availabilityMessage,
          productType: productType ?? this.productType,
          features: features ?? this.features,
          pack: pack ?? this.pack,
          packItems: packItems ?? this.packItems,
          returnPolicy: returnPolicy ?? this.returnPolicy,
          isWishlist: isWishlist ?? this.isWishlist,
          sellerInfo: sellerInfo ?? this.sellerInfo,
          productUrl: productUrl ?? this.productUrl,
          omaDiscount: omaDiscount ?? this.omaDiscount);

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        descriptionShort: json["description_short"],
        description: json["description"],
        idProductAttribute: json["id_product_attribute"],
        attributes: Map<String, dynamic>.from(json['attributes']),
        attributeKeys: json["attribute_keys"] == null
            ? null
            : AttributeKeys.fromJson(json["attribute_keys"]),
        showPrice: json["show_price"],
        weightUnit: json["weight_unit"],
        deliveryInformation: json["delivery_information"],
        price: json["price"],
        customizationRequired: json["customization_required"],
        textFields: json["text_fields"],
        uploadableFiles: json["uploadable_files"],
        priceTaxExc: json["price_tax_exc"],
        priceWithoutReduction: json["price_without_reduction"],
        reduction: json["reduction"],
        quantity: json["quantity"],
        brandInfo: json["brand_info"] == null
            ? BrandInfo()
            : BrandInfo.fromJson(json["brand_info"]),
        specificPrices: json["specific_prices"] == null
            ? null
            : SpecificPrices.fromJson(json["specific_prices"]),
        customizations: json["customizations"] == null
            ? []
            : List<dynamic>.from(json["customizations"]!.map((x) => x)),
        idCustomization: json["id_customization"],
        isCustomizable: json["is_customizable"],
        showQuantities: json["show_quantities"],
        onSale: json['on_sale'],
        quantityDiscounts: json["quantity_discounts"] == null
            ? []
            : List<dynamic>.from(json["quantity_discounts"]!.map((x) => x)),
        images: json["images"] == null
            ? []
            : List<String>.from(json["images"]!.map((x) => x)),
        hasDiscount: json["has_discount"],
        discountType: json["discount_type"],
        discountPercentage: json["discount_percentage"],
        discountPercentageAbsolute: json["discount_percentage_absolute"],
        discountAmount: json["discount_amount"],
        discountAmountToDisplay: json["discount_amount_to_display"],
        showAvailability: json["show_availability"],
        availabilityMessage: json["availability_message"],
        productType: json["product_type"],
        features: json["features"] == null
            ? []
            : List<Feature>.from(
                json["features"]!.map((x) => Feature.fromJson(x))),
        pack: json["pack"],
        packItems: json["pack_items"] == null
            ? []
            : List<dynamic>.from(json["pack_items"]!.map((x) => x)),
        returnPolicy: json["return_policy"] == null
            ? null
            : ReturnPolicy.fromJson(json["return_policy"]),
        isWishlist: json["is_wishlist"],
        sellerInfo: json["seller_info"] == null
            ? null
            : SellerInfo.fromJson(json["seller_info"]),
        productUrl: json["product_url"],
        omaDiscount: OmaDiscount.fromMap(json["oma_discount"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description_short": descriptionShort,
        "description": description,
        "id_product_attribute": idProductAttribute,
        // "attributes": attributes?.toJson(),
        "attribute_keys": attributeKeys?.toJson(),
        "show_price": showPrice,
        "weight_unit": weightUnit,
        "delivery_information": deliveryInformation,
        "price": price,
        'on_sale': onSale,
        "customization_required": customizationRequired,
        "text_fields": textFields,
        "uploadable_files": uploadableFiles,
        "condition": condition == null
            ? []
            : List<dynamic>.from(condition!.map((x) => x)),
        "price_tax_exc": priceTaxExc,
        "price_without_reduction": priceWithoutReduction,
        "reduction": reduction,
        "quantity": quantity,
        "specific_prices": specificPrices?.toJson(),
        "customizations": customizations == null
            ? []
            : List<dynamic>.from(customizations!.map((x) => x)),
        "id_customization": idCustomization,
        "is_customizable": isCustomizable,
        "show_quantities": showQuantities,
        "quantity_discounts": quantityDiscounts == null
            ? []
            : List<dynamic>.from(quantityDiscounts!.map((x) => x)),
        "images":
            images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
        "has_discount": hasDiscount,
        "discount_type": discountType,
        "discount_percentage": discountPercentage,
        "discount_percentage_absolute": discountPercentageAbsolute,
        "discount_amount": discountAmount,
        "discount_amount_to_display": discountAmountToDisplay,
        "show_availability": showAvailability,
        "availability_message": availabilityMessage,
        "product_type": productType,
        "features": features == null
            ? []
            : List<dynamic>.from(features!.map((x) => x.toJson())),
        "pack": pack,
        "pack_items": packItems == null
            ? []
            : List<dynamic>.from(packItems!.map((x) => x)),
        "return_policy": returnPolicy?.toJson(),
        "is_wishlist": isWishlist,
        "seller_info": sellerInfo?.toJson(),
        "product_url": productUrl,
        "oma_discount": omaDiscount.toMap(),
      };
}

class SellerInfo {
  String? idSeller;
  String? shopName;
  String? shopImage;

  SellerInfo({
    this.idSeller,
    this.shopName,
    this.shopImage,
  });

  SellerInfo copyWith({
    String? idSeller,
    String? shopName,
    String? shopImage,
  }) =>
      SellerInfo(
        idSeller: idSeller ?? this.idSeller,
        shopName: shopName ?? this.shopName,
        shopImage: shopImage ?? this.shopImage,
      );

  factory SellerInfo.fromRawJson(String str) =>
      SellerInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SellerInfo.fromJson(Map<String, dynamic> json) => SellerInfo(
        idSeller: json["id_seller"],
        shopName: json["shop_name"],
        shopImage: json["shop_image"],
      );

  Map<String, dynamic> toJson() => {
        "id_seller": idSeller,
        "shop_name": shopName,
        "shop_image": shopImage,
      };
}

class AttributeKeys {
  Map<String, int>? group;

  AttributeKeys({
    this.group,
  });

  AttributeKeys copyWith({
    Map<String, int>? group,
  }) =>
      AttributeKeys(
        group: group ?? this.group,
      );

  factory AttributeKeys.fromRawJson(String str) =>
      AttributeKeys.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AttributeKeys.fromJson(Map<String, dynamic> json) => AttributeKeys(
        group: Map.from(json["group"] ?? {})
            .map((k, v) => MapEntry<String, int>(k, v)),
      );

  Map<String, dynamic> toJson() => {
        "group":
            Map.from(group!).map((k, v) => MapEntry<String, dynamic>(k, v)),
      };
}

class BrandInfo {
  int? id;
  String? name;
  String? apiUrl;

  BrandInfo({
    this.id,
    this.name,
    this.apiUrl,
  });

  BrandInfo copyWith({
    int? id,
    String? name,
    String? apiUrl,
  }) =>
      BrandInfo(
        id: id ?? this.id,
        name: name ?? this.name,
        apiUrl: apiUrl ?? this.apiUrl,
      );

  factory BrandInfo.fromRawJson(String str) =>
      BrandInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BrandInfo.fromJson(Map<String, dynamic> json) => BrandInfo(
        id: json["id"],
        name: json["name"],
        apiUrl: json["api_url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "api_url": apiUrl,
      };
}

class Category {
  int? idAttribute;
  int? idAttributeGroup;
  String? name;
  String? group;
  bool? isDefault;

  Category({
    this.idAttribute,
    this.idAttributeGroup,
    this.name,
    this.group,
    this.isDefault,
  });

  Category copyWith({
    int? idAttribute,
    int? idAttributeGroup,
    String? name,
    String? group,
    bool? isDefault,
  }) =>
      Category(
        idAttribute: idAttribute ?? this.idAttribute,
        idAttributeGroup: idAttributeGroup ?? this.idAttributeGroup,
        name: name ?? this.name,
        group: group ?? this.group,
        isDefault: isDefault ?? this.isDefault,
      );

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        idAttribute: json["id_attribute"],
        idAttributeGroup: json["id_attribute_group"],
        name: json["name"],
        group: json["group"],
        isDefault: json["is_default"],
      );

  Map<String, dynamic> toJson() => {
        "id_attribute": idAttribute,
        "id_attribute_group": idAttributeGroup,
        "name": name,
        "group": group,
        "is_default": isDefault,
      };
}

class ReturnPolicy {
  int? id;
  String? idRmaPolicy;
  String? name;
  String? description;
  String? active;

  ReturnPolicy({
    this.id,
    this.idRmaPolicy,
    this.name,
    this.description,
    this.active,
  });

  ReturnPolicy copyWith({
    int? id,
    String? idRmaPolicy,
    String? name,
    String? description,
    String? active,
  }) =>
      ReturnPolicy(
        id: id ?? this.id,
        idRmaPolicy: idRmaPolicy ?? this.idRmaPolicy,
        name: name ?? this.name,
        description: description ?? this.description,
        active: active ?? this.active,
      );

  factory ReturnPolicy.fromRawJson(String str) =>
      ReturnPolicy.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReturnPolicy.fromJson(Map<String, dynamic> json) => ReturnPolicy(
        id: json["id"],
        idRmaPolicy: json["id_rma_policy"],
        name: json["name"],
        description: json["description"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_rma_policy": idRmaPolicy,
        "name": name,
        "description": description,
        "active": active,
      };
}

class Feature {
  String? name;
  String? value;
  String? idFeature;
  String? position;

  Feature({
    this.name,
    this.value,
    this.idFeature,
    this.position,
  });

  Feature copyWith({
    String? name,
    String? value,
    String? idFeature,
    String? position,
  }) =>
      Feature(
        name: name ?? this.name,
        value: value ?? this.value,
        idFeature: idFeature ?? this.idFeature,
        position: position ?? this.position,
      );

  factory Feature.fromRawJson(String str) => Feature.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Feature.fromJson(Map<String, dynamic> json) => Feature(
        name: json["name"],
        value: json["value"],
        idFeature: json["id_feature"],
        position: json["position"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "value": value,
        "id_feature": idFeature,
        "position": position,
      };
}

class RelatedProduct {
  int? idProduct;
  String? price;
  String? name;
  List<String>? images;
  String? deliveryMessage;
  Review? review;
  int imageIndex = 0;
  OmaDiscount? omaDiscount;

  RelatedProduct(
      {this.idProduct,
      this.price,
      this.name,
      this.images,
      this.imageIndex = 0,
      this.deliveryMessage,
      this.review,
      this.omaDiscount});

  RelatedProduct copyWith({
    int? idProduct,
    String? price,
    String? name,
    List<String>? images,
    String? deliveryMessage,
    Review? review,
    OmaDiscount? omaDiscount,
  }) =>
      RelatedProduct(
        idProduct: idProduct ?? this.idProduct,
        price: price ?? this.price,
        name: name ?? this.name,
        images: images ?? this.images,
        deliveryMessage: deliveryMessage ?? this.deliveryMessage,
        review: review ?? this.review,
        omaDiscount: omaDiscount ?? this.omaDiscount,
      );

  factory RelatedProduct.fromRawJson(String str) =>
      RelatedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RelatedProduct.fromJson(Map<String, dynamic> json) => RelatedProduct(
        idProduct: json["id_product"],
        price: json["price"],
        name: json["name"],
        images: json["images"] == null
            ? []
            : List<String>.from(json["images"]!.map((x) => x)),
        deliveryMessage: json["delivery_message"],
        review: json["review"] == null ? null : Review.fromJson(json["review"]),
        omaDiscount: OmaDiscount.fromMap(json["oma_discount"]),
      );

  Map<String, dynamic> toJson() => {
        "id_product": idProduct,
        "price": price,
        "name": name,
        "images":
            images == null ? [] : List<dynamic>.from(images!.map((x) => x)),
        "delivery_message": deliveryMessage,
        "review": review?.toJson(),
        "oma_discount": omaDiscount!.toMap(),
      };
}

class Review {
  int? ratings;
  int? count;

  Review({
    this.ratings,
    this.count,
  });

  Review copyWith({
    int? ratings,
    int? count,
  }) =>
      Review(
        ratings: ratings ?? this.ratings,
        count: count ?? this.count,
      );

  factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        ratings: json["ratings"],
        count: json["count"],
      );

  Map<String, dynamic> toJson() => {
        "ratings": ratings,
        "count": count,
      };
}

class SpecificPrices {
  dynamic reduction;
  String? reductionType;
  String? from;
  String? to;

  SpecificPrices({
    this.reduction,
    this.reductionType,
    this.from,
    this.to,
  });

  SpecificPrices copyWith({
    dynamic reduction,
    String? reductionType,
    String? from,
    String? to,
  }) =>
      SpecificPrices(
        reduction: reduction ?? this.reduction,
        reductionType: reductionType ?? this.reductionType,
        from: from ?? this.from,
        to: to ?? this.to,
      );

  factory SpecificPrices.fromRawJson(String str) =>
      SpecificPrices.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SpecificPrices.fromJson(Map<String, dynamic> json) => SpecificPrices(
        reduction: json["reduction"],
        reductionType: json["reduction_type"],
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "reduction": reduction,
        "reduction_type": reductionType,
        "from": from,
        "to": to,
      };
}
