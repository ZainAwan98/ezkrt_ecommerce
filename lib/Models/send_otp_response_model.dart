// // To parse this JSON data, do
// //
// //     final sendOtpRepsonseModel = sendOtpRepsonseModelFromJson(jsonString);

// import 'dart:convert';

// SendOtpRepsonseModel sendOtpRepsonseModelFromJson(String str) =>
//     SendOtpRepsonseModel.fromJson(json.decode(str));

// String sendOtpRepsonseModelToJson(SendOtpRepsonseModel data) =>
//     json.encode(data.toJson());

// class SendOtpRepsonseModel {
//   String? message;
//   int? status;
//   Data? data;
//   bool? error;

//   SendOtpRepsonseModel({
//     this.message,
//     this.status,
//     this.data,
//     this.error,
//   });

//   factory SendOtpRepsonseModel.fromJson(Map<String, dynamic> json) =>
//       SendOtpRepsonseModel(
//         message: json["message"],
//         status: json["status"],
//         data: json["data"] == null ? null : Data.fromJson(json["data"]),
//         error: json["error"],
//       );

//   Map<String, dynamic> toJson() => {
//         "message": message,
//         "status": status,
//         "data": data?.toJson(),
//         "error": error,
//       };
// }

// class Data {
//   Data();

//   factory Data.fromJson(Map<String, dynamic> json) => Data();

//   Map<String, dynamic> toJson() => {};
// }
