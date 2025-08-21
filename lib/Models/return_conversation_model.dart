import 'dart:convert';

class ReturnConversationModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ReturnConversationModel({this.message, this.status, this.data, this.error});

  factory ReturnConversationModel.fromRawJson(String str) =>
      ReturnConversationModel.fromJson(json.decode(str));
  ReturnConversationModel.fromJson(Map<String, dynamic> json) {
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
  ReturnDiscussion? returnDiscussion;

  Data({this.returnDiscussion});

  Data.fromJson(Map<String, dynamic> json) {
    returnDiscussion = json['return_discussion'] != null
        ? ReturnDiscussion.fromJson(json['return_discussion'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (returnDiscussion != null) {
      data['return_discussion'] = returnDiscussion!.toJson();
    }
    return data;
  }
}

class ReturnDiscussion {
  int? idDiscussion;
  int? idRmaRequest;
  int? replyFrom;
  String? message;
  int? private;
  int? read;
  String? dateAdd;
  String? fileName;

  ReturnDiscussion(
      {this.idDiscussion,
      this.idRmaRequest,
      this.replyFrom,
      this.message,
      this.private,
      this.read,
      this.dateAdd,
      this.fileName});

  ReturnDiscussion.fromJson(Map<String, dynamic> json) {
    idDiscussion = json['id_discussion'];
    idRmaRequest = json['id_rma_request'];
    replyFrom = json['reply_from'];
    message = json['message'];
    private = json['private'];
    read = json['read'];
    dateAdd = json['date_add'];
    fileName = json['file_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id_discussion'] = idDiscussion;
    data['id_rma_request'] = idRmaRequest;
    data['reply_from'] = replyFrom;
    data['message'] = message;
    data['private'] = private;
    data['read'] = read;
    data['date_add'] = dateAdd;
    data['file_name'] = fileName;
    return data;
  }
}
