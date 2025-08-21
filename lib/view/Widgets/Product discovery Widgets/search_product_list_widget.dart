import 'dart:io';

import 'package:ezkrt/Models/product_listing_model.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/sized_boxes.dart';

class SearchProductListWidget extends StatelessWidget {
  final String imageString;
  final String title;
  final String price;
  final String reductionType;
  final String reduction;
  final String deliveryMessage;
  final bool hasdiscount;
  final bool isWishlist;
  final Widget carousalSlider;
  final Widget dotsIndicator;
  final String discountprice;
  final Function() favoriteOnTap;
  final OmaDiscount? omaDiscount;
  final Function() unfavoriteOnTap;
  final Function() addToCartOnTap;
  final Function() productOnTap;

  const SearchProductListWidget({
    super.key,
    required this.title,
    required this.price,
    required this.reductionType,
    required this.reduction,
    required this.imageString,
    required this.omaDiscount,
    required this.deliveryMessage,
    required this.isWishlist,
    required this.favoriteOnTap,
    required this.unfavoriteOnTap,
    required this.addToCartOnTap,
    required this.productOnTap,
    required this.hasdiscount,
    required this.discountprice,
    required this.carousalSlider,
    required this.dotsIndicator,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: AppColors.kTransparent,
      highlightColor: AppColors.kTransparent,
      onTap: productOnTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 15.h,
            width: 25.w,
            child: Column(
              children: [carousalSlider, dotsIndicator],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 50.w,
                child: Text(
                  title,
                  maxLines: 2,
                  style: TextStyle(
                    color: AppColors.kgrey77,
                    fontSize: 10.sp,
                    fontFamily: 'Calibri',
                  ),
                ),
              ),
              size1,
              omaDiscount!.productPrice != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              omaDiscount!.productPrice.toString(),
                              style: TextStyle(
                                  fontSize: 8.sp,
                                  color: AppColors.kgrey77,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Calibri',
                                  decoration: TextDecoration.lineThrough),
                              textHeightBehavior: const TextHeightBehavior(
                                  applyHeightToFirstAscent: false,
                                  applyHeightToLastDescent: false),
                            ),
                            SizedBox(
                              width: 3.w,
                            ),
                            Text(
                              omaDiscount!.discountPrice.toString(),
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.kgrey77,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Calibri',
                              ),
                              textHeightBehavior: const TextHeightBehavior(
                                  applyHeightToFirstAscent: false,
                                  applyHeightToLastDescent: false),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              "${omaDiscount!.couponValue} OFF",
                              style: TextStyle(
                                fontSize: 8.sp,
                                color: AppColors.kgrey77,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Calibri',
                              ),
                            ),
                            Text(
                              ' | ',
                              style: TextStyle(
                                fontSize: 8.sp,
                                color: AppColors.kgrey77,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Calibri',
                              ),
                            ),
                            Container(
                              padding: Platform.isAndroid
                                  ? const EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 2)
                                  : const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2), // Adjust padding as needed
                              decoration: BoxDecoration(
                                color: Color(
                                  AppColors.getColorFromHex(
                                      omaDiscount!.bgColorCode.toString()),
                                ),
                                borderRadius: BorderRadius.circular(
                                    5), // Adjust the radius for roundness
                              ),
                              child: Text(
                                'Code: ${omaDiscount!.couponCode.toString()}',
                                style: TextStyle(
                                  // backgroundColor: Color(
                                  //   AppColors.getColorFromHex(
                                  //       omaDiscount!.bgColorCode.toString()),
                                  // ),
                                  fontSize: 8.sp,
                                  color: Color(
                                    AppColors.getColorFromHex(
                                        omaDiscount!.textColorCode.toString()),
                                  ),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Calibri',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hasdiscount ? discountprice : price,
                          style: TextStyle(
                            fontSize: 8.sp,
                            color: AppColors.kgrey77,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Calibri',
                          ),
                        ),
                        hasdiscount
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    price,
                                    style: TextStyle(
                                        fontSize: 8.sp,
                                        color: AppColors.kgrey77,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Calibri',
                                        decoration: TextDecoration.lineThrough),
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Text(
                                    reductionType == "amount"
                                        ? "AED $reduction OFF"
                                        : "$reduction % OFF",
                                    style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kred,
                                      fontSize: 8.sp,
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox(),
                      ],
                    ),
              deliveryMessage == ""
                  ? const SizedBox()
                  : Row(
                      children: [
                        Image.asset(
                            height: 2.h,
                            width: 4.w,
                            'assets/iconsuo/thunder_icon.png'),
                        Text(
                          deliveryMessage,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 7.sp,
                            fontFamily: 'Calibri',
                            color: AppColors.kyellow,
                          ),
                        ),
                      ],
                    ),
            ],
          ),
          Column(
            children: [
              Row(
                children: [
                  isWishlist
                      ? InkWell(
                          splashColor: Colors.transparent,
                          onTap: unfavoriteOnTap,
                          child: Icon(
                            Icons.favorite,
                            color: AppColors.kred.withOpacity(0.9),
                            size: 17.sp,
                          ))
                      : InkWell(
                          splashColor: Colors.transparent,
                          onTap: favoriteOnTap,
                          child: Icon(
                            Icons.favorite_border,
                            color: AppColors.kgrey77,
                            size: 17.sp,
                          )),
                  Icon(
                    Icons.share,
                    size: 17.sp,
                    color: AppColors.kgrey77,
                  ),
                ],
              ),
              SizedBox(
                height: 7.h,
              ),
              InkWell(
                splashColor: AppColors.kTransparent,
                onTap: addToCartOnTap,
                child: CircleAvatar(
                  backgroundColor: AppColors.kred,
                  radius: 2.h,
                  child: Icon(
                    Icons.add,
                    color: AppColors.kwhite,
                    size: 2.h,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
