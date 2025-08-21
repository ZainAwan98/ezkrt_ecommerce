import 'dart:io';

import 'package:ezkrt/Models/product_listing_model.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Utils/sized_boxes.dart';

@immutable
// ignore: must_be_immutable
class SearchProductGridWidget extends StatefulWidget {
  final String imageString;
  final Border border;
  final String title;
  final String price;
  final String discount;
  final String discountType;
  final String reduction;
  final bool hasdiscount;
  final bool isWishlist;
  final bool onsale;
  final Widget caroselSlider;
  final Widget dotsIndicator;
  final String deliveryMessage;
  Function()? favouriteOnTap;
  Function()? unfavouriteOnTap;
  Function()? productOnTap;
  final Function()? shareOnTap;
  Function()? addtoCartOntap;
  final OmaDiscount? omaDiscount;

  SearchProductGridWidget(
      {super.key,
      required this.title,
      required this.price,
      required this.discountType,
      required this.reduction,
      required this.onsale,
      required this.imageString,
      required this.deliveryMessage,
      required this.isWishlist,
      required this.omaDiscount,
      this.favouriteOnTap,
      this.unfavouriteOnTap,
      this.addtoCartOntap,
      required this.shareOnTap,
      this.productOnTap,
      required this.border,
      required this.hasdiscount,
      required this.discount,
      required this.caroselSlider,
      required this.dotsIndicator});

  @override
  State<SearchProductGridWidget> createState() =>
      _SearchProductGridWidgetState();
}

class _SearchProductGridWidgetState extends State<SearchProductGridWidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.productOnTap,
      child: Container(
        width: 45.w,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: widget.border,
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                size1,
                Row(
                  children: [
                    widget.isWishlist
                        ? InkWell(
                            onTap: widget.unfavouriteOnTap,
                            child: Icon(
                              Icons.favorite,
                              color: AppColors.kred.withOpacity(0.9),
                              size: 3.h,
                            ),
                          )
                        : InkWell(
                            onTap: widget.favouriteOnTap,
                            child: Icon(
                              Icons.favorite_border,
                              color: AppColors.kgrey77.withOpacity(0.9),
                              size: 3.h,
                            ),
                          ),
                    InkWell(
                      onTap: widget.shareOnTap,
                      child: Icon(
                        Icons.share_outlined,
                        color: AppColors.kgrey77.withOpacity(0.9),
                        size: 3.h,
                      ),
                    ),
                    const Spacer(),
                    widget.onsale
                        ? Padding(
                            padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
                            child: Image.asset(
                              'assets/iconsuo/sale_tag.png',
                              height:
                                  MediaQuery.of(context).size.height * 0.020,
                            ),
                          )
                        : const SizedBox(),
                    SizedBox(
                      width: 5.9.w,
                    ),
                  ],
                ),
                size1,
                widget.caroselSlider,
                Center(child: widget.dotsIndicator),
                Platform.isIOS
                    ? SizedBox(
                        height: 0.5.h,
                      )
                    : size1,
                SizedBox(
                  width: 40.w,
                  child: Text(
                    widget.title,
                    maxLines: 2,
                    style: TextStyle(fontSize: 9.sp),
                  ),
                ),
                widget.omaDiscount!.productPrice != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.omaDiscount!.productPrice.toString(),
                                style: TextStyle(
                                    fontSize: 7.sp,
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
                                widget.omaDiscount!.discountPrice.toString(),
                                style: TextStyle(
                                  fontSize: 9.sp,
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
                                "${widget.omaDiscount!.couponValue} OFF",
                                style: TextStyle(
                                  fontSize: 7.sp,
                                  color: AppColors.kgrey77,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Calibri',
                                ),
                              ),
                              Text(
                                ' | ',
                                style: TextStyle(
                                  fontSize: 7.sp,
                                  color: AppColors.kgrey77,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Calibri',
                                ),
                              ),
                              Container(
                                constraints: BoxConstraints(
                                  minWidth: 10,
                                  maxWidth: 18.5.w,
                                ),
                                padding: Platform.isAndroid
                                    ? const EdgeInsets.only(
                                        top: 3, bottom: 1, left: 3, right: 3)
                                    : const EdgeInsets.only(
                                        left: 3,
                                        right: 3), // Adjust padding as needed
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
                                    fontSize: Platform.isAndroid ? 7.sp : 6.sp,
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
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              widget.hasdiscount
                                  ? RichText(
                                      text: TextSpan(
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: widget.price,
                                            style: TextStyle(
                                                fontSize: 8.sp,
                                                color: AppColors.kgrey77,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Calibri',
                                                decoration:
                                                    TextDecoration.lineThrough),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Container(),
                              const Spacer(),
                              !widget.hasdiscount
                                  ? const SizedBox()
                                  : Padding(
                                      padding: EdgeInsets.only(left: 0.5.w),
                                      child: Row(
                                        children: [
                                          widget.hasdiscount
                                              ? SizedBox(
                                                  width: 18.w,
                                                  child: Text(
                                                    widget.discountType ==
                                                            "amount"
                                                        ? "AED ${double.parse(widget.reduction).floor()} OFF"
                                                        : "${double.parse(widget.reduction).floor()}% OFF",
                                                    style: TextStyle(
                                                      fontFamily: 'Calibri',
                                                      fontSize: 8.sp,
                                                      color: AppColors.kred,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                )
                                              : const SizedBox()
                                        ],
                                      ),
                                    ),
                            ],
                          ),
                          Platform.isIOS
                              ? const SizedBox()
                              : SizedBox(
                                  height: 0.5.h,
                                ),
                          Row(
                            children: [
                              Text(
                                "",
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontFamily: 'Calibri',
                                ),
                              ),
                              Text(
                                widget.discount,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: Platform.isIOS ? 9.sp : 9.sp,
                                  fontFamily: 'Calibri',
                                  color: AppColors.kgrey77,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                SizedBox(
                  height: 0.7.h,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    widget.deliveryMessage == ''
                        ? const SizedBox()
                        : Image.asset(
                            height: 2.h,
                            width: 4.w,
                            'assets/iconsuo/thunder_icon.png'),
                    SizedBox(
                      // height: 3.h,
                      width: 30.w,
                      child: Text(
                        widget.deliveryMessage,
                        maxLines: 2,
                        style: TextStyle(
                          fontSize: 7.sp,
                          fontFamily: 'Calibri',
                          color: AppColors.kyellow,
                        ),
                      ),
                    ),
                    Platform.isIOS ? const SizedBox() : size1,
                    const Spacer(),
                    InkWell(
                      onTap: widget.addtoCartOntap,
                      child: CircleAvatar(
                        backgroundColor: AppColors.kred,
                        radius: 1.2.h,
                        child: Icon(
                          Icons.add,
                          color: AppColors.kwhite,
                          size: 2.h,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            // Positioned(
            //   bottom: widget.omaDiscount == null ? 2.h : 0.8.h,
            //   right: 3.w,
            //   child: InkWell(
            //     onTap: widget.addtoCartOntap,
            //     child: CircleAvatar(
            //       backgroundColor: AppColors.kred,
            //       radius: 1.2.h,
            //       child: Icon(
            //         Icons.add,
            //         color: AppColors.kwhite,
            //         size: 2.h,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
