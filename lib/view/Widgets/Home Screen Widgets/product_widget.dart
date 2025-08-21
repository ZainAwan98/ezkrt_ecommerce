/*
 * File: product_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:ezkrt/Models/product_listing_model.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/app_colors.dart';

class ProductWidget extends StatefulWidget {
  final String? imageString;
  final String? title;
  final String? price;
  final String? discountPrice;
  final String? discount;
  final bool hasDiscount;
  final OmaDiscount? omaDiscount;
  final Widget carouselSlider;
  final Widget dotsIndicator;
  final String? dileveryMessage;
  final Function()? ontap;

  final String discountType;
  // bool sameDayDeleivery = false;

  const ProductWidget({
    super.key,
    required this.title,
    required this.price,
    required this.omaDiscount,
    required this.ontap,
    required this.discountType,
    required this.imageString,
    required this.discountPrice,
    required this.discount,
    this.dileveryMessage,
    required this.hasDiscount,
    required this.carouselSlider,
    required this.dotsIndicator,
  });

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 2.w, bottom: 0),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.kgrey.withOpacity(0.05),
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        child: InkWell(
          splashColor: AppColors.kTransparent,
          onTap: widget.ontap,
          child: SizedBox(
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    widget.carouselSlider,
                    SizedBox(width: 35.w, child: widget.dotsIndicator),
                    size2,
                    SizedBox(
                      width: 35.w,
                      child: Text(
                        "${widget.title}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: TextStyle(
                          color: AppColors.kgrey77,
                          fontSize: 12.sp,
                          fontFamily: 'Calibri',
                        ),
                      ),
                    ),
                    widget.omaDiscount!.productPrice != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    widget.omaDiscount!.productPrice.toString(),
                                    style: TextStyle(
                                        fontSize:
                                            Platform.isAndroid ? 7.sp : 6.sp,
                                        color: AppColors.kgrey77,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Calibri',
                                        decoration: TextDecoration.lineThrough),
                                    textHeightBehavior:
                                        const TextHeightBehavior(
                                            applyHeightToFirstAscent: false,
                                            applyHeightToLastDescent: false),
                                  ),
                                  SizedBox(
                                    width: 3.w,
                                  ),
                                  Text(
                                    widget.omaDiscount!.discountPrice
                                        .toString(),
                                    style: TextStyle(
                                      fontSize:
                                          Platform.isAndroid ? 8.sp : 8.sp,
                                      color: AppColors.kgrey77,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Calibri',
                                    ),
                                    textHeightBehavior:
                                        const TextHeightBehavior(
                                            applyHeightToFirstAscent: false,
                                            applyHeightToLastDescent: false),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    "${widget.omaDiscount!.couponValue} OFF",
                                    style: TextStyle(
                                      fontSize:
                                          Platform.isAndroid ? 7.sp : 6.sp,
                                      color: AppColors.kgrey77,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Calibri',
                                    ),
                                  ),
                                  Text(
                                    ' | ',
                                    style: TextStyle(
                                      fontSize:
                                          Platform.isAndroid ? 7.sp : 6.sp,
                                      color: AppColors.kgrey77,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Calibri',
                                    ),
                                  ),
                                  Container(
                                    constraints: BoxConstraints(
                                      minWidth: 5.w,
                                    ),
                                    alignment: Alignment.center,
                                    padding: Platform.isAndroid
                                        ? EdgeInsets.only(
                                            left: 2.w,
                                            right: 2.w,
                                            top: 2,
                                          )
                                        : const EdgeInsets.only(
                                            left: 3, right: 3
                                            // top: 2,
                                            ), // Adjust padding as needed
                                    decoration: BoxDecoration(
                                      color: Color(
                                        AppColors.getColorFromHex(widget
                                            .omaDiscount!.bgColorCode
                                            .toString()),
                                      ),
                                      borderRadius: BorderRadius.circular(
                                          4), // Adjust the radius for roundness
                                    ),
                                    child: Text(
                                      'Code: ${widget.omaDiscount!.couponCode.toString()}',
                                      maxLines: 1,
                                      style: TextStyle(
                                        backgroundColor: Color(
                                          AppColors.getColorFromHex(widget
                                              .omaDiscount!.bgColorCode
                                              .toString()),
                                        ),
                                        fontSize:
                                            Platform.isAndroid ? 7.sp : 6.sp,
                                        color: Color(
                                          AppColors.getColorFromHex(widget
                                              .omaDiscount!.textColorCode
                                              .toString()),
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
                              widget.hasDiscount
                                  ? SizedBox(
                                      child: Text(
                                        widget.price.toString(),
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                          color: AppColors.kgrey77,
                                          fontSize: 8.sp,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Calibri',
                                        ),
                                      ),
                                    )
                                  : Text(
                                      widget.discountPrice.toString(),
                                      style: TextStyle(
                                        fontSize: 8.sp,
                                        color: AppColors.kgrey77,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Calibri',
                                      ),
                                    ),
                              widget.hasDiscount == false
                                  ? const SizedBox()
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${widget.discountPrice}",
                                          style: TextStyle(
                                            fontFamily: 'Calibri',
                                            color: AppColors.kgrey77,
                                            decorationColor: AppColors.kgrey77,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 8.sp,
                                            decoration: widget.hasDiscount
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                          ),
                                          textHeightBehavior:
                                              const TextHeightBehavior(
                                                  applyHeightToFirstAscent:
                                                      false,
                                                  applyHeightToLastDescent:
                                                      false),
                                        ),
                                        SizedBox(
                                          width: 2.w,
                                        ),
                                        // const Spacer(),
                                        widget.hasDiscount
                                            ? Text(
                                                widget.discountType ==
                                                            "ReductionType.AMOUNT" ||
                                                        widget.discountType ==
                                                            "amount"
                                                    ? "AED ${widget.discount} OFF"
                                                    : "${widget.discount}% OFF",
                                                style: TextStyle(
                                                  fontFamily: 'Calibri',
                                                  fontSize: 7.sp,
                                                  color: AppColors.kred,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textHeightBehavior:
                                                    const TextHeightBehavior(
                                                        applyHeightToFirstAscent:
                                                            false,
                                                        applyHeightToLastDescent:
                                                            false),
                                              )
                                            : const SizedBox()
                                      ],
                                    ),
                            ],
                          ),
                    widget.dileveryMessage != ""
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                'assets/iconsuo/thunder_icon.png',
                                height: 2.h,

                                // width: 5.w,
                              ),
                              SizedBox(
                                width: 30.w,
                                child: Text(
                                  widget.dileveryMessage.toString(),
                                  maxLines: 2,
                                  style: TextStyle(
                                    color: AppColors.kyellow,
                                    fontSize: 8.sp,
                                    fontFamily: 'Calibri',
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
