import 'dart:convert';

class NotificationModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  NotificationModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  NotificationModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      NotificationModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory NotificationModel.fromRawJson(String str) =>
      NotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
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
  List<Notification>? notifications;

  Data({
    this.notifications,
  });

  Data copyWith({
    List<Notification>? notifications,
  }) =>
      Data(
        notifications: notifications ?? this.notifications,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        notifications: json["notifications"] == null
            ? []
            : List<Notification>.from(
                json["notifications"]!.map((x) => Notification.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "notifications": notifications == null
            ? []
            : List<dynamic>.from(notifications!.map((x) => x.toJson())),
      };
}

class Notification {
  String? primaryUrl;
  String? type;
  String? isClicked;
  String? title;
  String? message;
  String? image;
  DateTime? dateAdd;

  Notification({
    this.primaryUrl,
    this.type,
    this.isClicked,
    this.title,
    this.message,
    this.image,
    this.dateAdd,
  });

  Notification copyWith({
    String? primaryUrl,
    String? type,
    String? isClicked,
    String? title,
    String? message,
    String? image,
    DateTime? dateAdd,
  }) =>
      Notification(
        primaryUrl: primaryUrl ?? this.primaryUrl,
        type: type ?? this.type,
        isClicked: isClicked ?? this.isClicked,
        title: title ?? this.title,
        message: message ?? this.message,
        image: image ?? this.image,
        dateAdd: dateAdd ?? this.dateAdd,
      );

  factory Notification.fromRawJson(String str) =>
      Notification.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
        primaryUrl: json["primary_url"],
        type: json["type"],
        isClicked: json["is_clicked"],
        title: json["title"],
        message: json["message"],
        image: json["image"],
        dateAdd:
            json["date_add"] == null ? null : DateTime.parse(json["date_add"]),
      );

  Map<String, dynamic> toJson() => {
        "primary_url": primaryUrl,
        "type": type,
        "is_clicked": isClicked,
        "title": title,
        "message": message,
        "image": image,
        "date_add": dateAdd?.toIso8601String(),
      };
}
