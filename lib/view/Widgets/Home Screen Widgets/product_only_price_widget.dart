/*
 * File: product_only_price_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ProductPriceWidget extends StatelessWidget {
  final String imageString;
  final String title;
  final String price;
  final String offPercent;
  final String rating;
  bool sameDayDeleivery = false;

  ProductPriceWidget({
    super.key,
    required this.title,
    required this.price,
    this.sameDayDeleivery = false,
    required this.offPercent,
    required this.rating,
    required this.imageString,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // color: AppColors.kblack,
      // height: 23.h,
      width: 20.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageString,
            height: 8.h,
            headers: ApiHeaders.apiHeaders,
            errorBuilder: (BuildContext context, Object exception,
                StackTrace? stackTrace) {
              return Image.asset(
                "assets/icons/no_photo_available.jpeg",
              );
            },
            // width: 7.w,
          ),
          SizedBox(
            width: 20.w,
            child: Text(
              title,
              maxLines: 2,
              style: TextStyle(
                fontFamily: 'Calibri',
                fontSize:
                    SizerUtil.deviceType == DeviceType.mobile ? 8.sp : 10.sp,
              ),
            ),
          ),
          Row(
            children: [
              Text(
                "AED ",
                style: TextStyle(
                  fontSize: 8.sp,
                  fontFamily: 'Calibri',
                ),
              ),
              Text(
                price,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 8.sp,
                  fontFamily: 'Calibri',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
