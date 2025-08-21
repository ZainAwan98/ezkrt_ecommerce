import 'dart:convert';

class SyncCartModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  SyncCartModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  SyncCartModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      SyncCartModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory SyncCartModel.fromRawJson(String str) =>
      SyncCartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SyncCartModel.fromJson(Map<String, dynamic> json) => SyncCartModel(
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
  CartInfo? cartInfo;

  Data({
    this.cartInfo,
  });

  Data copyWith({
    CartInfo? cartInfo,
  }) =>
      Data(
        cartInfo: cartInfo ?? this.cartInfo,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        cartInfo: json["cart_info"] == null
            ? null
            : CartInfo.fromJson(json["cart_info"]),
      );

  Map<String, dynamic> toJson() => {
        "cart_info": cartInfo?.toJson(),
      };
}

class CartInfo {
  int? idCart;

  CartInfo({
    this.idCart,
  });

  CartInfo copyWith({
    int? idCart,
  }) =>
      CartInfo(
        idCart: idCart ?? this.idCart,
      );

  factory CartInfo.fromRawJson(String str) =>
      CartInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CartInfo.fromJson(Map<String, dynamic> json) => CartInfo(
        idCart: json["id_cart"],
      );

  Map<String, dynamic> toJson() => {
        "id_cart": idCart,
      };
}
