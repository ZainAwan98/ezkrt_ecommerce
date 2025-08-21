import 'dart:convert';

class AddDiscountResponseModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  AddDiscountResponseModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  AddDiscountResponseModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      AddDiscountResponseModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory AddDiscountResponseModel.fromRawJson(String str) =>
      AddDiscountResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddDiscountResponseModel.fromJson(Map<String, dynamic> json) =>
      AddDiscountResponseModel(
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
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
  List<CartRule>? cartRule;

  Data({
    this.cartRule,
  });

  Data copyWith({
    List<CartRule>? cartRule,
  }) =>
      Data(
        cartRule: cartRule ?? this.cartRule,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        cartRule: json["cart_rule"] == null
            ? []
            : List<CartRule>.from(
                json["cart_rule"]!.map((x) => CartRule.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "cart_rule": cartRule == null
            ? []
            : List<dynamic>.from(cartRule!.map((x) => x.toJson())),
      };
}

class CartRule {
  int? idCartRule;
  dynamic name;
  dynamic code;
  dynamic reductionPercent;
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
