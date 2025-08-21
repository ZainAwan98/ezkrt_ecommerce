/*
 * File: product_reviews_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';

class ProductReviewsScreen extends StatefulWidget {
  const ProductReviewsScreen({super.key});

  @override
  State<ProductReviewsScreen> createState() => _ProductReviewsScreenState();
}

class _ProductReviewsScreenState extends State<ProductReviewsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          size3,
          Padding(
            padding: padding5,
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back,
                    size: 5.h,
                  ),
                ),
                size5,
                Image.asset(
                  "assets/icons/ezkrt_logo.png",
                  height: 7.h,
                ),
              ],
            ),
          ),
          Padding(
            padding: padding5,
            child: Row(
              children: [
                Image.asset(
                  "assets/iconsuo/tv2.png",
                  height: 15.h,
                  width: 20.w,
                ),
                size2,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sold by eZkrt UAE",
                      style: sans12light,
                    ),
                    size1,
                    SizedBox(
                      width: 50.w,
                      child: Text(
                        "JVC 32 Inch Full HD Smart TV Android Google Play, Netflix, YouTube & WiFi Color Black 1 Y Warranty",
                        maxLines: 3,
                        style: sans12light,
                      ),
                    ),
                  ],
                ),
                const Divider(),
              ],
            ),
          ),
          Padding(
            padding: padding5,
            child: Text(
              "User Reviews",
              style: sans10.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: padding5,
            child: Row(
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
          ),
          Padding(
            padding: padding5,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RatingBarRow(
                  rating: 5,
                ),
                RatingBarRow(
                  rating: 4,
                ),
                RatingBarRow(
                  rating: 3,
                ),
                RatingBarRow(
                  rating: 2,
                ),
                RatingBarRow(
                  rating: 1,
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: padding5,
            child: Text(
              "There are 100 customer reviews and 21 Customer Rating",
              style: sans9,
            ),
          ),
          size2,
          Padding(
            padding: padding5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.kblue,
                      borderRadius: BorderRadius.circular(0.5.h)),
                  height: 5.h,
                  width: 18.w,
                  child: Text(
                    "All",
                    style: sans11.copyWith(
                        fontWeight: FontWeight.bold, color: AppColors.kwhite),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(0.5.h)),
                  height: 5.h,
                  width: 18.w,
                  child: Text(
                    "English",
                    style: sans11.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(0.5.h)),
                  height: 5.h,
                  width: 18.w,
                  child: Text(
                    "Arabic",
                    style: sans11.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // filterBottonSheet(context);
                  },
                  child: Icon(
                    Icons.sort,
                    size: 12.sp,
                  ),
                ),
                Text(
                  "Sort",
                  style: sans11,
                )
              ],
            ),
          ),
          size1,
          for (int i = 0; i < 8; i++)
            Column(
              children: [
                Padding(
                  padding: padding5,
                  child: Row(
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
                              size: 10.sp,
                              Icons.star,
                              color: Colors.amber,
                            ),
                            onRatingUpdate: (rating) {},
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Verified Purchased",
                            style: sans10,
                          ),
                          Text(
                            "1 Day Ago",
                            style: sans8,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(),
              ],
            ),
        ]),
      )),
    );
  }
}

class RatingBarRow extends StatelessWidget {
  final int rating;
  const RatingBarRow({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "${rating.toString()}  ",
          style: sans14.copyWith(
              color: AppColors.korange, fontWeight: FontWeight.bold),
        ),
        RatingBarWidget(
          rating: rating,
          size: 3.h,
        ),
      ],
    );
  }
}

class RatingBarWidget extends StatelessWidget {
  final int rating;
  double size;

  RatingBarWidget({super.key, required this.rating, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: rating.toDouble(),
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemSize: size,
      itemBuilder: (context, _) => Icon(
        size: 10.sp,
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: (rating) {},
    );
  }
}
