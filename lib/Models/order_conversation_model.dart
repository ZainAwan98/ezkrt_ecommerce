  import 'dart:convert';

  class OrderConversationModel {
    String? message;
    int? status;
    Data? data;
    bool? error;

    OrderConversationModel({
      this.message,
      this.status,
      this.data,
      this.error,
    });

    OrderConversationModel copyWith({
      String? message,
      int? status,
      Data? data,
      bool? error,
    }) =>
        OrderConversationModel(
          message: message ?? this.message,
          status: status ?? this.status,
          data: data ?? this.data,
          error: error ?? this.error,
        );

    factory OrderConversationModel.fromRawJson(String str) =>
        OrderConversationModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory OrderConversationModel.fromJson(Map<String, dynamic> json) =>
        OrderConversationModel(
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
    OrderDiscussion? orderDiscussion;

    Data({
      this.orderDiscussion,
    });

    Data copyWith({
      OrderDiscussion? orderDiscussion,
    }) =>
        Data(
          orderDiscussion: orderDiscussion ?? this.orderDiscussion,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
          orderDiscussion: json["order_discussion"] == null
              ? null
              : OrderDiscussion.fromJson(json["order_discussion"]),
        );

    Map<String, dynamic> toJson() => {
          "order_discussion": orderDiscussion?.toJson(),
        };
  }

  class OrderDiscussion {
    int? idDiscussion;
    int? idOrder;
    int? idProduct;
    String? subject;
    String? message;
    String? email;
    String? name;
    DateTime? dateAdd;

    OrderDiscussion({
      this.idDiscussion,
      this.idOrder,
      this.idProduct,
      this.subject,
      this.message,
      this.email,
      this.name,
      this.dateAdd,
    });

    OrderDiscussion copyWith({
      int? idDiscussion,
      int? idOrder,
      int? idProduct,
      String? subject,
      String? message,
      String? email,
      String? name,
      DateTime? dateAdd,
    }) =>
        OrderDiscussion(
          idDiscussion: idDiscussion ?? this.idDiscussion,
          idOrder: idOrder ?? this.idOrder,
          idProduct: idProduct ?? this.idProduct,
          subject: subject ?? this.subject,
          message: message ?? this.message,
          email: email ?? this.email,
          name: name ?? this.name,
          dateAdd: dateAdd ?? this.dateAdd,
        );

    factory OrderDiscussion.fromRawJson(String str) =>
        OrderDiscussion.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory OrderDiscussion.fromJson(Map<String, dynamic> json) =>
        OrderDiscussion(
          idDiscussion: json["id_discussion"],
          idOrder: json["id_order"],
          idProduct: json["id_product"],
          subject: json["subject"],
          message: json["message"],
          email: json["email"],
          name: json["name"],
          dateAdd:
              json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
        );

    Map<String, dynamic> toJson() => {
          "id_discussion": idDiscussion,
          "id_order": idOrder,
          "id_product": idProduct,
          "subject": subject,
          "message": message,
          "email": email,
          "name": name,
          "date_add": dateAdd?.toIso8601String(),
        };
  }
