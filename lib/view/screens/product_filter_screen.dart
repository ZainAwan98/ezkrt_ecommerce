/*
 * File: product_filter_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Models/product_listing_model.dart';
import '../../Test Filesssss/filter_sub_categoory.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';

class FilterScreen extends StatefulWidget {
  final FilterBy filters;
  const FilterScreen({super.key, required this.filters});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(children: [
            const LogoAndBackWidget(),
            size2,
            CustomNameBar(title: "FILTER".toUpperCase()),
            size1,
            for (int i = 0; i < 3; i++)
              Column(
                children: [
                  ListTile(
                    onTap: () {
                      nextScreen(
                          context,
                          const FilterSubCategoryScreen(
                              // filters: widget.filters,
                              ));
                    },
                    title: const Text("dfghj"),
                    trailing: Icon(
                      size: 10.sp,
                      Icons.arrow_forward_ios,
                    ),
                  ),
                  const Divider(),
                ],
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 35.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                      color: AppColors.korange,
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    "RESET",
                    style: sans12bold.copyWith(color: AppColors.kwhite),
                  ),
                ),
                size4,
                Container(
                  alignment: Alignment.center,
                  width: 50.w,
                  height: 5.h,
                  decoration: BoxDecoration(
                      color: AppColors.kgreen,
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(
                    "APPLY",
                    style: sans12bold.copyWith(color: AppColors.kwhite),
                  ),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
