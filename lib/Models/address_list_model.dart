import 'dart:convert';

class AddressListModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  AddressListModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  AddressListModel copyWith({
    String? message,
    int? status,
    Data? data,
    bool? error,
  }) =>
      AddressListModel(
        message: message ?? this.message,
        status: status ?? this.status,
        data: data ?? this.data,
        error: error ?? this.error,
      );

  factory AddressListModel.fromRawJson(String str) =>
      AddressListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressListModel.fromJson(Map<String, dynamic> json) =>
      AddressListModel(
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
  List<Address>? address;

  Data({
    this.address,
  });

  Data copyWith({
    List<Address>? address,
  }) =>
      Data(
        address: address ?? this.address,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        address: json["address"] == null
            ? []
            : List<Address>.from(
                json["address"]!.map((x) => Address.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "address": address == null
            ? []
            : List<dynamic>.from(address!.map((x) => x.toJson())),
      };
}

class Address {
  int? idAddress;
  int? idCountry;
  int? idCustomer;
  String? title;
  String? firstname;
  String? lastname;
  String? address;
  String? city;
  String? phonenumber;
  String? emirate;
  String? region;
  bool? isDefault;
  bool? verified;

  Address({
    this.idAddress,
    this.idCountry,
    this.idCustomer,
    this.title,
    this.firstname,
    this.lastname,
    this.address,
    this.city,
    this.phonenumber,
    this.emirate,
    this.region,
    this.isDefault,
    this.verified,
  });

  Address copyWith({
    int? idAddress,
    int? idCountry,
    int? idCustomer,
    String? title,
    String? firstname,
    String? lastname,
    String? address,
    String? city,
    String? phonenumber,
    String? emirate,
    String? region,
    bool? isDefault,
    bool? verified,
  }) =>
      Address(
        idAddress: idAddress ?? this.idAddress,
        idCountry: idCountry ?? this.idCountry,
        idCustomer: idCustomer ?? this.idCustomer,
        title: title ?? this.title,
        firstname: firstname ?? this.firstname,
        lastname: lastname ?? this.lastname,
        address: address ?? this.address,
        city: city ?? this.city,
        phonenumber: phonenumber ?? this.phonenumber,
        emirate: emirate ?? this.emirate,
        region: region ?? this.region,
        isDefault: isDefault ?? this.isDefault,
        verified: verified ?? this.verified,
      );

  factory Address.fromRawJson(String str) => Address.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        idAddress: json["id_address"],
        idCountry: json["id_country"],
        idCustomer: json["id_customer"],
        title: json["title"],
        firstname: json["firstname"],
        lastname: json["lastname"],
        address: json["address"],
        city: json["city"],
        phonenumber: json["phonenumber"],
        emirate: json["emirate"],
        region: json["region"],
        isDefault: json["is_default"],
        verified: json["verified"],
      );

  Map<String, dynamic> toJson() => {
        "id_address": idAddress,
        "id_country": idCountry,
        "id_customer": idCustomer,
        "title": title,
        "firstname": firstname,
        "lastname": lastname,
        "address": address,
        "city": city,
        "phonenumber": phonenumber,
        "emirate": emirate,
        "region": region,
        "is_default": isDefault,
        "verified": verified,
      };
}
