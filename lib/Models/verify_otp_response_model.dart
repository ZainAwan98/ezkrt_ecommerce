// // To parse this JSON data, do
// //
// //     final verifyRepsonseModel = verifyRepsonseModelFromJson(jsonString);

// import 'dart:convert';

// VerifyRepsonseModel verifyRepsonseModelFromJson(String str) => VerifyRepsonseModel.fromJson(json.decode(str));

// String verifyRepsonseModelToJson(VerifyRepsonseModel data) => json.encode(data.toJson());

// class VerifyRepsonseModel {
//     String? message;
//     int? status;
//     List<dynamic>? data;
//     bool? error;

//     VerifyRepsonseModel({
//         this.message,
//         this.status,
//         this.data,
//         this.error,
//     });

//     factory VerifyRepsonseModel.fromJson(Map<String, dynamic> json) => VerifyRepsonseModel(
//         message: json["message"],
//         status: json["status"],
//         data: json["data"] == null ? [] : List<dynamic>.from(json["data"]!.map((x) => x)),
//         error: json["error"],
//     );

//     Map<String, dynamic> toJson() => {
//         "message": message,
//         "status": status,
//         "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
//         "error": error,
//     };
// }
