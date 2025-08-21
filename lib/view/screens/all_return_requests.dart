/*
 * File: all_return_requests.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2023.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:ezkrt/Bloc/Order%20Return%20Bloc/order_return_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import 'return_order_detail_screen.dart';

class AllReturnRequests extends StatefulWidget {
  bool isFromDetailScreen;
  String idOrder;
  AllReturnRequests(
      {super.key, this.isFromDetailScreen = false, this.idOrder = ''});

  @override
  State<AllReturnRequests> createState() => _AllReturnRequestsState();
}

class _AllReturnRequestsState extends State<AllReturnRequests> {
  OrderReturnBloc orderReturnBloc = OrderReturnBloc();
  bool _isLoading = false;
  final List _allReturnOrders = [];
  bool _isAtBottom = false;
  final ScrollController _scrollController = ScrollController();
  int _pageNumber = 1;
  int _totalPages = 1;
  final TextEditingController _searchController =
      TextEditingController(text: '');
  @override
  void initState() {
    orderReturnBloc.add(FetchAllReturnOrders(
      _pageNumber,
      context,
      idOrder: widget.idOrder,
      isFromDetailScreen: widget.isFromDetailScreen,
    ));

    setState(() {
      _isLoading = true;
    });
    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  @override
  void dispose() {
    //
    _searchController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _pageNumber++;
      if (_pageNumber <= _totalPages) {
        setState(() {
          _isAtBottom = true;
        });
        orderReturnBloc.add(FetchAllReturnOrders(_pageNumber, context,
            idOrder: widget.idOrder,
            isFromDetailScreen: widget.isFromDetailScreen,
            searchString: _searchController.text));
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
        _allReturnOrders.clear();
        setState(() {
          _pageNumber = 1;
          _isLoading = true;
        });
        orderReturnBloc.add(FetchAllReturnOrders(
          _pageNumber,
          context,
          idOrder: widget.idOrder,
          isFromDetailScreen: widget.isFromDetailScreen,
        ));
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
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Stack(
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const LogoAndBackWidget(),
                  size1,
                  CustomNameBar(
                    title: "RETURNS",
                  ),
                  size2,
                  widget.isFromDetailScreen == false
                      ? Padding(
                          padding: padding5,
                          child: Text(
                            "Search your order reference",
                            style: sans12light.copyWith(color: AppColors.kgrey),
                          ),
                        )
                      : Container(),
                  size2,
                  widget.isFromDetailScreen == false
                      ? Padding(
                          padding: padding5,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    FocusScope.of(context).unfocus();
                                    setState(() {
                                      _isLoading = true;
                                      _pageNumber = 1;
                                      _allReturnOrders.clear();
                                    });

                                    orderReturnBloc.add(
                                      FetchAllReturnOrders(
                                        _pageNumber,
                                        context,
                                        idOrder: widget.idOrder,
                                        isFromDetailScreen:
                                            widget.isFromDetailScreen,
                                        searchString: _searchController.text,
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 5.h,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 2.w),
                                    decoration: BoxDecoration(
                                        color: AppColors.kyellow,
                                        borderRadius: BorderRadius.circular(5)),
                                    child: Center(
                                      child: Text(
                                        "Search Order",
                                        style: sans10.copyWith(
                                            color: AppColors.kwhite),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 2.w),
                              Expanded(
                                flex: 2,
                                child: SizedBox(
                                  height: 5.h,
                                  child: Center(
                                    child: TextField(
                                      controller: _searchController,
                                      cursorColor: AppColors.kblue,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 5.w),
                                        filled: true,
                                        fillColor:
                                            AppColors.kprofileBackgroundColor,
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(5.0),
                                          borderSide: BorderSide.none,
                                        ),
                                        hintText: 'Search',
                                        hintStyle: sans10light.copyWith(
                                            color: AppColors.kgrey77),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(),
                  size2,
                  _isLoading == true
                      ? const Expanded(
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : _allReturnOrders.isEmpty
                          ? Padding(
                              padding: EdgeInsets.fromLTRB(0, 30.h, 0, 0),
                              child: Center(
                                  child: Text(
                                "No active return requests found",
                                style: sans12light,
                              )),
                            )
                          : Expanded(
                              child: ListView.builder(
                                controller: _scrollController,
                                shrinkWrap: true,
                                itemCount: _allReturnOrders.length,
                                itemBuilder: ((context, i) {
                                  return Column(
                                    children: [
                                      size1,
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
                                                  Text(
                                                    "Product Name ",
                                                    style: sans12bold.copyWith(
                                                        fontWeight:
                                                            FontWeight.w700),
                                                  ),
                                                  Container(
                                                    alignment: Alignment.center,
                                                    width: 15.w,
                                                    height: 2.5.h,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              7),
                                                      color: AppColors
                                                          .kprofileBackgroundColor,
                                                    ),
                                                    child: Text(
                                                      "Qty: ${_allReturnOrders[i].productQuantity.toString()}",
                                                      style:
                                                          sans10light.copyWith(
                                                              color: AppColors
                                                                  .kgrey77),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              size1,
                                              SizedBox(
                                                // width: 80.w,
                                                child: Text(
                                                  _allReturnOrders[i]
                                                      .productName
                                                      .toString(),
                                                  style: sans12light,
                                                ),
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
                                                        "Order Reference",
                                                        style:
                                                            sans12bold.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700),
                                                      ),
                                                      Text(
                                                        _allReturnOrders[i]
                                                            .orderReference
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        "Date",
                                                        style:
                                                            sans12bold.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700),
                                                      ),
                                                      SizedBox(
                                                        // width: 35.w,
                                                        child: Text(
                                                          DateFormat(
                                                                  'dd-MM-yyyy')
                                                              .format(DateTime.parse(
                                                                  _allReturnOrders[
                                                                          i]
                                                                      .dateAdd
                                                                      .toString())),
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
                                                        "Request ID",
                                                        style:
                                                            sans12bold.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700),
                                                      ),
                                                      Text(
                                                        _allReturnOrders[i]
                                                            .idRmaRequest
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                    ],
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        "Status",
                                                        style:
                                                            sans12bold.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700),
                                                      ),
                                                      SizedBox(
                                                        width: 35.w,
                                                        child: Text(
                                                          _allReturnOrders[i]
                                                              .statusName
                                                              .toString(),
                                                          style: sans12light,
                                                          textAlign:
                                                              TextAlign.right,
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
                                                        "Request Type",
                                                        style:
                                                            sans12bold.copyWith(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700),
                                                      ),
                                                      Text(
                                                        _allReturnOrders[i]
                                                            .returnType
                                                            .toString(),
                                                        style: sans12light,
                                                      ),
                                                      size1,
                                                    ],
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      nextScreen(
                                                        context,
                                                        ReturnOrderDetailScreen(
                                                          orderId:
                                                              _allReturnOrders[
                                                                      i]
                                                                  .idRmaRequest
                                                                  .toString(),
                                                        ),
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical: 1.h,
                                                              horizontal: 5.w),
                                                      decoration: BoxDecoration(
                                                          color:
                                                              AppColors.kblue,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10)),
                                                      child: Text(
                                                        "View Details",
                                                        style: sans10light
                                                            .copyWith(
                                                                color: AppColors
                                                                    .kwhite),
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
                                      if (_allReturnOrders.isEmpty)
                                        Text(
                                          'No return requests',
                                          style: sans12light,
                                        ),
                                    ],
                                  );
                                }),
                              ),
                            ),
                  BlocListener<OrderReturnBloc, OrderReturnState>(
                    bloc: orderReturnBloc,
                    listener: (context, state) {
                      if (state is OrderListSuccess) {
                        if (state.orderReturnListModel.data!.returnRequestList!
                            .isNotEmpty) {
                          for (var i = 0;
                              i <
                                  state.orderReturnListModel.data!
                                      .returnRequestList!.length;
                              i++) {
                            _allReturnOrders.add(state.orderReturnListModel
                                .data!.returnRequestList![i]);
                          }
                          _totalPages = state.orderReturnListModel.data!
                              .pagination!.totalPages!;
                        }
                        setState(() {
                          _isLoading = false;
                          _isAtBottom = false;
                        });
                      } else if (state is OrderListError) {
                        setState(() {
                          _isLoading = false;
                        });
                        setState(() {
                          _isAtBottom = false;
                        });
                      }
                    },
                    child: Container(),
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
            ),
          ),
        ),
      ),
    );
  }

  double _calculateBottomPadding(BuildContext context) {
    double screenHeight = SizerUtil.height;

    // Adjust these values as needed for your layout
    if (screenHeight <= 700) {
      // Small screen (e.g., iPhone 5, SE)
      return 2.7.h;
    } else {
      return 0.8.h;
    }
  }
}
