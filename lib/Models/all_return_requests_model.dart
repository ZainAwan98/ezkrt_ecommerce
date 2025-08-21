// To parse this JSON data, do
//
//     final allReturnRequestsModel = allReturnRequestsModelFromJson(jsonString);

import 'dart:convert';

AllReturnRequestsModel allReturnRequestsModelFromJson(String str) =>
    AllReturnRequestsModel.fromJson(json.decode(str));

String allReturnRequestsModelToJson(AllReturnRequestsModel data) =>
    json.encode(data.toJson());

class AllReturnRequestsModel {
  String message;
  int status;
  Data data;
  bool error;

  AllReturnRequestsModel({
    required this.message,
    required this.status,
    required this.data,
    required this.error,
  });

  factory AllReturnRequestsModel.fromJson(Map<String, dynamic> json) =>
      AllReturnRequestsModel(
        message: json["message"],
        status: json["status"],
        data: Data.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data.toJson(),
        "error": error,
      };
}

class Data {
  List<ReturnRequestList> returnRequestList;

  Data({
    required this.returnRequestList,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        returnRequestList: List<ReturnRequestList>.from(
            json["return_request_list"]
                .map((x) => ReturnRequestList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "return_request_list":
            List<dynamic>.from(returnRequestList.map((x) => x.toJson())),
      };
}

class ReturnRequestList {
  String idRmaRequest;
  String orderReference;
  String productName;
  String productQuantity;
  String returnType;
  String statusName;
  DateTime dateAdd;

  ReturnRequestList({
    required this.idRmaRequest,
    required this.orderReference,
    required this.productName,
    required this.productQuantity,
    required this.returnType,
    required this.statusName,
    required this.dateAdd,
  });

  factory ReturnRequestList.fromJson(Map<String, dynamic> json) =>
      ReturnRequestList(
        idRmaRequest: json["id_rma_request"],
        orderReference: json["order_reference"],
        productName: json["product_name"],
        productQuantity: json["product_quantity"],
        returnType: json["return_type"],
        statusName: json["status_name"],
        dateAdd: DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "id_rma_request": idRmaRequest,
        "order_reference": orderReference,
        "product_name": productName,
        "product_quantity": productQuantity,
        "return_type": returnType,
        "status_name": statusName,
        "date_add": dateAdd.toIso8601String(),
      };
}
