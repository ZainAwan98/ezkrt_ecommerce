// To parse this JSON data, do
//
//     final categoriesModel = categoriesModelFromJson(jsonString);

import 'dart:convert';

CategoriesModel categoriesModelFromJson(String str) => CategoriesModel.fromJson(json.decode(str));

String categoriesModelToJson(CategoriesModel data) => json.encode(data.toJson());

class CategoriesModel {
    String? message;
    int? status;
    Data? data;
    bool? error;

    CategoriesModel({
        this.message,
        this.status,
        this.data,
        this.error,
    });

    factory CategoriesModel.fromJson(Map<String, dynamic> json) => CategoriesModel(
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
    List<LevelCategory>? topLevelCategories;

    Data({
        this.topLevelCategories,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        topLevelCategories: json["top_level_categories"] == null ? [] : List<LevelCategory>.from(json["top_level_categories"]!.map((x) => LevelCategory.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "top_level_categories": topLevelCategories == null ? [] : List<dynamic>.from(topLevelCategories!.map((x) => x.toJson())),
    };
}

class LevelCategory {
    String? idCategory;
    String? idParent;
    String? name;
    String? position;
    String? description;
    String? coverImageUrl;
    String? thumbImageUrl;
    String? menuThumbImageUrl;
    List<LevelCategory>? midLevelCategories;
    List<LevelCategory>? lastLevelCategories;

    LevelCategory({
        this.idCategory,
        this.idParent,
        this.name,
        this.position,
        this.description,
        this.coverImageUrl,
        this.thumbImageUrl,
        this.menuThumbImageUrl,
        this.midLevelCategories,
        this.lastLevelCategories,
    });

    factory LevelCategory.fromJson(Map<String, dynamic> json) => LevelCategory(
        idCategory: json["id_category"],
        idParent: json["id_parent"],
        name: json["name"],
        position: json["position"],
        description: json["description"],
        coverImageUrl: json["cover_image_url"],
        thumbImageUrl: json["thumb_image_url"],
        menuThumbImageUrl: json["menu_thumb_image_url"],
        midLevelCategories: json["mid_level_categories"] == null ? [] : List<LevelCategory>.from(json["mid_level_categories"]!.map((x) => LevelCategory.fromJson(x))),
        lastLevelCategories: json["last_level_categories"] == null ? [] : List<LevelCategory>.from(json["last_level_categories"]!.map((x) => LevelCategory.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id_category": idCategory,
        "id_parent": idParent,
        "name": name,
        "position": position,
        "description": description,
        "cover_image_url": coverImageUrl,
        "thumb_image_url": thumbImageUrl,
        "menu_thumb_image_url": menuThumbImageUrl,
        "mid_level_categories": midLevelCategories == null ? [] : List<dynamic>.from(midLevelCategories!.map((x) => x.toJson())),
        "last_level_categories": lastLevelCategories == null ? [] : List<dynamic>.from(lastLevelCategories!.map((x) => x.toJson())),
    };
}
