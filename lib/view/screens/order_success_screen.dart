/*
 * File: order_success_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Models/order_create_model.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/order_detail_screen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class OrderSuccessScreen extends StatefulWidget {
  final OrderCreateModel orderCreateModel;

  const OrderSuccessScreen({
    super.key,
    required this.orderCreateModel,
  });

  @override
  State<OrderSuccessScreen> createState() => _OrderSuccessScreenState();
}

class _OrderSuccessScreenState extends State<OrderSuccessScreen> {
  final TextEditingController _quantityController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // InkWell(
                //   onTap: () {},
                //   child: Padding(
                //     padding: EdgeInsets.only(top: 1.h),
                //     child: Icon(
                //       Icons.arrow_back,
                //       size: 5.h,
                //     ),
                //   ),
                // ),
                SizedBox(
                  width: 5.w,
                ),
                Image.asset(
                  "assets/icons/ezkrt_logo.png",
                  height: 7.h,
                ),
              ],
            ),
          ),
          size2,

          /* -------------------------------------------------------------------------- */

          /*                                    TITLE                                   */

          /* -------------------------------------------------------------------------- */

          Container(
            alignment: Alignment.center,
            color: AppColors.kprofileBackgroundColor,
            width: 100.w,
            height: 5.h,
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w, top: 0.5.h),
                  child: Text(
                    "Order Confirmation".toUpperCase(),
                    style: sans12bold,
                  ),
                ),
              ],
            ),
          ),
          size3,
          Image.asset(
            "assets/icons/tick.png",
          ),
          size1,
          Text(
            'ORDER PLACED!',
            style: TextStyle(
                fontFamily: 'Calibri',
                color: const Color.fromARGB(255, 29, 160, 18),
                fontWeight: FontWeight.bold,
                fontSize: 20.sp),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              'Your order has been received and you will be\nupdated soon',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: 'Calibri', color: Colors.grey, fontSize: 9.sp),
            ),
          ),
          Image.asset(
            "assets/icons/22.png",
            width: 70.w,
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h),
            child: Text(
              '''Thank you for shopping with us!'''.toUpperCase(),
              style: TextStyle(
                  fontFamily: 'Calibri',
                  color: Colors.green,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold),
            ),
          ),

          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              children: [
                TextSpan(
                  text: "An email has been sent to your registered email",
                  style: TextStyle(
                    fontFamily: 'Calibri',
                    color: Colors.grey,
                    fontSize: 9.sp,
                  ),
                ),
                TextSpan(
                  text: '''\naddress with more details''',
                  style: TextStyle(
                    fontFamily: 'Calibri',
                    color: Colors.grey,
                    fontSize: 9.sp,
                  ),
                ),
              ],
            ),
          ),
          size3,
          Container(
            alignment: Alignment.center,
            color: AppColors.kprofileBackgroundColor,
            width: 100.w,
            height: 1.h,
          ),
          size1,

          // const OrderDetailScreen(orderId: 'orderId')
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Order Reference",
                                style: sans12bold,
                              ),
                              Text(
                                widget.orderCreateModel.data?.orderDetail
                                        ?.reference
                                        .toString() ??
                                    "00",
                                style: sans10light,
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(0, 0, 5.w, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Date",
                                  style: sans12bold,
                                ),
                                SizedBox(
                                  width: 35.w,
                                  child: Text(
                                    // "Date Time Format Not correct",
                                    // )
                                    DateFormat('dd-MM-yyyy').format(
                                      DateTime.parse(
                                        widget.orderCreateModel.data!
                                            .orderDetail!.dateAdd
                                            .toString(),
                                      ),
                                    ),
                                    style: sans10light,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      size2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Payment Method",
                                style: sans12bold,
                              ),
                              Text(
                                widget.orderCreateModel.data?.orderDetail
                                        ?.payment ??
                                    "0",
                                style: sans10light,
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(0, 0, 5.w, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Time",
                                  style: sans12bold,
                                ),
                                SizedBox(
                                  width: 35.w,
                                  child: Text(
                                    DateFormat('h:mm a').format(
                                      DateTime.parse(
                                        widget.orderCreateModel.data!
                                            .orderDetail!.dateAdd
                                            .toString(),
                                      ),
                                    ),
                                    style: sans10light,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      size2,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Shipping Address",
                                style: sans12bold,
                              ),
                              SizedBox(
                                width: 45.w,
                                child: Text(
                                  "${widget.orderCreateModel.data!.orderDetail!.deliveryAddress!.address1} ${widget.orderCreateModel.data!.orderDetail!.deliveryAddress!.region} ${widget.orderCreateModel.data!.orderDetail!.deliveryAddress!.state}",
                                  style: sans10light,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Shipping Method",
                                style: sans12bold,
                              ),
                              SizedBox(
                                width: 40.w,
                                child: Text(
                                  "${widget.orderCreateModel.data!.orderDetail!.carrier.toString()} ",
                                  style: sans10light,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ]),
              ),
            ],
          ),
          size1,
          Container(
            alignment: Alignment.center,
            color: AppColors.kprofileBackgroundColor,
            width: 100.w,
            height: 1.h,
          ),

          size1,
          Padding(
            padding: padding5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Your Shopping Cart",
                  style: sans12bold.copyWith(color: AppColors.kgrey77),
                ),
              ],
            ),
          ),
          size1,
          for (int p = 0;
              p <
                  widget
                      .orderCreateModel.data!.orderDetail!.productList!.length;
              p++)
            InkWell(
              onTap: () {
                var body = {
                  'id_product': widget.orderCreateModel.data!.orderDetail!
                      .productList![p].productId
                      .toString(),
                  'id_customization': '',
                };
                pushScreen(
                  context,
                  screen: ProductDetailScreen(
                    productID: widget.orderCreateModel.data!.orderDetail!
                        .productList![p].productId
                        .toString(),
                    body: body,
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  size3,
                  Padding(
                    padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 0.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 20.w,
                          child: CachedNetworkImage(
                            imageUrl: widget.orderCreateModel.data!.orderDetail!
                                .productList![p].coverImageUrl
                                .toString(),
                            // height: 8.h,
                            fit: BoxFit.fill,
                            httpHeaders: ApiHeaders.apiHeaders,
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/icons/no_photo_available.jpeg",
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 2.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 60.w,
                              child: Text(
                                // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                widget.orderCreateModel.data!.orderDetail!
                                    .productList![p].name
                                    .toString(),
                                style: sans12light,
                                maxLines: 2,
                              ),
                            ),
                            size1,
                            SizedBox(
                              width: 55.w,
                              child: Text(
                                widget.orderCreateModel.data!.orderDetail!
                                    .productList![p].price
                                    .toString(),
                                style: sans12bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  size3,
                  Padding(
                    padding: EdgeInsets.fromLTRB(5.w, 0, 0, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 3.2.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.kgrey.withOpacity(0.3),
                            ),
                            borderRadius: BorderRadius.circular(5.0),
                            color: AppColors.kwhite,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 2.w),
                            child: IntrinsicWidth(
                              child: Row(
                                children: [
                                  Text(
                                    'Qty:',
                                    style: sans8.copyWith(
                                        color: AppColors.kgrey77),
                                  ),
                                  IntrinsicWidth(
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text(
                                        widget
                                            .orderCreateModel
                                            .data!
                                            .orderDetail!
                                            .productList![p]
                                            .productQuantity
                                            .toString(),
                                        style: sans8.copyWith(
                                            color: AppColors.kgrey77),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  size2,
                  Padding(
                    padding: padding5,
                    child: Row(
                      children: [
                        // DropdownButton(
                        //     onChanged: (s) {
                        //       setState(() {
                        //         selectedValue =
                        //             s!;
                        //       });
                        //     },
                        //     value: getstate
                        //         .getCartModel
                        //         .data!
                        //         .cartDetails!
                        //         .products![i]
                        //         .quantity
                        //         .toString(),
                        //     items: dropdownItems),
                        SizedBox(
                          width: 10.w,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: AppColors.kprofileBackgroundColor,
                    width: 100.w,
                    height: 1.h,
                  ),
                ],
              ),
            ),

          Container(
            color: AppColors.kprofileBackgroundColor,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Card(
                child: Column(children: [
                  Container(
                    color: AppColors.kwhite,
                    child: Column(children: [
                      ListTile(
                        title: Text(
                          "SubTotal",
                          style: sans10light,
                        ),
                        trailing: Text(
                          widget.orderCreateModel.data?.orderDetail?.totals!
                                  .subTotal
                                  .toString() ??
                              "0",
                          style: sans12bold,
                        ),
                      ),
                      ListTile(
                        title: Text(
                          "Shipping & Handling Cost",
                          style: sans10light,
                        ),
                        trailing: Text(
                          widget.orderCreateModel.data?.orderDetail?.totals!
                                  .shipping
                                  .toString() ??
                              "0",
                          style: sans12bold,
                        ),
                      ),
                      widget.orderCreateModel.data!.orderDetail!.totals!
                              .paymentFee!.isNotEmpty
                          ? ListTile(
                              title: Text(
                                widget.orderCreateModel.data!.orderDetail!
                                    .totals!.paymentFeeLabel
                                    .toString(),
                                style: sans10light,
                              ),
                              trailing: Text(
                                  widget.orderCreateModel.data!.orderDetail!
                                      .totals!.paymentFee
                                      .toString(),
                                  style: sans12bold),
                            )
                          : const SizedBox(),
                      ListTile(
                        title: Text("Coupon Applied",
                            style: sans12bold.copyWith(
                              color: AppColors.couponBlue,
                            )),
                        trailing: Text(
                            widget.orderCreateModel.data?.orderDetail!.totals!
                                    .discountedPrice
                                    .toString() ??
                                "0",
                            style: sans12bold.copyWith(
                              color: AppColors.couponBlue,
                            )),
                      ),
                      const Divider(),
                      ListTile(
                        title: Text(
                          "Total",
                          style: sans10light,
                        ),
                        trailing: Text(
                          widget.orderCreateModel.data?.orderDetail?.totals!
                                  .total
                                  .toString() ??
                              "0",
                          style: sans12bold,
                        ),
                      ),
                    ]),
                  )
                ]),
              ),
            ),
          ),
          size3,
          BlueRectangleButton2(
              ontap: () {
                nextScreen(
                    context,
                    OrderDetailScreen(
                      orderId: widget
                          .orderCreateModel.data!.orderDetail!.idOrder
                          .toString(),
                    ));
              },
              title: "TRACK YOUR ORDER",
              color: AppColors.kgreen),
          size3,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.headset_mic,
                size: 15.sp,
              ),
              SizedBox(
                width: 1.w,
              ),
              InkWell(
                onTap: () {
                  pushScreen(context,
                      screen: const FaqsScreen(), withNavBar: true);
                },
                child: Text(
                  " Need Help?",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      color: AppColors.kgrey77,
                      fontSize: 12.sp),
                ),
              ),
            ],
          ),
          size3,
        ],
      ),
    )));
  }
}
