/*
 * File: search_bar_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Test Filesssss/search.dart';
import '../../../Utils/app_colors.dart';
import '../../../Utils/app_strings.dart';
import '../../../Utils/navigation_funtions.dart';
import '../../../Utils/sized_boxes.dart';
import '../../screens/select_delivery_location_screen.dart';

class SearchBarWidget extends StatefulWidget {
  bool fromProductDetail;
  final TextEditingController controller;
  SearchBarWidget(
      {super.key, required this.controller, this.fromProductDetail = false});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 1.h,
        ),
        Row(
          children: [
            Icon(
              Icons.location_on,
              size: 15.sp,
            ),
            SizedBox(
              width: Platform.isAndroid ? 52.w : 50.w,
              child: Text.rich(
                TextSpan(
                    text: sharedPreferencesService
                            .getString('emirateName')
                            .isNotEmpty
                        ? 'Delivering to '
                        : "Select Delivery Location ",
                    style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontFamily: 'Calibri',
                        fontSize: 10.sp,
                        color: AppColors.kgrey77),
                    children: <InlineSpan>[
                      TextSpan(
                        text:
                            "${sharedPreferencesService.getString("emirateName")} ",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 10.sp,
                          color: AppColors.kblue,
                          fontFamily: 'Calibri',
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            nextScreen(
                                context, const SelectDeliveryLocationScreen());
                          },
                      ),
                    ]),
              ),
            ),
            const Spacer(),
            InkWell(
              onTap: () {
                pushScreen(context,
                        screen: const SelectDeliveryLocationScreen(),
                        withNavBar: false)
                    .then((_) {
                  setState(() {});
                });
              },
              child: SizedBox(
                child: Text(
                  sharedPreferencesService.getString('emirateName').isNotEmpty
                      ? AppStrings().changeAddress
                      : 'Select',
                  style: sans10.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.kblue,
                  ),
                ),
              ),
            ),
          ],
        ),
        size1,
        SizedBox(
          width: 99.w,
          height: 6.h,
          child: TextField(
            readOnly: true,
            controller: widget.controller,
            onTap: () {
              nextScreen(context, const SmartSearchProductWidget());
            },
            // enabled: false,x
            scrollPadding: EdgeInsets.zero,
            cursorHeight: 3.h,

            focusNode: FocusNode(),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(top: 1.h, left: 5.w),
              isDense: true,
              filled: true,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(
                  Radius.circular(50.h),
                ),
              ),
              suffixIcon: Icon(
                Icons.search,
                size: 20.sp,
              ),
              hintText: AppStrings().searchFindShop,
              hintStyle:
                  sans10light.copyWith(color: AppColors.kgrey.withOpacity(0.5)),
              fillColor: AppColors.klightgrey,
            ),
          ),
        ),
        size1,
      ],
    );
  }
}
