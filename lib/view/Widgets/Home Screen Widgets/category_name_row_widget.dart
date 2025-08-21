/*
 * File: category_name_row_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class CategoriesNameRow extends StatelessWidget {
  Function()? viewAllontap = () {};

  final String viewAll;

  final String name;

  CategoriesNameRow({
    super.key,
    this.viewAllontap,
    required this.name,
    required this.viewAll,
  });

  @override
  Widget build(BuildContext context) {
    return name.isEmpty
        ? Container()
        : Column(
            children: [
              SizedBox(
                height: 1.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                ),
                child: Row(
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontWeight: FontWeight.w700,
                          fontSize: 14.sp,
                          color: AppColors.kgrey77),
                    ),
                    const Spacer(),
                    viewAll == ""
                        ? const SizedBox()
                        : InkWell(
                            onTap: viewAllontap,
                            child: Text(
                              "View All",
                              style: TextStyle(
                                  fontFamily: 'Calibri',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                  color: AppColors.kgrey77),
                            ),
                          ),
                  ],
                ),
              ),
              SizedBox(
                height: 1.h,
              ),
            ],
          );
  }
}
