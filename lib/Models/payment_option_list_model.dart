import 'dart:convert';

class PaymentOptionListModel {
  String? message;
  Data? data;
  int? status;
  bool? error;

  PaymentOptionListModel({
    this.message,
    this.data,
    this.status,
    this.error,
  });

  PaymentOptionListModel copyWith({
    String? message,
    Data? data,
    int? status,
    bool? error,
  }) =>
      PaymentOptionListModel(
        message: message ?? this.message,
        data: data ?? this.data,
        status: status ?? this.status,
        error: error ?? this.error,
      );

  factory PaymentOptionListModel.fromRawJson(String str) =>
      PaymentOptionListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentOptionListModel.fromJson(Map<String, dynamic> json) =>
      PaymentOptionListModel(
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
  List<PaymentMethod>? paymentMethods;

  Data({
    this.paymentMethods,
  });

  Data copyWith({
    List<PaymentMethod>? paymentMethods,
  }) =>
      Data(
        paymentMethods: paymentMethods ?? this.paymentMethods,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        paymentMethods: json["payment_methods"] == null
            ? []
            : List<PaymentMethod>.from(
                json["payment_methods"]!.map((x) => PaymentMethod.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "payment_methods": paymentMethods == null
            ? []
            : List<dynamic>.from(paymentMethods!.map((x) => x.toJson())),
      };
}

class PaymentMethod {
  String? key;
  int? idModule;
  String? form;
  String? binary;
  String? moduleName;
  String? displayName;
  String? inputs;
  String? logo;
  String? additionalInformation;
  String? callToActionText;
  String? paymentImageUrl;
  PaymentInfo? paymentInfo;

  PaymentMethod({
    this.key,
    this.idModule,
    this.form,
    this.binary,
    this.moduleName,
    this.displayName,
    this.inputs,
    this.logo,
    this.additionalInformation,
    this.callToActionText,
    this.paymentImageUrl,
    this.paymentInfo,
  });

  PaymentMethod copyWith({
    String? key,
    int? idModule,
    String? form,
    String? binary,
    String? moduleName,
    String? displayName,
    String? inputs,
    String? logo,
    String? additionalInformation,
    String? callToActionText,
    String? paymentImageUrl,
    PaymentInfo? paymentInfo,
  }) =>
      PaymentMethod(
        key: key ?? this.key,
        idModule: idModule ?? this.idModule,
        form: form ?? this.form,
        binary: binary ?? this.binary,
        moduleName: moduleName ?? this.moduleName,
        displayName: displayName ?? this.displayName,
        inputs: inputs ?? this.inputs,
        logo: logo ?? this.logo,
        additionalInformation:
            additionalInformation ?? this.additionalInformation,
        callToActionText: callToActionText ?? this.callToActionText,
        paymentImageUrl: paymentImageUrl ?? this.paymentImageUrl,
        paymentInfo: paymentInfo ?? this.paymentInfo,
      );

  factory PaymentMethod.fromRawJson(String str) =>
      PaymentMethod.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PaymentMethod.fromJson(Map<String, dynamic> json) => PaymentMethod(
        key: json["key"],
        idModule: json["id_module"],
        form: json["form"],
        binary: json["binary"],
        moduleName: json["module_name"],
        displayName: json["display_name"],
        inputs: json["inputs"],
        logo: json["logo"],
        additionalInformation: json["additionalInformation"],
        callToActionText: json["call_to_action_text"],
        paymentImageUrl: json["payment_image_url"],
        paymentInfo:
            json["payment_info"] != null && json["payment_info"].isNotEmpty
                ? PaymentInfo.fromMap(json["payment_info"])
                : null, // Handle empty or null case
      );

  Map<String, dynamic> toJson() => {
        "key": key,
        "id_module": idModule,
        "form": form,
        "binary": binary,
        "module_name": moduleName,
        "display_name": displayName,
        "inputs": inputs,
        "logo": logo,
        "additionalInformation": additionalInformation,
        "call_to_action_text": callToActionText,
        "payment_image_url": paymentImageUrl,
        "payment_info": paymentInfo?.toJson(),
      };
}

class PaymentInfo {
  String? title;
  String? paymentStatus;
  String? paymentFee;
  String? encryptedData;
  String? paymentTotal;
  String? accessCode;
  String? action;
  String? currencyCode;

  PaymentInfo({
    this.title,
    this.paymentStatus,
    this.paymentFee,
    this.encryptedData,
    this.paymentTotal,
    this.accessCode,
    this.action,
    this.currencyCode,
  });

  factory PaymentInfo.fromJson(String str) =>
      PaymentInfo.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory PaymentInfo.fromMap(Map<String, dynamic> json) => PaymentInfo(
        title: json["title"],
        paymentStatus: json["payment_status"],
        paymentFee: json["payment_fee"],
        encryptedData: json["encrypted_data"],
        paymentTotal: json["payment_total"],
        accessCode: json["access_code"],
        action: json["action"],
        currencyCode: json["currency_code"],
      );

  Map<String, dynamic> toMap() => {
        "title": title,
        "payment_status": paymentStatus,
        "payment_fee": paymentFee,
        "encrypted_data": encryptedData,
        "payment_total": paymentTotal,
        "access_code": accessCode,
        "action": action,
        "currency_code": currencyCode,
      };
}
