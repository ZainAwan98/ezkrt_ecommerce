/*
 * File: product_detail_bottom_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/app_colors.dart';
import '../../../Utils/text_styles.dart';

class ProductDetailBottomWidget extends StatelessWidget {
  final Function() addToCartontap;
  final TextEditingController qtyController;
  final FocusNode focusNode;
  // final Function() addToWishlistontap;
  final Function() buyNowontap;
  const ProductDetailBottomWidget({
    super.key,
    required this.addToCartontap,
    // required this.addToWishlistontap,
    required this.buyNowontap,
    required this.qtyController,
    required this.focusNode,
  });
  static final _numberTextInputFormatter =
      FilteringTextInputFormatter.digitsOnly;

  String _validateNumber(String? value) {
    if (value!.isEmpty) {
      return '1';
    }

    int number;
    try {
      number = int.parse(value);
    } catch (e) {
      return '1';
    }

    if (number == 0) {
      return '1';
    }

    if (number > 99) {
      return '1';
    }

    return '$number'; // Return null if the input is valid
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 8.h,
      color: AppColors.kwhite,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            splashColor: AppColors.kTransparent,
            onTap: () {
              focusNode.requestFocus();
            },
            child: Container(
              width: 25.w,
              alignment: Alignment.center,
              height: 5.h,
              decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(1.h)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: Platform.isAndroid ? 8.w : 11.w,
                    child: Text(
                      "Qty: ",
                      textAlign: TextAlign.center,
                      style: sans11.copyWith(
                          color: AppColors.kgrey77,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                      width: 10.w,
                      child: TextFormField(
                        focusNode: focusNode,
                        validator: _validateNumber,
                        style: sans12light,
                        controller: qtyController,
                        maxLength: 2,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'^0[0-9]*')),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.only(left: 2.w, bottom: .5.h),
                            border: InputBorder.none,
                            isDense: true,
                            counterText: ''),
                        keyboardType: TextInputType.number,
                      ))
                ],
              ),
            ),
          ),
          InkWell(
            onTap: addToCartontap,
            child: Container(
              width: 38.w,
              alignment: Alignment.center,
              height: 5.h,
              decoration: BoxDecoration(
                  color: AppColors.kblue,
                  borderRadius: BorderRadius.circular(1.h)),
              child: Text(
                "Add to Cart",
                style: sans11.copyWith(
                    color: AppColors.kwhite, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          InkWell(
            onTap: buyNowontap,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.kred,
                  borderRadius: BorderRadius.circular(1.h)),
              width: 27.w,
              alignment: Alignment.center,
              height: 5.h,
              child: Text(
                "Buy Now",
                style: sans11.copyWith(
                    color: AppColors.kwhite, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
