/*
 * File: return_items_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Bloc/Order%20Bloc/order_bloc.dart';
import 'package:ezkrt/Bloc/Order%20Return%20Bloc/order_return_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/cart_checkout.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class ReturnItemScreen extends StatefulWidget {
  String imgUrl;
  String title;
  String orderId;
  String productId;
  String productIdAttribute;
  String quantity;
  String idOrderDetails;
  PersistentTabController navController;

  ReturnItemScreen({
    super.key,
    required this.imgUrl,
    required this.title,
    required this.orderId,
    required this.productId,
    required this.productIdAttribute,
    required this.quantity,
    required this.idOrderDetails,
    required this.navController,
  });
  @override
  State<ReturnItemScreen> createState() => _ReturnItemScreenState();
}

class _ReturnItemScreenState extends State<ReturnItemScreen> {
  OrderBloc orderBloc = OrderBloc();
  OrderReturnBloc orderReturnBloc = OrderReturnBloc();
  bool _isLoading = false;
  final TextEditingController _commentController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  String _availableQuantity = '';
  final FocusNode _focusNode = FocusNode();
  @override
  void initState() {
    
    orderReturnBloc.add(GetAvailableQuantity(widget.idOrderDetails, 'cancel'));

    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        maintainBottomViewPadding: true,
        child: Scaffold(
            body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  const LogoAndBackWidget(),
                  size2,
                  CustomNameBar(title: "CANCEL ITEM(S)"),

                  // Container(
                  //   alignment: Alignment.center,
                  //   color: AppColors.kprofileBackgroundColor,
                  //   width: 100.w,
                  //   height: 5.h,
                  //   child: Row(
                  //     children: [
                  //       Padding(
                  //         padding: EdgeInsets.only(left: 5.w, top: 1),
                  //         child: Text(
                  //           "CANCEL ITEM(S)",
                  //           style: sans12bold,
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  size4,
                  Row(
                    children: [
                      Padding(
                        padding: padding5,
                        child: Text(
                          "Products",
                          style: sans12bold,
                        ),
                      ),
                    ],
                  ),
                  size3,
                  InkResponse(
                    splashColor: AppColors.klightgrey.withOpacity(0.3),
                    highlightColor: AppColors.kTransparent,
                    onTap: () {
                      pushScreen(context,
                          screen: ProductDetailScreen(
                              productID: widget.productId,
                              body: const {},
                          ));
                    },
                    child: Padding(
                      padding: padding5,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CachedNetworkImage(
                            imageUrl: widget.imgUrl,
                            httpHeaders: ApiHeaders.apiHeaders,
                            height: 10.h,
                            width: 30.w,
                            fit: BoxFit.contain,
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/icons/no_photo_available.jpeg",
                            ),
                          ),
                          size2,
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 55.w,
                                  child: Text(
                                    widget.title,
                                    style: sans12light,
                                  ),
                                ),
                                size1,
                                Text(
                                  'Quantity',
                                  style: sans12bold,
                                ),
                                size1,
                                BlocConsumer(
                                    bloc: orderReturnBloc,
                                    buildWhen: (previous, current) {
                                      return current
                                          is OrderReturnQuantitySuccess;
                                    },
                                    builder: ((context, state) {
                                      if (state is OrderReturnQuantitySuccess) {
                                        return Material(
                                          borderRadius:
                                              BorderRadius.circular(5.0),
                                          elevation: 1,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.kgrey
                                                    .withOpacity(0.1),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(5.0),
                                              color: AppColors.klightgrey
                                                  .withOpacity(0.7),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 3.w),
                                              child: IntrinsicWidth(
                                                child: Row(
                                                  children: [
                                                    IntrinsicWidth(
                                                      child: TextField(
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        focusNode: _focusNode,
                                                        inputFormatters: [
                                                          FilteringTextInputFormatter
                                                              .deny(
                                                            RegExp(
                                                                r'^0[0-9]*|[a-zA-Z]'),
                                                          ),
                                                        ],
                                                        style: sans12light,
                                                        decoration: InputDecoration(
                                                            contentPadding:
                                                                EdgeInsets
                                                                    .fromLTRB(
                                                                        1.w,
                                                                        0,
                                                                        1.w,
                                                                        0.25.h),
                                                            border: InputBorder
                                                                .none),
                                                        controller:
                                                            _quantityController,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      return const CircularProgressIndicator();
                                    }),
                                    listener: ((context, state) {
                                      if (state is OrderReturnQuantitySuccess) {
                                        _quantityController.text = state
                                            .returnAvailableQuantityModel
                                            .data!
                                            .availableQuantity
                                            .toString();
                                        _availableQuantity = state
                                            .returnAvailableQuantityModel
                                            .data!
                                            .availableQuantity
                                            .toString();
                                      }
                                    })),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  size4,
                  Container(
                    alignment: Alignment.center,
                    color: AppColors.kprofileBackgroundColor,
                    width: 100.w,
                    height: 2.h,
                  ),
                  size2,
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                        child: RichText(
                          text: TextSpan(
                            text: 'Add your comments',
                            style: sans12bold,
                            children: [
                              TextSpan(
                                text: ' *',
                                style: sans12bold.copyWith(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  BlocConsumer<OrderBloc, OrderState>(
                    bloc: orderBloc,
                    listener: (context, state) {
                      if (state is CancelOrderSuccess) {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                shadowColor: Platform.isIOS
                                    ? AppColors.blackLight.withOpacity(0.5)
                                    : null,
                                contentPadding:
                                    EdgeInsets.fromLTRB(0, 0, 0, 1.h),
                                surfaceTintColor: AppColors.kwhite,
                                backgroundColor: AppColors.kwhite,
                                title: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 5.w),
                                      child: Container(
                                        height: 6
                                            .h, // Adjust the size of the circle
                                        width: 6
                                            .w, // Adjust the size of the circle
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors
                                              .kgreen, // Set the color to green
                                        ),
                                        child: Icon(
                                          Icons.done,
                                          size: 2.5
                                              .h, // Adjust the size of the tick icon
                                          color: AppColors.white,
                                          weight: 0.4,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                    Text(
                                      'Cancellation Initiated',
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
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 3.w, vertical: 0),
                                  child: Text(
                                    'Your cancel request has been received. One of our representatives will reach out to you within 24-48 hours.',
                                    textAlign: TextAlign.center,
                                    style: sans12light,
                                  ),
                                ),
                                actions: const <Widget>[],
                              );
                            }).then((_) {
                          Navigator.pop(context);
                        });
                        setState(() {
                          _isLoading = false;
                        });
                      } else if (state is CancelOrderError) {
                        ShowSnackBar.showSnackBar(
                            context, 'Cancel request failed');
                        setState(() {
                          _isLoading = false;
                        });
                      }
                    },
                    builder: ((context, state) {
                      return const Text('');
                    }),
                  ),
                  buildTextField(
                    controller: _commentController,
                    isMultiline: true,
                  ),
                  size2,
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    child: SizedBox(
                      height: Platform.isIOS ? 23.h : 20.h,
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.5),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                          color: Colors.transparent,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 1.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 1.h,
                                ),
                                child: Text(
                                  'Cancellation Disclaimer:',
                                  style: sans12bold,
                                ),
                              ),
                              Text(
                                'In case an order is in transit or has already been processed, we reserve the right to charge an additional fee of AED 15 or an appropriate amount to cover the processing or delivery expenses incurred as a result of order placed.',
                                style: sans10light,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  size1,
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: BlueRectangleButton2(
                        ontap: () {
                          if (_commentController.text.isEmpty) {
                            ShowSnackBar.showSnackBar(
                                context, 'Please add your valuable comments');
                          } else if (int.parse(_quantityController.text) >
                              int.parse(_availableQuantity)) {
                            ShowSnackBar.showSnackBar(context,
                                'Quantity exceeds available stock. Please enter a valid quantity within the available stock limit');
                          } else {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    shadowColor: Platform.isIOS
                                        ? AppColors.blackLight.withOpacity(0.5)
                                        : null,
                                    surfaceTintColor: AppColors.kwhite,
                                    backgroundColor: AppColors.kwhite,
                                    title: Center(
                                      child: Text(
                                        'Confirm Cancellation',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontFamily: 'Calibri',
                                            color: AppColors.kgrey77,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    content: Text(
                                      'Please confirm, would you like to initiate a cancel request for this item?',
                                      style: sans12light,
                                      textAlign: TextAlign.center,
                                    ),
                                    actions: <Widget>[
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            _isLoading = true;
                                          });
                                          orderBloc.add(
                                            CancelOrderEvent(
                                              orderId: widget.orderId,
                                              productId:
                                                  widget.productId.toString(),
                                              productIdAtrribute:
                                                  widget.productIdAttribute,
                                              quantity:
                                                  _quantityController.text,
                                              reason: _commentController.text
                                                  .trim()
                                                  .toString(),
                                              request: '1',
                                            ),
                                          );
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          height: 5.h,
                                          width: 30.w,
                                          decoration: BoxDecoration(
                                            color: AppColors.greenDrak,
                                            borderRadius:
                                                BorderRadius.circular(1.h),
                                          ),
                                          child: Text(
                                            "Yes",
                                            style: TextStyle(
                                                fontFamily: 'Calibri',
                                                color: AppColors.white,
                                                fontSize: 14.sp),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(right: 2.w),
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Container(
                                            alignment: Alignment.center,
                                            height: 5.h,
                                            width: 30.w,
                                            decoration: BoxDecoration(
                                              color: AppColors.kred,
                                              borderRadius:
                                                  BorderRadius.circular(1.h),
                                            ),
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  fontFamily: 'Calibri',
                                                  color: AppColors.white,
                                                  fontSize: 14.sp),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                });
                          }
                        },
                        title: 'CONTINUE',
                        color: AppColors.redButton),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Order Cancellations can take',
                        style: sans12light,
                        children: [
                          TextSpan(
                            text: ' 24-48 hours',
                            style: sans12bold,
                          ),
                        ],
                      ),
                    ),
                  ),
                  size1,
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: Colors.black,
                          fontFamily: 'Calibri',
                        ),
                        children: [
                          TextSpan(
                            text: 'NOTE: ',
                            style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.kgrey77,
                                fontFamily: 'Calibri',
                                fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text:
                                'Order cancellations are processed within the same day of initiation. However, in some cases it may take 48 hours or longer to process an order cancellation request depending on the cancellation scenario and customer requests.',
                            style: sans10light,
                          ),
                        ],
                      ),
                    ),
                  ),
                  size2,
                  Padding(
                    padding: padding5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'For more information, read our',
                          style: sans12light.copyWith(
                            fontSize: Platform.isIOS ? 9.sp : 10.sp,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            _launchUrl("${baseUrl}cms&id=12");
                          },
                          child: Text(
                            ' Cancellation policy',
                            style: sans12light.copyWith(
                              color: AppColors.kblue,
                              fontSize: Platform.isIOS ? 9.sp : 10.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  size5,
                ],
              ),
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
        )));
  }

  Widget buildTextField({
    TextEditingController? controller,
    String label = '',
    bool isMultiline = false,
    bool isDropdown = false,
    List<String>? dropdownItems,
    ValueChanged<String>? onDropdownItemSelected,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: SizedBox(
        height: isMultiline ? 15.h : 7.h,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.withOpacity(0.1)),
            borderRadius: BorderRadius.circular(20.0),
            color: AppColors.klightgrey.withOpacity(0.7),
          ),
          child: isDropdown
              ? TextField(
                  readOnly: true,
                  controller: controller,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    suffixIcon: PopupMenuButton<String>(
                      icon: Icon(
                        Icons.arrow_drop_down,
                        size: 10.sp,
                      ),
                      onSelected: onDropdownItemSelected,
                      itemBuilder: (BuildContext context) {
                        return dropdownItems!.map((String address) {
                          return PopupMenuItem<String>(
                            value: address,
                            child: Column(
                              children: [
                                Text(
                                  address,
                                  style: sans12light,
                                ),
                                const Divider(),
                              ],
                            ),
                          );
                        }).toList();
                      },
                    ),
                  ),
                )
              : TextField(
                  controller: controller,
                  maxLines: isMultiline ? 5 : 1,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                  ),
                ),
        ),
      ),
    );
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.apiHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && _quantityController.text.isEmpty) {
      setState(() {
        _quantityController.text = _availableQuantity;
      });
    }
  }
}
