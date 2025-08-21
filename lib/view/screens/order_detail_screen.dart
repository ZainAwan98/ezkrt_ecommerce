/*
 * File: order_detail_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/screens/all_return_requests.dart';
import 'package:ezkrt/view/screens/cancel_status_screen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:ezkrt/view/screens/return_items_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:list_timeline/custom_list_tracking.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
// import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Bloc/Order Bloc/order_bloc.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/controller_singelton.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import 'faqs_screen.dart';
import 'return_reason_screen.dart';

class OrderDetailScreen extends StatefulWidget {
  final String orderId;

  const OrderDetailScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  final controller = persistentTabControllerSingleton.controller;

  bool _isReOrderLoading = false;
  CartBloc? cartBloc;
  OrderBloc orderBloc = OrderBloc();
  TextEditingController qtyController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  static final _numberTextInputFormatter =
      FilteringTextInputFormatter.digitsOnly;
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;
  String idProduct = '';
  final List<String> _files = [];
  String selectedValue = 'Please Choose';
  final List<DropdownItem<Object>> _productsList = [];
  // final List<ValueItem> _productListNames = [];
  final List<DropdownItem<int>> _productListNames = [];

  _validateNumber(String input) {
    if (int.tryParse(input) == null || int.parse(input) > 8) {
    } else {
      qtyController.text = '1';
    }
  }

  List listExample = [
    "Order Placed",
    "Processing in Order",
    "Packed and ready for delievery",
    "Shipping in Progress",
    "Shipped ",
    "Delivered"
  ];

  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    orderBloc.add(
      FetchOrderDetail(widget.orderId),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        orderBloc.add(
          FetchOrderDetail(widget.orderId),
        );

        return Future.delayed(const Duration(milliseconds: 1), () {});
      },
      child: ScrollsToTop(
        onScrollsToTop: (event) {
          if (Platform.isIOS) {
            _scrollController.animateTo(
              0.0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
          return Future.value(true);
        },
        child: Scaffold(
          body: SafeArea(
              maintainBottomViewPadding: true,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    controller: _scrollController,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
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
                          size1,
                          CustomNameBar(title: "Order Details".toUpperCase()),
                          size1,
                          BlocConsumer<OrderBloc, OrderState>(
                            bloc: orderBloc,
                            listener: (context, state) {
                              if (state is CancelOrderSuccess) {
                                ShowSnackBar.showSnackBar(context,
                                    'Cancel request placed successfully');
                              } else if (state is CancelOrderError) {
                                ShowSnackBar.showSnackBar(
                                    context, 'Cancel request failed');
                                if (kDebugMode) {
                                  log("Error isssssssssss:${state.errorPhrase}");
                                }
                              } else if (state is ReOrderLoading) {
                                setState(() {
                                  _isReOrderLoading = true;
                                });
                              } else if (state is ReOrderSuccess) {
                                setState(() {
                                  _isReOrderLoading = false;
                                  cartBloc!.add(
                                    GetCartEvent('', context),
                                  );

                                  ShowSnackBar.showSnackBar(context,
                                      state.reOrderModel.message.toString());
                                  controller.jumpToTab(3);
                                });
                              } else if (state is ReOrderFailure) {
                                setState(() {
                                  _isReOrderLoading = false;
                                });
                                ShowSnackBar.showSnackBar(context,
                                    state.reOrderModel.message.toString());
                              } else if (state is OrderDetailSuccess) {
                                _productsList.clear();
                                _productListNames.clear();
                                for (var i = 0;
                                    i <
                                        state.orderDetailModel.data!
                                            .orderDetail!.productList!.length;
                                    i++) {
                                  _productsList.add(DropdownItem(
                                      label: state.orderDetailModel.data!
                                          .orderDetail!.productList![i].name!,
                                      value: state
                                          .orderDetailModel
                                          .data!
                                          .orderDetail!
                                          .productList![i]
                                          .productId!));
                                  // state.orderDetailModel.data!
                                  // .orderDetail!.productList![i]);
                                }

                                // for (var i = 0;
                                //     i <= _productsList.length - 1;
                                //     i++) {
                                //   if (_productsList[i]. != null) {
                                //     _productListNames.add(DropdownItem(
                                //         label: _productsList[i].name!,
                                //         value: _productsList[i].productId!));
                                //   }
                                // }
                              } else if (state
                                  is OrderConversationMessageLoading) {
                                setState(() {
                                  _isLoading = true;
                                });
                              } else if (state
                                  is OrderConversationMessageSuccess) {
                                setState(() {
                                  _isLoading = false;
                                  selectedValue = 'Please Choose';
                                  idProduct = '';
                                });
                                orderBloc.add(
                                  FetchOrderDetail(widget.orderId),
                                );
                                ShowSnackBar.showSnackBar(
                                    context, 'Message Sent Successfully');
                              } else if (state
                                  is OrderConversationMessageFailure) {
                                setState(() {
                                  _isLoading = false;
                                });
                                ShowSnackBar.showSnackBar(
                                    context, 'Error Sending Message');
                              }
                            },
                            buildWhen: (previous, current) {
                              if (current is ReOrderLoading ||
                                  current is ReOrderSuccess ||
                                  current is ReOrderFailure) {
                                return false;
                              } else {
                                return true;
                              }
                            },
                            builder: (context, state) {
                              if (state is OrderDetailSuccess) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: padding5,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                AppStrings().orderReference,
                                                style: sans12bold,
                                              ),
                                              Text(
                                                state.orderDetailModel.data!
                                                    .orderDetail!.reference
                                                    .toString(),
                                                style: sans12light,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                AppStrings().date,
                                                style: sans12bold,
                                              ),
                                              Text(
                                                DateFormat('dd-MM-yyyy').format(
                                                  DateTime.parse(
                                                    state.orderDetailModel.data!
                                                        .orderDetail!.dateAdd!
                                                        .toString(),
                                                  ),
                                                ),
                                                style: sans12light,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        AppStrings().deliveryDate,
                                        style: sans12bold,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        "${state.orderDetailModel.data!.orderDetail!.deliveryAddress!.address1} ${state.orderDetailModel.data!.orderDetail!.deliveryAddress!.city} ${state.orderDetailModel.data!.orderDetail!.deliveryAddress!.region} ${state.orderDetailModel.data!.orderDetail!.deliveryAddress!.state}",
                                        style: sans12light,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        AppStrings().mobileNumber,
                                        style: sans12bold,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        state
                                            .orderDetailModel
                                            .data!
                                            .orderDetail!
                                            .deliveryAddress!
                                            .phoneMobile
                                            .toString(),
                                        style: sans12light,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              AppStrings().orderStatus,
                                              style: sans12bold,
                                            ),
                                            const Spacer(),
                                            Text(
                                              state.orderDetailModel.data!
                                                  .orderDetail!.orderStatus
                                                  .toString(),
                                              style: sans12light.copyWith(
                                                  color: AppColors.kgreen),
                                            ),
                                          ]),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: CustomListTracking(
                                        // Sort the list based on dateAdd property in descending order
                                        listItem: state.orderDetailModel.data!
                                            .orderDetail!.history!
                                            .toList()
                                          ..sort((a, b) =>
                                              a.dateAdd!.compareTo(b.dateAdd!)),
                                        customTitleWidget: (e) {
                                          return Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: 50.w,
                                                child: Text(
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  e.statusName.toString(),
                                                  style: sans12light,
                                                ),
                                              ),
                                              Text(
                                                "${e.dateAdd!.day.toString()}-${e.dateAdd!.month.toString()}-${e.dateAdd!.year.toString()}",
                                                style: sans12light,
                                              ),
                                            ],
                                          );
                                        },
                                        colorCircleTimeline: (e) {
                                          return Color(
                                              AppColors.getColorFromHex(
                                                  e.color.toString()));
                                        },
                                        showLeftWidget: true,
                                      ),
                                    ),
                                    size1,
                                    Divider(
                                      thickness: 10.sp,
                                      color: AppColors.kprofileBackgroundColor,
                                    ),
                                    size2,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        AppStrings().products,
                                        style: sans12bold,
                                      ),
                                    ),
                                    for (int j = 0;
                                        j <
                                            state
                                                .orderDetailModel
                                                .data!
                                                .orderDetail!
                                                .productList!
                                                .length;
                                        j++)
                                      InkWell(
                                        onTap: () {
                                          var body = {
                                            'id_product': state
                                                .orderDetailModel
                                                .data!
                                                .orderDetail!
                                                .productList![j]
                                                .productId
                                                .toString(),
                                            'id_customization': '',
                                          };
                                          nextScreen(
                                            context,
                                            ProductDetailScreen(
                                              productID: state
                                                  .orderDetailModel
                                                  .data!
                                                  .orderDetail!
                                                  .productList![j]
                                                  .productId
                                                  .toString(),
                                              body: body,
                                            ),
                                          );
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              left: 5.w, right: 0, top: 1.h),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                height: 10.h,
                                                child: CachedNetworkImage(
                                                  imageUrl: state
                                                      .orderDetailModel
                                                      .data!
                                                      .orderDetail!
                                                      .productList![j]
                                                      .coverImageUrl
                                                      .toString(),
                                                  httpHeaders:
                                                      ApiHeaders.apiHeaders,
                                                  errorWidget:
                                                      ((context, url, error) {
                                                    return Image.asset(
                                                      "assets/icons/no_photo_available.jpeg",
                                                      height: 10.h,
                                                      width: 20.w,
                                                    );
                                                  }),
                                                ),
                                              ),
                                              size3,
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: 60.w,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(5),
                                                          decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .kgrey
                                                                  .withOpacity(
                                                                      0.1),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5)),
                                                          child: Text(
                                                            "Qty: ${state.orderDetailModel.data!.orderDetail!.productList![j].productQuantity.toString()}",
                                                            style: sans10light,
                                                          ),
                                                        ),
                                                        const Spacer(),
                                                        // SizedBox(
                                                        //   width: 15.w,
                                                        // ),
                                                      ],
                                                    ),
                                                  ),
                                                  size1,
                                                  SizedBox(
                                                    width: 60.w,
                                                    child: Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .productList![j]
                                                          .name
                                                          .toString(),
                                                      // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                                      style: sans12light,
                                                      maxLines: 2,
                                                    ),
                                                  ),
                                                  size1,
                                                  SizedBox(
                                                    width: 55.w,
                                                    child: Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .productList![j]
                                                          .price
                                                          .toString(),
                                                      style: sans12bold,
                                                    ),
                                                  ),
                                                  size1,
                                                  Row(
                                                    children: [
                                                      state
                                                                      .orderDetailModel
                                                                      .data!
                                                                      .orderDetail!
                                                                      .productList![
                                                                          j]
                                                                      .isCancelled ==
                                                                  false ||
                                                              state
                                                                      .orderDetailModel
                                                                      .data!
                                                                      .orderDetail!
                                                                      .productList![
                                                                          j]
                                                                      .canCancel ==
                                                                  false
                                                          ? SizedBox(
                                                              width: 29.w,
                                                            )
                                                          : Container(),
                                                      state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .productList![
                                                                      j]
                                                                  .isCancelled ==
                                                              true
                                                          ? Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              // padding:
                                                              //     EdgeInsets.fromLTRB(35.w, 0, 0, 0),
                                                              child: InkWell(
                                                                onTap: () {
                                                                  Navigator.push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                CancelRequestStatus(
                                                                          idOrder: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .idOrder
                                                                              .toString(),
                                                                          idProduct: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .productId
                                                                              .toString(),
                                                                          idAttribute: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .productAttributeId
                                                                              .toString(),
                                                                        ),
                                                                      )).then((_) {
                                                                    orderBloc.add(
                                                                        FetchOrderDetail(
                                                                            widget.orderId));
                                                                  });
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: 33.w,
                                                                  padding: EdgeInsets
                                                                      .fromLTRB(
                                                                          0.w,
                                                                          1.h,
                                                                          0.w,
                                                                          1.h),
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .kgreen,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5)),
                                                                  child: Center(
                                                                    child: Text(
                                                                      AppStrings()
                                                                          .viewCancelStatus,
                                                                      style: sans9.copyWith(
                                                                          color:
                                                                              AppColors.kwhite),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : Container(),
                                                      SizedBox(
                                                        width: 3.w,
                                                      ),
                                                      state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .productList![
                                                                      j]
                                                                  .canCancel ==
                                                              true
                                                          ? Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              // padding:
                                                              //     EdgeInsets.fromLTRB(35.w, 0, 0, 0),
                                                              child: InkWell(
                                                                onTap: () {
                                                                  Navigator.push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                ReturnItemScreen(
                                                                          navController:
                                                                              controller,
                                                                          imgUrl: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .coverImageUrl
                                                                              .toString(),
                                                                          title: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .name
                                                                              .toString(),
                                                                          orderId:
                                                                              widget.orderId,
                                                                          productId: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .productId
                                                                              .toString(),
                                                                          productIdAttribute: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .productAttributeId
                                                                              .toString(),
                                                                          quantity: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .productQuantity
                                                                              .toString(),
                                                                          idOrderDetails: state
                                                                              .orderDetailModel
                                                                              .data!
                                                                              .orderDetail!
                                                                              .productList![j]
                                                                              .idOrderDetail
                                                                              .toString(),
                                                                        ),
                                                                      )).then((_) {
                                                                    orderBloc.add(
                                                                        FetchOrderDetail(
                                                                            widget.orderId));
                                                                  });
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: 33.w,
                                                                  padding: EdgeInsets
                                                                      .fromLTRB(
                                                                          0.w,
                                                                          1.h,
                                                                          0.w,
                                                                          1.h),
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .kred,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              5)),
                                                                  child: Center(
                                                                    child: Text(
                                                                      "Cancel Item(s)",
                                                                      style: sans9.copyWith(
                                                                          color:
                                                                              AppColors.kwhite),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : Container(),
                                                    ],
                                                  ),
                                                  size1,
                                                  Row(
                                                    children: [
                                                      state
                                                                      .orderDetailModel
                                                                      .data!
                                                                      .orderDetail!
                                                                      .productList![
                                                                          j]
                                                                      .isReturned ==
                                                                  false ||
                                                              state
                                                                      .orderDetailModel
                                                                      .data!
                                                                      .orderDetail!
                                                                      .productList![
                                                                          j]
                                                                      .canReturn ==
                                                                  false
                                                          ? SizedBox(
                                                              width: 29.w,
                                                            )
                                                          : Container(),
                                                      state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .productList![
                                                                      j]
                                                                  .isReturned ==
                                                              true
                                                          ? Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              // EdgeInsets.fromLTRB(35.w, 0, 0, 0),
                                                              child: InkWell(
                                                                onTap: () {
                                                                  nextScreen(
                                                                    context,
                                                                    AllReturnRequests(
                                                                      isFromDetailScreen:
                                                                          true,
                                                                      idOrder: state
                                                                          .orderDetailModel
                                                                          .data!
                                                                          .orderDetail!
                                                                          .idOrder
                                                                          .toString(),
                                                                    ),
                                                                  );
                                                                },
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets
                                                                      .fromLTRB(
                                                                          2.w,
                                                                          1.h,
                                                                          2.w,
                                                                          1.h),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: AppColors
                                                                        .kgreen,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(5),
                                                                  ),
                                                                  child: Text(
                                                                    AppStrings()
                                                                        .viewReturnStatus,
                                                                    style: sans9
                                                                        .copyWith(
                                                                      color: AppColors
                                                                          .kwhite,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : Container(),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .productList![
                                                                      j]
                                                                  .canReturn ==
                                                              true
                                                          ? Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              // EdgeInsets.fromLTRB(35.w, 0, 0, 0),
                                                              child: InkWell(
                                                                onTap: () {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              OrderReturnReason(
                                                                        imgUrl: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .productList![j]
                                                                            .coverImageUrl
                                                                            .toString(),
                                                                        quantity: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .productList![j]
                                                                            .productQuantity
                                                                            .toString(),
                                                                        title: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .productList![j]
                                                                            .name
                                                                            .toString(),
                                                                        orderId: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .idOrder
                                                                            .toString(),
                                                                        idDetails: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .productList![j]
                                                                            .idOrderDetail
                                                                            .toString(),
                                                                        returnEligibleDate: state
                                                                            .orderDetailModel
                                                                            .data!
                                                                            .orderDetail!
                                                                            .productList![j]
                                                                            .returnEligibleDate
                                                                            .toString(),
                                                                      ),
                                                                    ),
                                                                  ).then((_) {
                                                                    orderBloc.add(
                                                                        FetchOrderDetail(
                                                                            widget.orderId));
                                                                  });
                                                                },
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets
                                                                      .fromLTRB(
                                                                          4.w,
                                                                          1.h,
                                                                          4.w,
                                                                          1.h),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color:
                                                                        AppColors
                                                                            .kred,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(5),
                                                                  ),
                                                                  child: Text(
                                                                    AppStrings()
                                                                        .requestReturn,
                                                                    style: sans9
                                                                        .copyWith(
                                                                            color:
                                                                                AppColors.kwhite),
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : Container(),
                                                    ],
                                                  ),
                                                  size1,
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    size3,
                                    Divider(
                                      thickness: 10.sp,
                                      color: AppColors.kprofileBackgroundColor,
                                    ),
                                    size2,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        AppStrings().carrier,
                                        style: sans12bold,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Material(
                                        surfaceTintColor:
                                            AppColors.kTransparent,
                                        elevation: 2,
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.klightgrey
                                                .withOpacity(0.7),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Padding(
                                            padding: padding5,
                                            child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  size1,
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        "assets/icons/order_detail.png",
                                                        height: 2.h,
                                                      ),
                                                      SizedBox(
                                                        width: 3.w,
                                                      ),
                                                      Text(
                                                        state
                                                            .orderDetailModel
                                                            .data!
                                                            .orderDetail!
                                                            .carrier
                                                            .toString(),
                                                        style: sans11,
                                                      )
                                                    ],
                                                  ),
                                                  size1,
                                                  Row(children: [
                                                    Image.asset(
                                                      "assets/icons/order_detail_1.png",
                                                      height: 2.h,
                                                    ),
                                                    SizedBox(
                                                      width: 3.w,
                                                    ),
                                                    Text(
                                                      "Shipping & Handling cost ",
                                                      style: sans11,
                                                    ),
                                                    const Spacer(),
                                                    Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .shipping!
                                                          .shippingCost
                                                          .toString(),
                                                      style: sans11,
                                                    )
                                                  ]),
                                                  size1,
                                                ]),
                                          ),
                                        ),
                                      ),
                                    ),
                                    size2,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        "Order Summary",
                                        style: sans12bold,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Material(
                                        shadowColor: AppColors.klightgrey,
                                        surfaceTintColor:
                                            AppColors.kTransparent,
                                        elevation: 2,
                                        borderRadius: BorderRadius.circular(10),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.klightgrey
                                                .withOpacity(0.7),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Padding(
                                            padding: padding5,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "SubTotal",
                                                      style: sans12light,
                                                    ),
                                                    Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .totals!
                                                          .subTotal
                                                          .toString(),
                                                      style: sans12bold,
                                                    ),
                                                  ],
                                                ),
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                        "Shipping & Handling cost",
                                                        style: sans12light),
                                                    Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .totals!
                                                          .shipping
                                                          .toString(),
                                                      style: sans12bold,
                                                    )
                                                  ],
                                                ),
                                                size1,
                                                state
                                                        .orderDetailModel
                                                        .data!
                                                        .orderDetail!
                                                        .totals!
                                                        .paymentFee!
                                                        .isNotEmpty
                                                    ? Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                              state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .totals!
                                                                  .paymentFeeLabel
                                                                  .toString(),
                                                              style:
                                                                  sans12light),
                                                          Text(
                                                            state
                                                                .orderDetailModel
                                                                .data!
                                                                .orderDetail!
                                                                .totals!
                                                                .paymentFee
                                                                .toString(),
                                                            style: sans12bold,
                                                          )
                                                        ],
                                                      )
                                                    : const SizedBox(),
                                                state
                                                        .orderDetailModel
                                                        .data!
                                                        .orderDetail!
                                                        .totals!
                                                        .paymentFee!
                                                        .isNotEmpty
                                                    ? size1
                                                    : const SizedBox(),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text("Discount",
                                                        style: sans12light),
                                                    Text(
                                                      state
                                                          .orderDetailModel
                                                          .data!
                                                          .orderDetail!
                                                          .totals!
                                                          .discountedPrice
                                                          .toString(),
                                                      style: sans12bold,
                                                    )
                                                  ],
                                                ),
                                                size1,
                                                Divider(
                                                  color: AppColors.kgrey
                                                      .withOpacity(0.1),
                                                ),
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text("Total",
                                                        style: sans12light),
                                                    Text(
                                                      state
                                                              .orderDetailModel
                                                              .data!
                                                              .orderDetail
                                                              ?.totals
                                                              ?.total ??
                                                          "0",
                                                      style: sans12bold,
                                                    ),
                                                  ],
                                                ),
                                                size1,
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    size3,
                                    InkWell(
                                      onTap: (() {
                                        orderBloc.add(
                                          ReOrderEvent(state.orderDetailModel
                                              .data!.orderDetail!.idOrder
                                              .toString()),
                                        );
                                      }),
                                      child: Center(
                                        child: Padding(
                                          padding: padding5,
                                          child: Container(
                                            width: 85.w,
                                            height: 6.h,
                                            padding: EdgeInsets.all(1.h),
                                            decoration: BoxDecoration(
                                              color: AppColors.kblue,
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Center(
                                              child: Text(
                                                "RE-ORDER",
                                                style: sans12bold.copyWith(
                                                    color: AppColors.kwhite),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    size3,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        'Add a Message',
                                        style: sans12bold,
                                      ),
                                    ),
                                    size1,
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        'If you would like to add a comment about your order, please write it in the field below.',
                                        style: sans12light,
                                      ),
                                    ),
                                    size2,
                                    Padding(
                                      padding: padding5,
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  horizontal:
                                                      8.0), // Adjust the horizontal padding as needed
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  // Add your onPressed logic here
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      AppColors.kblue,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.0),
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(0),
                                                  minimumSize: Size(0,
                                                      5.h), // Set a minimum height to prevent excessive height
                                                ),
                                                child: Text(
                                                  'Select Product',
                                                  style: sans10light.copyWith(
                                                    color: AppColors.kwhite,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 2.w,
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: SizedBox(
                                              height: 5.5.h,
                                              child: Material(
                                                elevation: 1,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                shadowColor:
                                                    AppColors.klightgrey,
                                                surfaceTintColor:
                                                    AppColors.kTransparent,
                                                child:
                                                    // const CircularProgressIndicator(),

                                                    /* -------------------------------------------------------------------------- */
                                                    /*                                Testing here                                */
                                                    /* -------------------------------------------------------------------------- */
                                                    MultiDropdown(
                                                  items: _productsList,
                                                  enabled: true,
                                                  singleSelect: true,
                                                  searchEnabled: false,
                                                  fieldDecoration:
                                                      FieldDecoration(
                                                    hintText: selectedValue,
                                                    hintStyle: const TextStyle(
                                                        color: Colors.black87),
                                                    showClearIcon: false,
                                                    backgroundColor:
                                                        AppColors.white,
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      borderSide:
                                                          const BorderSide(
                                                              color:
                                                                  Colors.grey),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      borderSide: BorderSide(
                                                        color:
                                                            AppColors.grey200,
                                                      ),
                                                    ),
                                                  ),
                                                  dropdownDecoration:
                                                      const DropdownDecoration(
                                                    marginTop: 2,
                                                    borderRadius:
                                                        BorderRadius.only(
                                                            topLeft: Radius
                                                                .circular(10),
                                                            topRight:
                                                                Radius.circular(
                                                                    10)),
                                                    maxHeight: 350,
                                                  ),
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      idProduct = "";
                                                      // return '';
                                                    }
                                                    return idProduct;
                                                  },
                                                  onSelectionChange:
                                                      (List<Object>
                                                          selectedItems) {
                                                    setState(() {
                                                      log(selectedItems
                                                          .toString());
                                                      if (selectedItems
                                                          .isNotEmpty) {
                                                        idProduct =
                                                            selectedItems[0]
                                                                .toString();
                                                      } else {
                                                        idProduct = "";
                                                      }
                                                      log("product Id is >>>> $idProduct");
                                                    });
                                                  },
                                                ),
                                                /* -------------------------------------------------------------------------- */
                                                /*                                Testing Here                                */
                                                /* -------------------------------------------------------------------------- */
                                                // MultiSelectDropDown(

                                                //   hint: selectedValue,
                                                //   borderRadius: 10,
                                                //   borderColor: AppColors.kgrey77
                                                //       .withOpacity(0.3),
                                                //   onOptionSelected:
                                                //       (List<ValueItem>
                                                //           selectedOptions) {
                                                //     setState(() {
                                                //       selectedValue =
                                                //           selectedOptions
                                                //               .first.label;
                                                //       var index = selectedOptions
                                                //           .firstWhere(
                                                //               (element) =>
                                                //                   element
                                                //                       .label ==
                                                //                   selectedValue)
                                                //           .value;
                                                //       idProduct =
                                                //           selectedOptions[index]
                                                //               .value
                                                //               .toString();
                                                //     });
                                                //   },
                                                //   options: _productListNames,
                                                //   selectionType:
                                                //       SelectionType.single,
                                                //   chipConfig: const ChipConfig(
                                                //       padding:
                                                //           EdgeInsets.all(0),
                                                //       wrapType: WrapType.wrap),
                                                //   dropdownHeight: 14.h,
                                                //   optionTextStyle: sans12light,
                                                //   selectedOptionTextColor:
                                                //       AppColors.kgrey77,
                                                // ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    size2,
                                    Padding(
                                      padding: padding5,
                                      child: Divider(
                                          color: Colors.grey.withOpacity(0.2)),
                                    ),
                                    state.orderDetailModel.data!.orderDetail!
                                            .messages!.isEmpty
                                        ? Container()
                                        : size2,
                                    state.orderDetailModel.data!.orderDetail!
                                            .messages!.isEmpty
                                        ? const SizedBox()
                                        : Column(
                                            children: [
                                              size1,
                                              Row(
                                                children: [
                                                  Padding(
                                                    padding: padding5,
                                                    child: Text(
                                                      'History & Conversation',
                                                      // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                                      style: sans12bold,
                                                      maxLines: 2,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding: padding5,
                                                child: SizedBox(
                                                  height: 20.h,
                                                  child: Scrollbar(
                                                    thumbVisibility: true,
                                                    child: ListView.builder(
                                                        shrinkWrap: true,
                                                        itemCount: state
                                                            .orderDetailModel
                                                            .data!
                                                            .orderDetail!
                                                            .messages!
                                                            .length,
                                                        itemBuilder:
                                                            ((context, i) {
                                                          final conversation =
                                                              state
                                                                  .orderDetailModel
                                                                  .data!
                                                                  .orderDetail!
                                                                  .messages!
                                                                  .reversed
                                                                  .toList();
                                                          return Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              size1,
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .end,
                                                                children: [
                                                                  Text(
                                                                    DateFormat(
                                                                            'dd-MM-yyyy')
                                                                        .format(
                                                                      DateTime.parse(conversation[
                                                                              i]
                                                                          .messageDate
                                                                          .toString()),
                                                                    ),
                                                                    style: TextStyle(
                                                                        color: AppColors
                                                                            .kgrey77),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 2.w,
                                                                  ),
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: conversation[i].isAdmin!
                                                                            ? AppColors.kEmailButtonBlue
                                                                            : AppColors.kTransparent,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              10.0),
                                                                      color: conversation[i].isAdmin!
                                                                          ? AppColors
                                                                              .kEmailButtonBlue
                                                                          : AppColors
                                                                              .kred,
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          horizontal:
                                                                              10,
                                                                          vertical:
                                                                              2),
                                                                      child:
                                                                          Text(
                                                                        conversation[i].isAdmin!
                                                                            ? "eZkrt"
                                                                            : 'You',
                                                                        style: sans10light
                                                                            .copyWith(
                                                                          color:
                                                                              AppColors.kwhite,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              size1,
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  border: Border
                                                                      .all(
                                                                    color: AppColors
                                                                        .klightgrey
                                                                        .withOpacity(
                                                                            0.7),
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10.0),
                                                                  color: AppColors
                                                                      .klightgrey
                                                                      .withOpacity(
                                                                          0.7),
                                                                ),
                                                                child: Padding(
                                                                  padding: EdgeInsets.symmetric(
                                                                      vertical:
                                                                          1.h,
                                                                      horizontal:
                                                                          2.w),
                                                                  child: Text(
                                                                    conversation[
                                                                            i]
                                                                        .message
                                                                        .toString(),
                                                                    style:
                                                                        sans10light,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        })),
                                                  ),
                                                ),
                                              ),
                                              size3,
                                              Padding(
                                                padding: padding5,
                                                child: Divider(
                                                  color: Colors.grey
                                                      .withOpacity(0.2),
                                                ),
                                              ),
                                            ],
                                          ),
                                    Padding(
                                      padding: padding5,
                                      child: Text(
                                        'Message',
                                        // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                        style: sans12bold,
                                        maxLines: 2,
                                      ),
                                    ),
                                    size2,
                                    buildTextField(
                                      controller: _messageController,
                                      isMultiline: true,
                                    ),
                                    size5,
                                    Center(
                                      child: BlueRectangleButton2(
                                          ontap: () {
                                            if (idProduct == '') {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                      content: Text(
                                                'Please Select Product!',
                                                style: sans12light.copyWith(
                                                    color: AppColors.kwhite),
                                              )));
                                            } else if (_messageController
                                                    .text.isEmpty ==
                                                true) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                      content: Text(
                                                'Enter a Message to send',
                                                style: sans12light.copyWith(
                                                    color: AppColors.kwhite),
                                              )));
                                            } else {
                                              if (_files.isEmpty) {
                                                orderBloc.add(
                                                  OrderConversationMessageEvent(
                                                    widget.orderId,
                                                    _messageController.text,
                                                    productId: idProduct,
                                                  ),
                                                );
                                                orderBloc.add(
                                                  FetchOrderDetail(
                                                      widget.orderId),
                                                );
                                              } else {
                                                orderBloc.add(
                                                  OrderConversationMessageEvent(
                                                    widget.orderId,
                                                    _messageController.text,
                                                    productId: idProduct,
                                                    files: _files,
                                                  ),
                                                );
                                              }
                                            }
                                            _messageController.clear();
                                          },
                                          title: "Send",
                                          color: AppColors.kgreen),
                                    ),
                                    size4,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                                screen: const FaqsScreen());
                                          },
                                          child: Text(
                                            AppStrings().needhelpQuestionMark,
                                            style: TextStyle(
                                                fontFamily: 'Calibri',
                                                color: AppColors.kgrey77,
                                                fontSize: 12.sp),
                                          ),
                                        ),
                                      ],
                                    ),
                                    size4,
                                  ],
                                );
                              }
                              return const Center(
                                  child: CircularProgressIndicator());
                            },
                          ),
                        ]),
                  ),
                  _isReOrderLoading || _isLoading
                      ? const Positioned.fill(
                          child: BlurryContainer(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(),
                              ],
                            ),
                          ),
                        )
                      : Container(),
                ],
              )),
        ),
      ),
    );
  }

  // List<PopupMenuEntry<String>> _buildPopupMenuItems() {
  //   List<PopupMenuEntry<String>> items = [];
  //   for (ProductList item in _productsList) {
  //     items.add(
  //       PopupMenuItem<String>(
  //         value: item.name,
  //         child: Text(
  //           item.name!,
  //           style: const TextStyle(color: Colors.black87),
  //         ),
  //       ),
  //     );
  //     if (_productsList.last != item) {
  //       items.add(const PopupMenuDivider());
  //     }
  //   }
  //   return items;
  // }
}
