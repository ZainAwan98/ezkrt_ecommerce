import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Models/update_order_status_model.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/view/screens/order_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/internet_connection_manager.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import '../presistent Bottom Nav/nav_bar.dart';

class OrderUpdateStatusScreen extends StatefulWidget {
  final UpdateOrderStatusModel updateOrderStatusModel;

  const OrderUpdateStatusScreen({
    super.key,
    required this.updateOrderStatusModel,
  });

  @override
  State<OrderUpdateStatusScreen> createState() =>
      _OrderUpdateStatusScreenState();
}

class _OrderUpdateStatusScreenState extends State<OrderUpdateStatusScreen> {
  final tabController = persistentTabControllerSingleton.controller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kwhite,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ConnectivityManager(
                                child: BootomNaviBar(
                                  cameFromSplash: true,
                                ),
                              ),
                            ),
                            (route) => false);
                        tabController.jumpToTab(0);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: 1.h),
                        child: Icon(
                          Icons.arrow_back,
                          size: 5.h,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5.w,
                    ),
                    Image.asset(
                      "assets/icons/ezkrt_logo.png",
                      height: 7.h,
                    )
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
                'Order Placed!',
                style: TextStyle(
                    fontFamily: 'Calibri',
                    color: const Color.fromARGB(255, 29, 160, 18),
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: const Text(
                  'Your order has been received and you will be\nupdated soon',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontFamily: 'Calibri',
                  ),
                ),
              ),
              Image.asset(
                "assets/icons/22.png",
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.h),
                child: Text(
                  '''Thank you for shopping with us!''',
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      color: Colors.green,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold),
                ),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "An email has been sent to the registered",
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
              size1,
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
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Order Reference",
                                    style: sans12bold,
                                  ),
                                  Text(
                                    widget.updateOrderStatusModel.data
                                            ?.orderDetail?.reference
                                            .toString() ??
                                        "00",
                                    style: sans12light,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Date",
                                    style: sans12bold,
                                  ),
                                  SizedBox(
                                    width: 35.w,
                                    child: Text(
                                      DateFormat('dd-MM-yyyy').format(
                                        widget.updateOrderStatusModel.data!
                                            .orderDetail!.dateAdd!,
                                      ),
                                      style: sans12light,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          size2,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Payment",
                                    style: sans12bold,
                                  ),
                                  Text(
                                    widget.updateOrderStatusModel.data
                                            ?.orderDetail?.payment ??
                                        "0",
                                    style: sans12light,
                                  ),
                                ],
                              ),
                              Column(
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
                                        widget.updateOrderStatusModel.data!
                                            .orderDetail!.dateAdd!,
                                      ),
                                      style: sans12light,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          size2,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Shipping Address",
                                    style: sans12bold,
                                  ),
                                  SizedBox(
                                    width: 50.w,
                                    child: Text(
                                      "${widget.updateOrderStatusModel.data!.orderDetail!.deliveryAddress!.address1} ${widget.updateOrderStatusModel.data!.orderDetail!.deliveryAddress!.region} ${widget.updateOrderStatusModel.data!.orderDetail!.deliveryAddress!.state}",
                                      style: sans12light,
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
                child: Text(
                  "Your Shopping Cart",
                  style: sans12bold.copyWith(color: AppColors.kgrey77),
                ),
              ),
              size1,
              for (int p = 0;
                  p <
                      widget.updateOrderStatusModel.data!.orderDetail!
                          .productList!.length;
                  p++)
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    size2,
                    Padding(
                      padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 0.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          size1,
                          SizedBox(
                            width: 20.w,
                            child: CachedNetworkImage(
                              imageUrl: widget.updateOrderStatusModel.data!
                                  .orderDetail!.productList![p].coverImageUrl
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
                                  widget.updateOrderStatusModel.data!
                                      .orderDetail!.productList![p].name
                                      .toString(),
                                  style: sans12light,
                                  maxLines: 2,
                                ),
                              ),
                              size1,
                              SizedBox(
                                width: 55.w,
                                child: Text(
                                  widget.updateOrderStatusModel.data!
                                      .orderDetail!.productList![p].price
                                      .toString(),
                                  style: sans12bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    size1,
                    Padding(
                      padding: padding5,
                      child: Row(
                        children: [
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
                              widget.updateOrderStatusModel.data!.orderDetail!
                                  .totals!.subTotal
                                  .toString(),
                              style: sans12bold,
                            ),
                          ),
                          ListTile(
                            title: Text(
                              "Shipping & Handling Cost",
                              style: sans10light,
                            ),
                            trailing: Text(
                              widget.updateOrderStatusModel.data!.orderDetail!
                                  .totals!.shipping
                                  .toString(),
                              style: sans12bold,
                            ),
                          ),
                          ListTile(
                            title: Text("Coupon Applied",
                                style: sans12bold.copyWith(
                                  color: AppColors.kred,
                                )),
                            trailing: Text(
                                widget.updateOrderStatusModel.data!.orderDetail!
                                    .totals!.discountedPrice
                                    .toString(),
                                style: sans12bold.copyWith(
                                  color: AppColors.kred,
                                )),
                          ),
                          const Divider(),
                          ListTile(
                            title: Text(
                              "Total",
                              style: sans10light,
                            ),
                            trailing: Text(
                              widget.updateOrderStatusModel.data!.orderDetail!
                                  .totals!.total
                                  .toString(),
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
                              .updateOrderStatusModel.data!.orderDetail!.idOrder
                              .toString(),
                        ));
                  },
                  title: "TRACK YOUR ORDER",
                  color: AppColors.kgreen),
              size3,
            ],
          ),
        ),
      ),
    );
  }
}
