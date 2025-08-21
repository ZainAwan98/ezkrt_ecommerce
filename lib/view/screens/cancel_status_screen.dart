/*
 * File: cancel_status_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';
import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Bloc/Order%20Bloc/order_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/screens/cart_checkout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:sizer/sizer.dart';

import '../../Utils/text_styles.dart';
import '../Widgets/expireSessionWidget.dart';

class CancelRequestStatus extends StatefulWidget {
  String idOrder;
  String idProduct;
  String idAttribute;

  CancelRequestStatus(
      {super.key,
      required this.idOrder,
      required this.idProduct,
      required this.idAttribute});

  @override
  State<CancelRequestStatus> createState() => _CancelRequestStatusState();
}

class _CancelRequestStatusState extends State<CancelRequestStatus> {
  OrderBloc orderBloc = OrderBloc();
  bool _isLoading = false;
  String cancelId = '';
  @override
  void dispose() {
   
    orderBloc.close();
    super.dispose();
  }

  @override
  void initState() {
   
    super.initState();
    orderBloc.add(FetchCancelRequestEvent(
        widget.idOrder, widget.idProduct, widget.idAttribute));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              Column(
                children: [
                  const LogoAndBackWidget(),
                  size1,
                  CustomNameBar(title: "Cancellation Request".toUpperCase()),
                  size3,
                  BlocConsumer<OrderBloc, OrderState>(
                    bloc: orderBloc,
                    listener: (context, state) {},
                    builder: (context, state) {
                      if (state is FetchCancelRequestLoading) {
                        log(state.toString());
                        return const CircularProgressIndicator();
                      } else if (state is FetchCancelRequestError) {
                        log(state.toString());
                        return const CircularProgressIndicator();
                      } else if (state is FetchCancelRequestSuccess) {
                        if (state.fetchCancelRequestModel.data!
                                .orderCancellation !=
                            null) {
                          cancelId = state.fetchCancelRequestModel.data!
                              .orderCancellation!.id
                              .toString();
                        }
                        return state.fetchCancelRequestModel.data!
                                    .orderCancellation ==
                                null
                            ? const Text("There's some Problem")
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Padding(
                                      padding: padding5,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Product Name",
                                                  style: sans10.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  state
                                                      .fetchCancelRequestModel
                                                      .data!
                                                      .orderCancellation!
                                                      .productName
                                                      .toString(),
                                                  style: sans10light,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    size3,
                                    Padding(
                                      padding:
                                          EdgeInsets.fromLTRB(5.w, 0, 0.w, 0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Product ID",
                                                style: sans10.copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text(
                                                state
                                                    .fetchCancelRequestModel
                                                    .data!
                                                    .orderCancellation!
                                                    .idProduct
                                                    .toString(),
                                                style: sans10light,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 35.w,
                                                child: Text(
                                                  "Request Quantity",
                                                  style: sans10.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ),
                                              Text(
                                                state
                                                    .fetchCancelRequestModel
                                                    .data!
                                                    .orderCancellation!
                                                    .quantity
                                                    .toString(),
                                                style: sans10light,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    size3,
                                    Padding(
                                      padding:
                                          EdgeInsets.fromLTRB(5.w, 0, 0.w, 0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Order Reference",
                                                style: sans10.copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              Text(
                                                state
                                                    .fetchCancelRequestModel
                                                    .data!
                                                    .orderCancellation!
                                                    .orderReference
                                                    .toString(),
                                                style: sans10light,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 35.w,
                                                child: Text(
                                                  "Requested Type",
                                                  style: sans10.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ),
                                              Text(
                                                state
                                                    .fetchCancelRequestModel
                                                    .data!
                                                    .orderCancellation!
                                                    .requestType
                                                    .toString(),
                                                style: sans10light.copyWith(
                                                    color: AppColors.kred),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    size2,
                                    const Divider(),
                                    Padding(
                                      padding: padding5,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Status",
                                            style: sans10.copyWith(
                                                fontWeight: FontWeight.bold),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsets.only(right: 2.w),
                                            child: Container(
                                              width: 28.w,
                                              padding: EdgeInsets.all(1.h),
                                              decoration: BoxDecoration(
                                                  color: AppColors.kred,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              child: Center(
                                                child: Text(
                                                  state
                                                      .fetchCancelRequestModel
                                                      .data!
                                                      .orderCancellation!
                                                      .status
                                                      .toString(),
                                                  style: sans10light.copyWith(
                                                      color: AppColors.kwhite),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    size2,
                                    state.fetchCancelRequestModel.data!
                                                .orderCancellation!.status
                                                .toString() ==
                                            'Pending'
                                        ? Container(
                                            color: AppColors
                                                .kprofileBackgroundColor,
                                            width: 100.w,
                                            height: 4.h,
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                  left: 5.w, top: 0.5.h),
                                              child: Text(
                                                "",
                                                style: sans10.copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          )
                                        : Container(),
                                    size2,
                                    state.fetchCancelRequestModel.data!
                                                .orderCancellation!.status
                                                .toString() ==
                                            'Pending'
                                        ? Padding(
                                            padding: padding5,
                                            child: Text(
                                              "Delete Cancellation Request?",
                                              style: sans12light.copyWith(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        : Container(),
                                    size1,
                                    state.fetchCancelRequestModel.data!
                                                .orderCancellation!.status
                                                .toString() ==
                                            'Pending'
                                        ? Padding(
                                            padding: padding5,
                                            child: Text(
                                              "In case you change your mind about returning or canceling your ordered item(s) you can delete your item cancellation request by clicking on the below ‘cancel request’ button.",
                                              style: sans12light,
                                            ),
                                          )
                                        : Container(),
                                    size4,
                                    state.fetchCancelRequestModel.data!
                                                .orderCancellation!.status
                                                .toString() ==
                                            'Pending'
                                        ? Padding(
                                            padding: padding5,
                                            child: InkWell(
                                              onTap: () {
                                                showDialog(
                                                    context: context,
                                                    builder:
                                                        (BuildContext context) {
                                                      return AlertDialog(
                                                        shadowColor: Platform
                                                                .isIOS
                                                            ? AppColors
                                                                .blackLight
                                                                .withOpacity(
                                                                    0.5)
                                                            : null,
                                                        surfaceTintColor:
                                                            AppColors.kwhite,
                                                        backgroundColor:
                                                            AppColors.kwhite,
                                                        title: Center(
                                                          child: Text(
                                                            'Cancel Request',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    'Calibri',
                                                                color: AppColors
                                                                    .kgrey77,
                                                                fontSize: 14.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                        content: Text(
                                                          'Please confirm, would you like to delete your cancellation request?',
                                                          style: sans12light,
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                        actions: <Widget>[
                                                          InkWell(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                  context);
                                                              setState(() {
                                                                _isLoading =
                                                                    true;
                                                              });
                                                              deleteCancelRequest(
                                                                  cancelId);
                                                            },
                                                            child: Container(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              height: 5.h,
                                                              width: 30.w,
                                                              decoration: BoxDecoration(
                                                                  color: AppColors
                                                                      .greenDrak,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              1.h)),
                                                              child: Text(
                                                                "Yes",
                                                                style: TextStyle(
                                                                    fontFamily:
                                                                        'Calibri',
                                                                    color: AppColors
                                                                        .white,
                                                                    fontSize:
                                                                        14.sp),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    right: 2.w),
                                                            child: InkWell(
                                                              onTap: () {
                                                                Navigator.pop(
                                                                    context);
                                                              },
                                                              child: Container(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                height: 5.h,
                                                                width: 30.w,
                                                                decoration: BoxDecoration(
                                                                    color:
                                                                        AppColors
                                                                            .kred,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            1.h)),
                                                                child: Text(
                                                                  "No",
                                                                  style: TextStyle(
                                                                      fontFamily:
                                                                          'Calibri',
                                                                      color: AppColors
                                                                          .white,
                                                                      fontSize:
                                                                          14.sp),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      );
                                                    });
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                height: 6.h,
                                                width: 100.w,
                                                decoration: BoxDecoration(
                                                    color: AppColors.kblue,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    size2,
                                                    Text(
                                                      'DELETE CANCEL REQUEST',
                                                      // "Email Address",
                                                      style: TextStyle(
                                                          color:
                                                              AppColors.kwhite,
                                                          fontFamily: 'Calibri',
                                                          fontSize: 12.sp,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )
                                        : Container(),
                                  ]);
                      } else if (state is FetchCancelRequestError) {}
                      return SizedBox(
                        height: 10.h,
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              _isLoading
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
                  : const Text(''),
            ],
          )),
    );
  }

  void deleteCancelRequest(String cancelId) async {
    try {
      setState(() {
        _isLoading = true;
      });
      var request = http.MultipartRequest(
          'POST', Uri.parse(baseUrl + deleteCancelOrderRequestEndpoint));
      request.fields.addAll({
        'id_cancel': cancelId,
      });

      request.headers.addAll(ApiHeaders().profileHeaders);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        setState(() {
          _isLoading = false;
        });
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                shadowColor: Platform.isIOS
                    ? AppColors.blackLight.withOpacity(0.5)
                    : null,
                contentPadding: EdgeInsets.fromLTRB(0, 0, 0, 1.h),
                surfaceTintColor: AppColors.kwhite,
                backgroundColor: AppColors.kwhite,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5.w),
                      child: Container(
                        height: 6.h, // Adjust the size of the circle
                        width: 6.w, // Adjust the size of the circle
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.kred, // Set the color to green
                        ),
                        child: Icon(
                          Icons.done,
                          size: 2.5.h, // Adjust the size of the tick icon
                          color: AppColors.white,
                          weight: 0.4,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Text(
                      'Request Cancelled',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          color: AppColors.kgrey77,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                content: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0),
                  child: Text(
                    'Your cancellation request has been successfully cancelled.',
                    textAlign: TextAlign.center,
                    style: sans12light,
                  ),
                ),
                actions: const <Widget>[],
              );
            }).then((_) {
          Navigator.pop(context);
        });
      } else if (response.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        ShowSnackBar.showSnackBar(context, "Error", error: true);
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {}
  }
}
