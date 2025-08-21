/*
 * File: my_requests_screen.dart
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
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/cart_checkout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../Widgets/calculate_bottom_padding.dart';

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  final OrderBloc _orderBloc = OrderBloc();
  bool _isLoading = false;
  final List _allRequests = [];
  bool _isAtBottom = false;
  final ScrollController _scrollController = ScrollController();
  int _pageNumber = 1;
  int _totalPages = 1;
  final TextEditingController _searchController = TextEditingController();
  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _pageNumber++;
      if (_pageNumber <= _totalPages) {
        setState(() {
          _isAtBottom = true;
        });
        _orderBloc.add(FetchAllCancelOrderRequests(_pageNumber));
      }
    } else {
      setState(() {
        _isAtBottom = false;
      });
    }
  }

  @override
  void initState() {
    _orderBloc.add(FetchAllCancelOrderRequests(_pageNumber));
    setState(() {
      _isLoading = true;
    });
    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        setState(() {
          _pageNumber = 1;
          _isLoading = true;
        });
        _orderBloc.add(FetchAllCancelOrderRequests(_pageNumber));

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LogoAndBackWidget(),
                    size1,
                    CustomNameBar(title: "MY REQUESTS"),
                    size2,
                    Padding(
                      padding: padding5,
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              FocusScope.of(context).unfocus();

                              setState(() {
                                _isLoading = true;
                                _pageNumber = 1;
                                _allRequests.clear();
                              });

                              _orderBloc.add(
                                FetchAllCancelOrderRequests(
                                  _pageNumber,
                                  searchString: _searchController.text,
                                ),
                              );
                              setState(() {
                                _searchController.clear();
                              });
                            },
                            child: Container(
                              height: 5.2.h,
                              padding: EdgeInsets.all(1.h),
                              decoration: BoxDecoration(
                                color: AppColors.kyellow,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  "Search Order",
                                  style: sans10light.copyWith(
                                      color: AppColors.kwhite),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Container(
                            height: 5.2.h,
                            width: 58.w,
                            padding: EdgeInsets.fromLTRB(5.w, 0, 5.w, 0),
                            decoration: BoxDecoration(
                              color: AppColors
                                  .kprofileBackgroundColor, // Adjust the color as needed
                              borderRadius:
                                  BorderRadius.circular(5.0), // Same as above
                            ),
                            child: Center(
                              child: TextField(
                                controller: _searchController,
                                cursorColor: AppColors.kblue,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.fromLTRB(
                                      0,
                                      0,
                                      0,
                                      Platform.isIOS
                                          ? calculateBottomPadding(context)
                                          : 1.3.h),
                                  border: InputBorder.none,
                                  hintText: 'Search',
                                  hintStyle: sans10light.copyWith(
                                      color: AppColors.kgrey77),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    size2,
                    _isLoading == false
                        ? _allRequests.isEmpty
                            ? const Expanded(
                                child: Center(child: Text("No Request Found")))
                            : Expanded(
                                child: ListView.builder(
                                    controller: _scrollController,
                                    shrinkWrap: true,
                                    itemCount: _allRequests.length,
                                    itemBuilder: ((context, index) {
                                      return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            size2,
                                            Padding(
                                              padding: padding5,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Product Name",
                                                          style: sans12bold,
                                                        ),
                                                        size1,
                                                        Text(
                                                          _allRequests[index]
                                                              .productName
                                                              .toString(),
                                                          maxLines: 3,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: sans12light,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        top: 1.h),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .kprofileBackgroundColor),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5.0),
                                                            color: AppColors
                                                                .kgrey
                                                                .withOpacity(
                                                                    0.1),
                                                          ),
                                                          child: Padding(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        3.w),
                                                            child:
                                                                IntrinsicWidth(
                                                              child: Row(
                                                                children: [
                                                                  Text(
                                                                    'Qty: ',
                                                                    style:
                                                                        sans12light,
                                                                  ),
                                                                  Text(
                                                                    _allRequests[
                                                                            index]
                                                                        .quantity
                                                                        .toString(),
                                                                    style:
                                                                        sans12light,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size2,
                                            Padding(
                                              padding: padding5,
                                              child: Row(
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
                                                        "Product ID",
                                                        style: sans12bold,
                                                      ),
                                                      Text(
                                                        _allRequests[index]
                                                            .idProduct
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
                                                        "Request ID",
                                                        style: sans12bold,
                                                      ),
                                                      SizedBox(
                                                        width: 35.w,
                                                        child: Text(
                                                          _allRequests[index]
                                                              .id
                                                              .toString(),
                                                          style: sans12light,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size2,
                                            Padding(
                                              padding: padding5,
                                              child: Row(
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
                                                        style: sans12bold,
                                                      ),
                                                      Text(
                                                        _allRequests[index]
                                                            .orderReference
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
                                                        "Request Type",
                                                        style: sans12bold,
                                                      ),
                                                      SizedBox(
                                                        width: 35.w,
                                                        child: Text(
                                                          _allRequests[index]
                                                              .requestType
                                                              .toString(),
                                                          style: sans12light
                                                              .copyWith(
                                                                  color:
                                                                      AppColors
                                                                          .kred),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size2,
                                            Container(
                                              color: AppColors
                                                  .kprofileBackgroundColor,
                                              width: 100.w,
                                              height: 0.5.h,
                                            ),
                                            size3,
                                            Padding(
                                              padding: padding5,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Status",
                                                    style: sans12bold,
                                                  ),
                                                  SizedBox(
                                                    width: 20.w,
                                                  ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: Padding(
                                                      padding: padding5,
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        height: 4.h,
                                                        width: 100.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              AppColors.kblue,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            size2,
                                                            Text(
                                                              _allRequests[
                                                                      index]
                                                                  .status
                                                                  .toString(),
                                                              // "Email Address",
                                                              style: TextStyle(
                                                                  color: AppColors
                                                                      .kwhite,
                                                                  fontFamily:
                                                                      'Calibri',
                                                                  fontSize:
                                                                      12.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size3,
                                            index != _allRequests.length - 1
                                                ? Container(
                                                    color: AppColors
                                                        .kprofileBackgroundColor,
                                                    width: 100.w,
                                                    height: 3.h,
                                                  )
                                                : Container(),
                                            if (_allRequests.isEmpty)
                                              Text(
                                                'No return requests',
                                                style: sans12light,
                                              ),
                                          ]);
                                    })),
                              )
                        : const Expanded(
                            child: Center(child: CircularProgressIndicator())),
                    BlocListener<OrderBloc, OrderState>(
                      bloc: _orderBloc,
                      listener: (context, state) {
                        if (state is FetchAllCancelRequestsSuccess) {
                          log("This is data ${state.allCancelRequests.data!.orderCancellation!.length}");
                          if (state.allCancelRequests.data!.orderCancellation!
                              .isNotEmpty) {
                            for (var i = 0;
                                i <
                                    state.allCancelRequests.data!
                                        .orderCancellation!.length;
                                i++) {
                              _allRequests.add(state.allCancelRequests.data!
                                  .orderCancellation![i]);
                            }
                            _totalPages = state.allCancelRequests.data!
                                .pagination!.totalPages!;
                            setState(() {
                              _isAtBottom = false;
                            });
                          }
                          setState(() {
                            _isLoading = false;
                          });
                        } else if (state is FetchAllCancelRequestsError) {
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
                  ],
                ),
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

}
