import 'dart:convert';

class DynamicHomePageModel {
  final String? message;
  final int? status;
  final List<Datum>? data;
  final bool? error;

  DynamicHomePageModel({
    this.message,
    this.status,
    this.data,
    this.error,
  });

  factory DynamicHomePageModel.fromRawJson(String str) =>
      DynamicHomePageModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DynamicHomePageModel.fromJson(Map<dynamic, dynamic> json) =>
      DynamicHomePageModel(
        message: json["message"],
        status: json["status"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        error: json["error"],
      );

  Map<dynamic, dynamic> toJson() => {
        "message": message,
        "status": status,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "error": error,
      };
}

class Datum {
  final String? title;
  final String? apiUrlSlug;
  final String? viewAll;
  final int? position;
  bool isCarousel = false;
  final int? sectionRow;
  bool isCms = false;
  final bool? isActive;
  final CmsBlock? cmsBlock;

  Datum({
    this.title,
    this.apiUrlSlug,
    this.viewAll,
    this.position,
    this.isCarousel = false,
    this.sectionRow,
    this.isCms = false,
    this.isActive,
    this.cmsBlock,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<dynamic, dynamic> json) => Datum(
        title: json["title"],
        apiUrlSlug: json["api_url_slug"],
        viewAll: json["view_all"],
        position: json["position"],
        isCarousel: json["is_carousel"],
        sectionRow: json["section_row"],
        isCms: json["is_cms"],
        isActive: json["is_active"],
        cmsBlock: json["cms_block"] == null
            ? null
            : CmsBlock.fromJson(json["cms_block"]),
      );

  Map<dynamic, dynamic> toJson() => {
        "title": title,
        "api_url_slug": apiUrlSlug,
        "view_all": viewAll,
        "position": position,
        "is_carousel": isCarousel,
        "section_row": sectionRow,
        "is_cms": isCms,
        "is_active": isActive,
        "cms_block": cmsBlock?.toJson(),
      };
}

class CmsBlock {
  final int? columnsCount;
  bool isFullScreenContent;
  final String? cmsType;
  final List<ListElement>? list;

  CmsBlock({
    this.columnsCount,
    this.isFullScreenContent = false,
    this.cmsType,
    this.list,
  });

  factory CmsBlock.fromRawJson(String str) =>
      CmsBlock.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CmsBlock.fromJson(Map<dynamic, dynamic> json) => CmsBlock(
        columnsCount: json["columns_count"],
        isFullScreenContent: json["is_full_screen_content"] ?? false,
        cmsType: json["cms_type"],
        list: json["list"] == null
            ? []
            : List<ListElement>.from(
                json["list"]!.map((x) => ListElement.fromJson(x))),
      );

  Map<dynamic, dynamic> toJson() => {
        "columns_count": columnsCount,
        "is_full_screen_content": isFullScreenContent,
        "cms_type": cmsType,
        "list": list == null
            ? []
            : List<dynamic>.from(list!.map((x) => x.toJson())),
      };
}

class ListElement {
  final String? title;
  final String? targetUrl;
  final int? position;
  final String? imageUrl;
  final String? mimeType;

  ListElement({
    this.title,
    this.targetUrl,
    this.position,
    this.imageUrl,
    this.mimeType,
  });

  factory ListElement.fromRawJson(String str) =>
      ListElement.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ListElement.fromJson(Map<dynamic, dynamic> json) => ListElement(
        title: json["title"],
        targetUrl: json["target_url"],
        position: json["position"],
        imageUrl: json["image_url"],
        mimeType: json["mime_type"],
      );

  Map<dynamic, dynamic> toJson() => {
        "title": title,
        "target_url": targetUrl,
        "position": position,
        "image_url": imageUrl,
        "mime_type": mimeType,
      };
}
