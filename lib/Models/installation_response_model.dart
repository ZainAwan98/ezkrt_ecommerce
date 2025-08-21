import 'dart:convert';

class InstallationRepsonseModel {
    String? message;
    int? status;
    Data? data;
    bool? error;

    InstallationRepsonseModel({
        this.message,
        this.status,
        this.data,
        this.error,
    });

    InstallationRepsonseModel copyWith({
        String? message,
        int? status,
        Data? data,
        bool? error,
    }) => 
        InstallationRepsonseModel(
            message: message ?? this.message,
            status: status ?? this.status,
            data: data ?? this.data,
            error: error ?? this.error,
        );

    factory InstallationRepsonseModel.fromRawJson(String str) => InstallationRepsonseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory InstallationRepsonseModel.fromJson(Map<String, dynamic> json) => InstallationRepsonseModel(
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
    String? id;
    String? appId;

    Data({
        this.id,
        this.appId,
    });

    Data copyWith({
        String? id,
        String? appId,
    }) => 
        Data(
            id: id ?? this.id,
            appId: appId ?? this.appId,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        appId: json["app_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "app_id": appId,
    };
}
