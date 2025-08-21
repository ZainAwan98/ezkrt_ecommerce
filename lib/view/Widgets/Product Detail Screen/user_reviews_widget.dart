/*
 * File: user_reviews_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/view/Widgets/Product%20Detail%20Screen/ps_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/app_colors.dart';
import '../../../Utils/sized_boxes.dart';
import '../../../Utils/text_styles.dart';
import '../../screens/product_reviews_screen.dart';

class UserReviewsWidget extends StatelessWidget {
  const UserReviewsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "User Reviews",
          style: sans10.copyWith(fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            Text(
              "4.3",
              style: sans17.copyWith(
                  fontWeight: FontWeight.bold, color: AppColors.korange),
            ),
            size5,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RatingBarWidget(
                  rating: 5,
                  size: 2.h,
                ),
                Text(
                  "Based on 121 Reviews",
                  style: sans10,
                )
                // RatingBarWidget(rating: 4),
                // RatingBarWidget(rating: 3),
              ],
            ),
          ],
        ),
        const UnconstrainedBox(
            constrainedAxis: Axis.horizontal, child: Divider()),
        Text(
          "There are 100 customer reviews and 21 customer ratings",
          style: sans12light,
        ),
        const Divider(),
        for (int i = 0; i < 8; i++)
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const Text("S.Raza"),
                      RatingBar.builder(
                        initialRating: 3,
                        minRating: 1,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemCount: 5,
                        itemSize: 10.sp,
                        itemBuilder: (context, _) => Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 10.sp,
                        ),
                        onRatingUpdate: (rating) {},
                      ),
                    ],
                  ),
                  const Column(
                    children: [
                      Text("Verified Purchased"),
                      Text("1 Day Ago"),
                    ],
                  ),
                ],
              ),
              const Divider(),
            ],
          ),
        PSButtonWidget(
            ontap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProductReviewsScreen()));
            },
            buttonName: "View More",
            textcolor: AppColors.kblue,
            textSize: 12.sp,
            buttonColor: Colors.grey[100]!)
      ],
    );
  }
}
