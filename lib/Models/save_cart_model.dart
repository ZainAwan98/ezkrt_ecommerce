import 'dart:convert';

class SaveCartModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  SaveCartModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  SaveCartModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      SaveCartModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory SaveCartModel.fromRawJson(String str) =>
      SaveCartModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaveCartModel.fromJson(Map<String, dynamic> json) => SaveCartModel(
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
  SavedCart? savedCart;

  Data({
    this.savedCart,
  });

  Data copyWith({
    SavedCart? savedCart,
  }) =>
      Data(
        savedCart: savedCart ?? this.savedCart,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        savedCart: json["saved_cart"] == null
            ? null
            : SavedCart.fromJson(json["saved_cart"]),
      );

  Map<String, dynamic> toJson() => {
        "saved_cart": savedCart?.toJson(),
      };
}

class SavedCart {
  String? id;
  int? idCart;
  String? cartName;
  int? idUser;

  SavedCart({
    this.id,
    this.idCart,
    this.cartName,
    this.idUser,
  });

  SavedCart copyWith({
    String? id,
    int? idCart,
    String? cartName,
    int? idUser,
  }) =>
      SavedCart(
        id: id ?? this.id,
        idCart: idCart ?? this.idCart,
        cartName: cartName ?? this.cartName,
        idUser: idUser ?? this.idUser,
      );

  factory SavedCart.fromRawJson(String str) =>
      SavedCart.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCart.fromJson(Map<String, dynamic> json) => SavedCart(
        id: json["id"],
        idCart: json["id_cart"],
        cartName: json["cart_name"],
        idUser: json["id_user"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_cart": idCart,
        "cart_name": cartName,
        "id_user": idUser,
      };
}
