import 'dart:convert';

class DiscountListModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  DiscountListModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  DiscountListModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      DiscountListModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory DiscountListModel.fromRawJson(String str) =>
      DiscountListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DiscountListModel.fromJson(Map<String, dynamic> json) =>
      DiscountListModel(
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
  List<DiscountList>? discountList;

  Data({
    this.discountList,
  });

  Data copyWith({
    List<DiscountList>? discountList,
  }) =>
      Data(
        discountList: discountList ?? this.discountList,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        discountList: json["discount_list"] == null
            ? []
            : List<DiscountList>.from(
                json["discount_list"]!.map((x) => DiscountList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "discount_list": discountList == null
            ? []
            : List<dynamic>.from(discountList!.map((x) => x.toJson())),
      };
}

class DiscountList {
  String? idCartRule;
  String? code;
  String? name;
  int? quantityForUser;
  String? voucherDate;
  String? voucherMinimal;
  String? voucherCumulable;
  String? value;

  DiscountList({
    this.idCartRule,
    this.code,
    this.name,
    this.quantityForUser,
    this.voucherDate,
    this.voucherMinimal,
    this.voucherCumulable,
    this.value,
  });

  DiscountList copyWith({
    String? idCartRule,
    String? code,
    String? name,
    int? quantityForUser,
    String? voucherDate,
    String? voucherMinimal,
    String? voucherCumulable,
    String? value,
  }) =>
      DiscountList(
        idCartRule: idCartRule ?? this.idCartRule,
        code: code ?? this.code,
        name: name ?? this.name,
        quantityForUser: quantityForUser ?? this.quantityForUser,
        voucherDate: voucherDate ?? this.voucherDate,
        voucherMinimal: voucherMinimal ?? this.voucherMinimal,
        voucherCumulable: voucherCumulable ?? this.voucherCumulable,
        value: value ?? this.value,
      );

  factory DiscountList.fromRawJson(String str) =>
      DiscountList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DiscountList.fromJson(Map<String, dynamic> json) => DiscountList(
        idCartRule: json["id_cart_rule"],
        code: json["code"],
        name: json["name"],
        quantityForUser: json["quantity_for_user"],
        voucherDate: json["voucher_date"],
        voucherMinimal: json["voucher_minimal"],
        voucherCumulable: json["voucher_cumulable"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "id_cart_rule": idCartRule,
        "code": code,
        "name": name,
        "quantity_for_user": quantityForUser,
        "voucher_date": voucherDate,
        "voucher_minimal": voucherMinimal,
        "voucher_cumulable": voucherCumulable,
        "value": value,
      };
}
