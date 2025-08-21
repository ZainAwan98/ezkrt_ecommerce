import 'dart:convert';

class ContactDepartmentModel {
  String? message;
  int? status;
  Data? data;
  bool? error;

  ContactDepartmentModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory ContactDepartmentModel.fromRawJson(String str) =>
      ContactDepartmentModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContactDepartmentModel.fromJson(Map<String, dynamic> json) =>
      ContactDepartmentModel(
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
  List<ContactObject>? contactObjects;

  Data({
    this.contactObjects,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        contactObjects: json["contact_objects"] == null
            ? []
            : List<ContactObject>.from(
                json["contact_objects"]!.map((x) => ContactObject.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "contact_objects": contactObjects == null
            ? []
            : List<dynamic>.from(contactObjects!.map((x) => x.toJson())),
      };
}

class ContactObject {
  int? idContact;
  String? name;
  String? description;

  ContactObject({
    this.idContact,
    this.name,
    this.description,
  });

  factory ContactObject.fromRawJson(String str) =>
      ContactObject.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContactObject.fromJson(Map<String, dynamic> json) => ContactObject(
        idContact: json["id_contact"],
        name: json["name"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id_contact": idContact,
        "name": name,
        "description": description,
      };
}
