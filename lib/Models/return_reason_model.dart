import 'dart:convert';

class ReturnReasonModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ReturnReasonModel({this.message, this.status, this.data, this.error});

  factory ReturnReasonModel.fromRawJson(String str) =>
      ReturnReasonModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  ReturnReasonModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['error'] = error;
    return data;
  }
}

class Data {
  List<ReturnReason>? returnReason;

  Data({this.returnReason});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['return_reason'] != null) {
      returnReason = <ReturnReason>[];
      json['return_reason'].forEach((v) {
        returnReason!.add(ReturnReason.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (returnReason != null) {
      data['return_reason'] = returnReason!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReturnReason {
  String? idReturnReason;
  String? returnType;
  String? active;
  String? idLang;
  String? name;
  bool? selection = false;

  ReturnReason(
      {this.idReturnReason,
      this.returnType,
      this.active,
      this.idLang,
      this.name,
      this.selection});

  ReturnReason.fromJson(Map<String, dynamic> json) {
    idReturnReason = json['id_return_reason'];
    returnType = json['return_type'];
    active = json['active'];
    idLang = json['id_lang'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_return_reason'] = idReturnReason;
    data['return_type'] = returnType;
    data['active'] = active;
    data['id_lang'] = idLang;
    data['name'] = name;
    return data;
  }
}
