/*
 * File: wishlist_product.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/network_image.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';

class WishlishProductWidget extends StatelessWidget {
  final Function()? deleteOntap;
  final String imageString;
  final String title;
  final String price;
  final String offPercent;
  final String rating;
  bool sameDayDeleivery = false;

  WishlishProductWidget({
    super.key,
    required this.title,
    required this.price,
    this.sameDayDeleivery = false,
    required this.offPercent,
    required this.rating,
    required this.imageString,
    this.deleteOntap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NetworkImageWiget(
                image: imageString,
                height: 7.h,
              ),
              size2,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 1.h,
                  ),
                  SizedBox(
                    width: 35.w,
                    child: Text(
                      title,
                      maxLines: 2,
                      style: sans11,
                    ),
                  ),
                  SizedBox(
                    height: 0.5.h,
                  ),
                  sameDayDeleivery
                      ? Text(
                          "Same day delivery",
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontFamily: 'Calibri',
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
              const Spacer(),
              Column(
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: deleteOntap,
                        child: Icon(
                          Icons.delete,
                          color: AppColors.kgrey,
                          size: 3.h,
                        ),
                      ),
                      Icon(
                        Icons.favorite,
                        color: AppColors.kred,
                        size: 3.h,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Row(children: [
                    CircleAvatar(
                      radius: 2.h,
                      child: Text(
                        "-",
                        style: sans10,
                      ),
                    ),
                    SizedBox(
                      width: 1.w,
                    ),
                    Text(
                      "1",
                      style: sans10,
                    ),
                    SizedBox(
                      width: 1.w,
                    ),
                    CircleAvatar(
                      radius: 2.h,
                      child: Text(
                        "+",
                        style: sans10,
                      ),
                    )
                  ]),
                ],
              )
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}
