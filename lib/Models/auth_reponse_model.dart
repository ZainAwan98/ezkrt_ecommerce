import 'dart:convert';

class AuthResponseModel {
    String? message;
    Data? data;
    int? status;
    bool? error;

    AuthResponseModel({
        this.message,
        this.data,
        this.status,
        this.error,
    });

    AuthResponseModel copyWith({
        String? message,
        Data? data,
        int? status,
        bool? error,
    }) => 
        AuthResponseModel(
            message: message ?? this.message,
            data: data ?? this.data,
            status: status ?? this.status,
            error: error ?? this.error,
        );

    factory AuthResponseModel.fromRawJson(String str) => AuthResponseModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AuthResponseModel.fromJson(Map<String, dynamic> json) => AuthResponseModel(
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
    Data();

    // Data copyWith({
    // }) => 
    //     Data(
    //     );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
    );

    Map<String, dynamic> toJson() => {
    };
}
