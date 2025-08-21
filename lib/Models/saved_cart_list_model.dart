import 'dart:convert';

class SaveCartListModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  SaveCartListModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  SaveCartListModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      SaveCartListModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory SaveCartListModel.fromRawJson(String str) =>
      SaveCartListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaveCartListModel.fromJson(Map<String, dynamic> json) =>
      SaveCartListModel(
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
  List<SavedCartList>? savedCartList;
  Pagination? pagination;

  Data({
    this.savedCartList,
    this.pagination,
  });

  Data copyWith({
    List<SavedCartList>? savedCartList,
    Pagination? pagination,
  }) =>
      Data(
        savedCartList: savedCartList ?? this.savedCartList,
        pagination: pagination ?? this.pagination,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        savedCartList: json["saved_cart_list"] == null
            ? []
            : List<SavedCartList>.from(
                json["saved_cart_list"]!.map((x) => SavedCartList.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "saved_cart_list": savedCartList == null
            ? []
            : List<dynamic>.from(savedCartList!.map((x) => x.toJson())),
        "pagination": pagination?.toJson(),
      };
}

class Pagination {
  int? totalItems;
  int? totalPages;
  int? currentPage;
  int? itemsPerPage;

  Pagination({
    this.totalItems,
    this.totalPages,
    this.currentPage,
    this.itemsPerPage,
  });

  Pagination copyWith({
    int? totalItems,
    int? totalPages,
    int? currentPage,
    int? itemsPerPage,
  }) =>
      Pagination(
        totalItems: totalItems ?? this.totalItems,
        totalPages: totalPages ?? this.totalPages,
        currentPage: currentPage ?? this.currentPage,
        itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      );

  factory Pagination.fromRawJson(String str) =>
      Pagination.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        totalItems: json["total_items"],
        totalPages: json["total_pages"],
        currentPage: json["current_page"],
        itemsPerPage: json["items_per_page"],
      );

  Map<String, dynamic> toJson() => {
        "total_items": totalItems,
        "total_pages": totalPages,
        "current_page": currentPage,
        "items_per_page": itemsPerPage,
      };
}

class SavedCartList {
  String? idSaveandsharecart;
  String? idUser;
  String? idGuest;
  String? idCart;
  String? idGroup;
  String? cartName;
  DateTime? dateCreated;

  SavedCartList({
    this.idSaveandsharecart,
    this.idUser,
    this.idGuest,
    this.idCart,
    this.idGroup,
    this.cartName,
    this.dateCreated,
  });

  SavedCartList copyWith({
    String? idSaveandsharecart,
    String? idUser,
    String? idGuest,
    String? idCart,
    String? idGroup,
    String? cartName,
    DateTime? dateCreated,
  }) =>
      SavedCartList(
        idSaveandsharecart: idSaveandsharecart ?? this.idSaveandsharecart,
        idUser: idUser ?? this.idUser,
        idGuest: idGuest ?? this.idGuest,
        idCart: idCart ?? this.idCart,
        idGroup: idGroup ?? this.idGroup,
        cartName: cartName ?? this.cartName,
        dateCreated: dateCreated ?? this.dateCreated,
      );

  factory SavedCartList.fromRawJson(String str) =>
      SavedCartList.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SavedCartList.fromJson(Map<String, dynamic> json) => SavedCartList(
        idSaveandsharecart: json["id_saveandsharecart"],
        idUser: json["id_user"],
        idGuest: json["id_guest"],
        idCart: json["id_cart"],
        idGroup: json["id_group"],
        cartName: json["cart_name"],
        dateCreated: json["date_created"] == null
            ? null
            : DateTime.parse(json["date_created"]),
      );

  Map<String, dynamic> toJson() => {
        "id_saveandsharecart": idSaveandsharecart,
        "id_user": idUser,
        "id_guest": idGuest,
        "id_cart": idCart,
        "id_group": idGroup,
        "cart_name": cartName,
        "date_created":
            "${dateCreated!.year.toString().padLeft(4, '0')}-${dateCreated!.month.toString().padLeft(2, '0')}-${dateCreated!.day.toString().padLeft(2, '0')}",
      };
}
