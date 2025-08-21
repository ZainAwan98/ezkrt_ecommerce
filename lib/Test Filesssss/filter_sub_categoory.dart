import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../view/Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';

class FilterSubCategoryScreen extends StatefulWidget {
  const FilterSubCategoryScreen({super.key});

  @override
  State<FilterSubCategoryScreen> createState() =>
      _FilterSubCategoryScreenState();
}

class _FilterSubCategoryScreenState extends State<FilterSubCategoryScreen> {
  final List<MainCategory> _categories = [
    MainCategory(
        name: 'Best Deals',
        subCategories: [
          SubCategory(name: 'Cosmetics', isExpanded: false, subCategories: [
            SubCategory1(name: 'Brushes', isExpanded: false)
          ]),
          SubCategory(
              name: 'Laptops',
              isExpanded: false,
              subCategories: [SubCategory1(name: 'Intel', isExpanded: false)]),
        ],
        isExpanded: false),
    MainCategory(
        name: 'Top Deals',
        subCategories: [
          SubCategory(name: 'Cosmetics', isExpanded: false, subCategories: [
            SubCategory1(name: 'Brushes', isExpanded: false)
          ]),
          SubCategory(
              name: 'Laptops',
              isExpanded: false,
              subCategories: [SubCategory1(name: 'Intel', isExpanded: false)]),
        ],
        isExpanded: false),
    MainCategory(
        name: 'Lumber 1 Deals',
        subCategories: [
          SubCategory(name: 'Cosmetics', isExpanded: false, subCategories: [
            SubCategory1(name: 'Brushes', isExpanded: false)
          ]),
          SubCategory(
              name: 'Laptops',
              isExpanded: false,
              subCategories: [SubCategory1(name: 'Intel', isExpanded: false)]),
        ],
        isExpanded: false)
  ];

  String? selectedCategory;

  String? selectedSubCategory;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: Column(
        children: [
          const LogoAndBackWidget(isBack: true,),
          size2,
          Container(
            color: AppColors.kprofileBackgroundColor,
            width: 100.w,
            height: 5.h,
            child: Padding(
              padding: EdgeInsets.only(left: 5.w, top: 1.3.h),
              child: Text(
                "SUB CATEGORY",
                style: sans12bold,
              ),
            ),
          ),
          size1,
          ListView.builder(
            shrinkWrap: true,

            itemCount:
                _categories.length, // Replace with your desired item count

            itemBuilder: (context, i) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 0, 0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _categories[i].isExpanded =
                                  !_categories[i].isExpanded;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey,
                              ),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: _categories[i].isExpanded
                                ? Icon(
                                    size: 10.sp,
                                    Icons.abc,
                                  )
                                : Icon(
                                    Icons.add,
                                    size: 10.sp,
                                  ),
                          ),
                        ),
                        SizedBox(width: 7.w),
                        Text(
                          _categories[i].name,
                          style: sans12light,
                        ),
                      ],
                    ),
                    _categories[i].isExpanded &&
                            _categories[i].subCategories.isNotEmpty
                        ? ListView.builder(
                            shrinkWrap: true,

                            physics: const NeverScrollableScrollPhysics(),

                            itemCount: _categories[i]
                                .subCategories
                                .length, // Replace with your desired item count

                            itemBuilder: (context, j) {
                              return Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 15, 0, 0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              _categories[i]
                                                      .subCategories[j]
                                                      .isExpanded =
                                                  !_categories[i]
                                                      .subCategories[j]
                                                      .isExpanded;
                                            });
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: _categories[i]
                                                    .subCategories[j]
                                                    .isExpanded
                                                ? Icon(
                                                    Icons.abc,
                                                    size: 10.sp,
                                                  )
                                                : Icon(
                                                    Icons.add,
                                                    size: 10.sp,
                                                  ),
                                          ),
                                        ),
                                        SizedBox(width: 7.w),
                                        Text(
                                          _categories[i].subCategories[j].name,
                                          style: sans12light,
                                        ),
                                      ],
                                    ),
                                    _categories[i]
                                                .subCategories[j]
                                                .isExpanded &&
                                            _categories[i]
                                                    .subCategories[j]
                                                    .subCategories !=
                                                null &&
                                            _categories[i]
                                                .subCategories[j]
                                                .subCategories!
                                                .isNotEmpty
                                        ? ListView.builder(
                                            shrinkWrap: true,

                                            physics:
                                                const NeverScrollableScrollPhysics(),

                                            itemCount: _categories[i]
                                                .subCategories[j]
                                                .subCategories!
                                                .length, // Replace with your desired item count

                                            itemBuilder: (context, k) {
                                              return Padding(
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                        20, 15, 0, 0),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () {
                                                            setState(() {
                                                              _categories[i]
                                                                  .subCategories[
                                                                      j]
                                                                  .subCategories![
                                                                      k]
                                                                  .isExpanded = !_categories[
                                                                      i]
                                                                  .subCategories[
                                                                      j]
                                                                  .subCategories![
                                                                      k]
                                                                  .isExpanded;
                                                            });
                                                          },
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              border:
                                                                  Border.all(
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                            ),
                                                            child: _categories[
                                                                        i]
                                                                    .subCategories[
                                                                        j]
                                                                    .subCategories![
                                                                        k]
                                                                    .isExpanded
                                                                ? Icon(
                                                                    Icons.abc,
                                                                    size: 10.sp,
                                                                  )
                                                                : Icon(
                                                                    Icons.add,
                                                                    size: 10.sp,
                                                                  ),
                                                          ),
                                                        ),
                                                        SizedBox(width: 7.w),
                                                        Text(
                                                          _categories[i]
                                                              .subCategories[j]
                                                              .subCategories![k]
                                                              .name,
                                                          style: sans12light,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          )
                                        : const Text(''),
                                  ],
                                ),
                              );
                            },
                          )
                        : const Text(''),
                  ],
                ),
              );
            },
          ),
        ],
      )),
    );
  }
}

class MainCategory {
  final String name;

  final List<SubCategory> subCategories;

  bool isExpanded;

  MainCategory({
    required this.name,
    required this.subCategories,
    this.isExpanded = false,
  });
}

class SubCategory {
  final String name;

  final List<SubCategory1>? subCategories;

  bool isExpanded;

  SubCategory({
    required this.name,
    this.subCategories,
    this.isExpanded = false,
  });
}

class SubCategory1 {
  final String name;

  final List<SubCategory2>? subCategories;

  bool isExpanded;

  SubCategory1({
    required this.name,
    this.subCategories,
    this.isExpanded = false,
  });
}

class SubCategory2 {
  final String name;

  final List<SubCategory2>? subCategories;

  bool isExpanded;

  SubCategory2({
    required this.name,
    this.subCategories,
    this.isExpanded = false,
  });
}
