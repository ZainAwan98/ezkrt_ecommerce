/*
 * File: order_history_list.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';
import 'dart:io';

import 'package:ezkrt/Bloc/Order%20Bloc/order_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/controller_singelton.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import 'order_detail_screen.dart';

class OrderHistoryScreen extends StatefulWidget {
  bool is_back;
  OrderHistoryScreen({super.key, this.is_back = true});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final navController = persistentTabControllerSingleton.controller;
  String fromDate = '';
  String toDate = '';

  OrderBloc orderBloc = OrderBloc();
  bool _isLoading = false;
  final List _allOrders = [];
  bool _isAtBottom = false;
  final ScrollController _scrollController = ScrollController();
  int _pageNumber = 1;
  int totalPages = 1;
  Future<DateTimeRange?> _selectDateRange(BuildContext context) async {
    DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(
        start: DateTime.now().subtract(
          const Duration(days: 7),
        ),
        end: DateTime.now(),
      ),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            primaryColor: Colors.blue,
            buttonTheme: const ButtonThemeData(
              textTheme: ButtonTextTheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        fromDate = DateFormat('dd-MM-yyyy').format(picked.start);
        toDate = DateFormat('dd-MM-yyyy').format(picked.end);
      });
    }
    return picked;
  }

  @override
  void initState() {
    orderBloc.add(FetchAllOrders(fromDate, toDate, _pageNumber, context));
    setState(() {
      _isLoading = true;
    });
    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _pageNumber++;
      if (_pageNumber <= totalPages) {
        setState(() {
          _isAtBottom = true;
        });
        orderBloc.add(FetchAllOrders(fromDate, toDate, _pageNumber, context));
      }
    } else {
      setState(() {
        _isAtBottom = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        _allOrders.clear();
        setState(() {
          _pageNumber = 1;
          _isLoading = true;
        });
        orderBloc.add(FetchAllOrders(fromDate, toDate, _pageNumber, context));
        return Future.delayed(const Duration(seconds: 1), () {});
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
              child: Stack(
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                LogoAndBackWidget(
                  isBack: widget.is_back,
                ),
                size1,
                CustomNameBar(title: "Your Order History".toUpperCase()),

                size1,
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 5.w,
                  ),
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          "Here are the orders you've placed since your account was created.",
                          style: sans10light,
                        ),
                      ),
                      SizedBox(
                        width: 2.w,
                      ),
                      InkWell(
                        onTap: (() {
                          _selectDateRange(
                            context,
                          ).then((_) {
                            _allOrders.clear();
                            setState(() {
                              _isLoading = true;
                              _pageNumber = 1;
                            });
                            orderBloc.add(
                              FetchAllOrders(
                                  fromDate, toDate, _pageNumber, context),
                            );
                          });
                        }),
                        child: Container(
                          alignment: Alignment.center,
                          height: 4.h,
                          width: 24.w,
                          decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(5)),
                          child: Text(
                            "Order Date",
                            style: sans10light,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                size1,
                _allOrders.isNotEmpty
                    ? Divider(
                        color: AppColors.kprofileBackgroundColor,
                        thickness: 1.h,
                      )
                    : Container(),
                size2,
                _isLoading
                    ? const Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : Expanded(
                        child: _allOrders.isEmpty
                            ? const Center(
                                child:
                                    Text("You have not Placed any Order Yet !"))
                            : ListView.builder(
                                controller: _scrollController,
                                shrinkWrap: true,
                                itemCount: _allOrders.length,
                                itemBuilder: ((context, i) {
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 5.w),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Order Reference ",
                                                        style: sans12bold,
                                                      ),
                                                      Text(
                                                        _allOrders[i]
                                                            .reference
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Date",
                                                        style: sans12bold,
                                                      ),
                                                      SizedBox(
                                                        width: 35.w,
                                                        child: Text(
                                                          "${_allOrders[i].dateAdd!.day}-${_allOrders[i].dateAdd!.month}-${_allOrders[i].dateAdd!.year}",
                                                          style: sans12light,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              size2,
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Payment",
                                                        style: sans12bold,
                                                      ),
                                                      Text(
                                                        _allOrders[i]
                                                            .payment
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Status",
                                                        style: sans12bold,
                                                      ),
                                                      SizedBox(
                                                        width: 35.w,
                                                        child: Text(
                                                          _allOrders[i]
                                                                      .orderState ==
                                                                  null
                                                              ? ""
                                                              : _allOrders[i]
                                                                  .orderState!
                                                                  .toString(),
                                                          // state.getOrderModel.data!
                                                          //     .ordersList![i].orderState
                                                          //     .toString(),
                                                          style: sans12light
                                                              .copyWith(
                                                            color: _allOrders[i]
                                                                        .orderState ==
                                                                    null
                                                                ? AppColors
                                                                    .kBlackTextColor
                                                                : Color(_getColorFromHex(
                                                                    "0xff${_allOrders[i].orderStateColor.toString().substring(1)}")),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              size2,
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Total Price",
                                                        style: sans12bold,
                                                      ),
                                                      Text(
                                                        _allOrders[i]
                                                            .totalPaid
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                    ],
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      nextScreen(
                                                        context,
                                                        OrderDetailScreen(
                                                          orderId: _allOrders[i]
                                                              .idOrder
                                                              .toString(),
                                                        ),
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.all(1.h),
                                                      decoration: BoxDecoration(
                                                        color: Colors.amber,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.fromLTRB(
                                                                2.w, 0, 2.w, 0),
                                                        child: Text(
                                                          "View Details",
                                                          style: sans12light
                                                              .copyWith(
                                                                  color: AppColors
                                                                      .kwhite),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ]),
                                      ),
                                      Divider(
                                        color:
                                            AppColors.kprofileBackgroundColor,
                                        thickness: 1.h,
                                      ),
                                      if (_allOrders.isEmpty)
                                        SizedBox(
                                          height: 60.h,
                                          child: const Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Center(
                                                child: Text(
                                                    "Sorry You have no order "),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  );
                                }),
                              ),
                      ),
                // for (int i = 0; i < 5; i++)
                BlocListener<OrderBloc, OrderState>(
                  bloc: orderBloc,
                  listener: (context, state) {
                    if (state is FetchAllOrdersSuccess) {
                      if (state.getOrderModel.data!.ordersList != null) {
                        log("In function");

                        totalPages =
                            state.getOrderModel.data!.pagination!.totalPages!;
                        for (var i = 0;
                            i < state.getOrderModel.data!.ordersList!.length;
                            i++) {
                          _allOrders
                              .add(state.getOrderModel.data!.ordersList![i]);
                        }
                      }
                      setState(() {
                        _isLoading = false;
                        _isAtBottom = false;
                      });
                    } else if (state is FetchAllOrdersError) {
                      setState(() {
                        _isLoading = false;
                        _isAtBottom = false;
                      });
                    }
                  },
                  child: const SizedBox(),
                ),
              ]),
              _isAtBottom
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

  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toLowerCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return int.parse(hexColor);
  }
}
