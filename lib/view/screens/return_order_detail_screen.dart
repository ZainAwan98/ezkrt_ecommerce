/*
 * File: return_order_detail_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Bloc/Order%20Return%20Bloc/order_return_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/photo_view.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:list_timeline/custom_list_tracking.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class ReturnOrderDetailScreen extends StatefulWidget {
  final String orderId;
  const ReturnOrderDetailScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<ReturnOrderDetailScreen> createState() =>
      _ReturnOrderDetailScreenState();
}

class _ReturnOrderDetailScreenState extends State<ReturnOrderDetailScreen> {
  final OrderReturnBloc _orderReturnBloc = OrderReturnBloc();
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;
  final List<String> _files = [];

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
    _orderReturnBloc.add(FetchReturnOrderDetail(widget.orderId));
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          maintainBottomViewPadding: true,
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const LogoAndBackWidget(),
                      size2,
                      CustomNameBar(title: "Return Details".toUpperCase()),
                      size1,
                      BlocConsumer<OrderReturnBloc, OrderReturnState>(
                        bloc: _orderReturnBloc,
                        listener: (context, state) {
                          if (state is ConversationMessageSuccess) {
                            _orderReturnBloc
                                .add(FetchReturnOrderDetail(widget.orderId));
                            setState(() {
                              _isLoading = false;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                'Message Sent Succesfully',
                                style: sans10light.copyWith(
                                    color: AppColors.kwhite),
                              ),
                              backgroundColor: AppColors.kgreen,
                              duration: const Duration(milliseconds: 5000),
                            ));
                          } else if (state is ConversationMessageError) {
                            setState(() {
                              _isLoading = false;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(
                              'Error sending message',
                              style:
                                  sans10light.copyWith(color: AppColors.kwhite),
                            )));
                          } else if (state is ConversationMessageLoading) {}
                        },
                        buildWhen: (previous, current) {
                          return current is OrderReturnDetailsSuccess ||
                                  current is OrderReturnLoading
                              ? true
                              : false;
                        },
                        builder: (context, state) {
                          if (state is OrderReturnDetailsSuccess) {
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
                                            "Order Reference",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            state
                                                .orderReturnDetailsModel
                                                .data!
                                                .returnRequest!
                                                .rmaRequestDetail!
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
                                            style: sans12bold,
                                          ),
                                          Text(
                                            DateFormat('dd-MM-yyyy').format(
                                                DateTime.parse(state
                                                    .orderReturnDetailsModel
                                                    .data!
                                                    .returnRequest!
                                                    .rmaRequestDetail!
                                                    .dateAdd
                                                    .toString())),
                                            style: sans12light,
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
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Request ID",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            state
                                                .orderReturnDetailsModel
                                                .data!
                                                .returnRequest!
                                                .rmaRequestDetail!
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
                                            style: sans12bold,
                                          ),
                                          Text(
                                            state.orderReturnDetailsModel.data!
                                                .returnRequest!.currentRmaState
                                                .toString(),
                                            style: sans12light,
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
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Request Type",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            state
                                                .orderReturnDetailsModel
                                                .data!
                                                .returnRequest!
                                                .rmaRequestDetail!
                                                .returnType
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
                                            "Request Reason",
                                            style: sans12bold,
                                          ),
                                          SizedBox(
                                            width: 30.w,
                                            child: Text(
                                              state
                                                  .orderReturnDetailsModel
                                                  .data!
                                                  .returnRequest!
                                                  .rmaRequestDetail!
                                                  .returnReason
                                                  .toString(),
                                              style: sans12light,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                size1,
                                Divider(
                                  color: AppColors.kprofileBackgroundColor,
                                  thickness: 2.h,
                                ),
                                size2,
                                Padding(
                                  padding: padding5,
                                  child: Text(
                                    "Product(s)",
                                    style: sans12bold,
                                  ),
                                ),
                                size1,
                                for (int j = 0; j < 1; j++)
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 5.w, right: 5.w, top: 1.h),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 10.h,
                                          child: CachedNetworkImage(
                                            imageUrl: state
                                                .orderReturnDetailsModel
                                                .data!
                                                .returnRequest!
                                                .rmaRequestDetail!
                                                .product!
                                                .productImage
                                                .toString(),
                                            fit: BoxFit.fill,
                                            httpHeaders: ApiHeaders.apiHeaders,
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
                                                        const EdgeInsets.all(5),
                                                    decoration: BoxDecoration(
                                                        color: AppColors.kgrey
                                                            .withOpacity(0.1),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    0.8.h)),
                                                    child: Text(
                                                      "  Qty: ${state.orderReturnDetailsModel.data!.returnRequest!.rmaRequestDetail!.product!.productQuantity.toString()}  ",
                                                      style: sans10light,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                ],
                                              ),
                                            ),
                                            size1,
                                            SizedBox(
                                              width: 60.w,
                                              child: Text(
                                                state
                                                    .orderReturnDetailsModel
                                                    .data!
                                                    .returnRequest!
                                                    .rmaRequestDetail!
                                                    .product!
                                                    .productName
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
                                                    .orderReturnDetailsModel
                                                    .data!
                                                    .returnRequest!
                                                    .rmaRequestDetail!
                                                    .product!
                                                    .unitPriceTaxIncl
                                                    .toString(),
                                                style: sans12bold,
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                size4,
                                Padding(
                                  padding: padding5,
                                  child: Container(
                                    height: 12.h,
                                    width: 100.w,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.kgrey
                                                .withOpacity(0.3)),
                                        borderRadius:
                                            BorderRadius.circular(1.h)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Description:", style: sans12bold),
                                        Text(
                                          state
                                              .orderReturnDetailsModel
                                              .data!
                                              .returnRequest!
                                              .rmaRequestDetail!
                                              .description
                                              .toString(),
                                          style: sans12light.copyWith(
                                              color: AppColors.kgrey77),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                size2,
                                Padding(
                                  padding: padding5,
                                  child: Row(
                                    children: [
                                      Text(
                                        "Return Status",
                                        style: sans12bold,
                                      ),
                                      const Spacer(),
                                      Text(
                                        state.orderReturnDetailsModel.data!
                                            .returnRequest!.currentRmaState
                                            .toString(),
                                        style: sans12bold.copyWith(
                                            color: AppColors.kred),
                                      ),
                                    ],
                                  ),
                                ),
                                size2,
                                Padding(
                                  padding: padding5,
                                  child: CustomListTracking(
                                    // listItem: listExample,
                                    listItem: state.orderReturnDetailsModel
                                        .data!.returnRequest!.rmaStates!,

                                    customTitleWidget: (e) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              // log(int.parse(
                                              //         e.color!.substring(1).toString())
                                              //     .toString());
                                              // log(int.parse(
                                              //         "0xff${e.color!.substring(1)}")
                                              //     .toString());
                                              //  Color clr = Color(0xff +
                                            },
                                            child: SizedBox(
                                              width: 50.w,
                                              child: Text(
                                                e.name.toString(),
                                                style: e.history!.isEmpty
                                                    ? sans12light
                                                    : sans12light.copyWith(
                                                        color: AppColors.kred),
                                              ),
                                            ),
                                          ),
                                          Flexible(
                                              child: Text(
                                            e.history!.isEmpty
                                                ? " "
                                                : DateFormat('dd-MM-yyyy')
                                                    .format(
                                                    DateTime.parse(e
                                                        .history![0].dateAdd
                                                        .toString()),
                                                  ),
                                            style: sans12light,
                                          )),
                                        ],
                                      );
                                    },

                                    colorCircleTimeline: (e) {
                                      return AppColors.kgreen;
                                    },

                                    showLeftWidget: true,
                                  ),
                                ),
                                size2,
                                Divider(
                                  color: AppColors.kprofileBackgroundColor,
                                  thickness: 2.h,
                                ),
                                state.orderReturnDetailsModel.data!
                                        .returnRequest!.conversation!.isEmpty
                                    ? Container()
                                    : size2,
                                state.orderReturnDetailsModel.data!
                                        .returnRequest!.conversation!.isEmpty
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
                                                        .orderReturnDetailsModel
                                                        .data!
                                                        .returnRequest!
                                                        .conversation!
                                                        .length,
                                                    itemBuilder: ((context, i) {
                                                      final conversation = state
                                                          .orderReturnDetailsModel
                                                          .data!
                                                          .returnRequest!
                                                          .conversation!
                                                          .reversed
                                                          .toList();
                                                      return Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .end,
                                                            children: [
                                                              SizedBox(
                                                                width: 2.w,
                                                              ),
                                                              Text(
                                                                DateFormat(
                                                                        'yyyy-MM-dd')
                                                                    .format(
                                                                  DateTime.parse(state
                                                                      .orderReturnDetailsModel
                                                                      .data!
                                                                      .returnRequest!
                                                                      .conversation![
                                                                          i]
                                                                      .dateAdd
                                                                      .toString()),
                                                                ),
                                                                style: sans10light
                                                                    .copyWith(
                                                                  color: AppColors
                                                                      .kgrey77,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 2.w,
                                                              ),
                                                              Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  border: Border
                                                                      .all(
                                                                    color: AppColors
                                                                        .kTransparent,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10.0),
                                                                  color: state
                                                                              .orderReturnDetailsModel
                                                                              .data!
                                                                              .returnRequest!
                                                                              .conversation![
                                                                                  i]
                                                                              .replyFrom ==
                                                                          2
                                                                      ? AppColors
                                                                          .kred
                                                                      : AppColors
                                                                          .kblue,
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          2),
                                                                  child: state
                                                                              .orderReturnDetailsModel
                                                                              .data!
                                                                              .returnRequest!
                                                                              .conversation![i]
                                                                              .replyFrom ==
                                                                          2
                                                                      ? Text(
                                                                          'You',
                                                                          style:
                                                                              sans10light.copyWith(
                                                                            color:
                                                                                AppColors.kwhite,
                                                                          ),
                                                                        )
                                                                      : Text(
                                                                          'eZkrt',
                                                                          style:
                                                                              sans10light.copyWith(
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
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(
                                                              border:
                                                                  Border.all(
                                                                color: Colors
                                                                    .grey
                                                                    .withOpacity(
                                                                        0.1),
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5.0),
                                                              color: Colors.grey
                                                                  .withOpacity(
                                                                      0.1),
                                                            ),
                                                            child: Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      vertical:
                                                                          1.h,
                                                                      horizontal:
                                                                          2.w),
                                                              child: Text(
                                                                conversation[i]
                                                                    .message
                                                                    .toString(),
                                                                style:
                                                                    sans10light,
                                                              ),
                                                            ),
                                                          ),
                                                          size1,
                                                          conversation[i]
                                                                      .fileName !=
                                                                  ""
                                                              ? InkWell(
                                                                  onTap: () {
                                                                    pushScreen(
                                                                      context,
                                                                      withNavBar:
                                                                          false,
                                                                      screen: PhotoViewMessage(
                                                                          url: conversation[i]
                                                                              .fileName
                                                                              .toString()),
                                                                    );
                                                                  },
                                                                  child: Text(
                                                                    "1 Attachment",
                                                                    style: TextStyle(
                                                                        color: AppColors
                                                                            .kblue),
                                                                  ),
                                                                )
                                                              : const SizedBox()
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
                                              color:
                                                  Colors.grey.withOpacity(0.2),
                                            ),
                                          ),
                                        ],
                                      ),
                                state.orderReturnDetailsModel.data!
                                        .returnRequest!.conversation!.isEmpty
                                    ? size1
                                    : size2,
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
                                size3,
                                Row(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 5.w, top: 0.5.h, right: 2.w),
                                      child: InkWell(
                                        onTap: () async {
                                          if (_files.isNotEmpty &&
                                              _files.length == 3) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Can`t add more than 3 files at a time',
                                                  style: sans12light.copyWith(
                                                      color: AppColors.kwhite),
                                                ),
                                              ),
                                            );
                                          } else {
                                            FilePickerResult? result =
                                                await FilePicker.platform
                                                    .pickFiles();

                                            if (result != null) {
                                              List<PlatformFile> tempFiles =
                                                  result.files;
                                              for (PlatformFile file
                                                  in tempFiles) {
                                                setState(() {
                                                  _files.add(file.path!);
                                                });

                                                log('Selected file: ${file.path}');
                                              }
                                            } else {}
                                          }
                                        },
                                        child: Text(
                                          'Attach Files',
                                          style: sans12bold,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        if (_files.isNotEmpty &&
                                            _files.length == 3) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                                  content: Text(
                                            'Can`t add more than 3 files at a time',
                                            style: sans12light.copyWith(
                                                color: AppColors.kwhite),
                                          )));
                                        } else {
                                          FilePickerResult? result =
                                              await FilePicker.platform
                                                  .pickFiles();

                                          if (result != null) {
                                            List<PlatformFile> tempFiles =
                                                result.files;
                                            for (PlatformFile file
                                                in tempFiles) {
                                              setState(() {
                                                _files.add(file.path!);
                                              });

                                              log('Selected file: ${file.path}');
                                            }
                                          } else {}
                                        }
                                      },
                                      child: Icon(
                                        Icons.attach_file,
                                        size: 13.sp,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.fromLTRB(0, 4, 0, 0),
                                      child: Text(
                                        '${_files.length} Attached',
                                        style: sans10light,
                                      ),
                                    ),
                                  ],
                                ),
                                size3,
                                Center(
                                  child: BlueRectangleButton2(
                                      ontap: () {
                                        setState(() {
                                          _isLoading = true;
                                        });
                                        if (_messageController.text.isEmpty ==
                                            true) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                                  content: Text(
                                            'Please enter a message to send',
                                            style: sans12light.copyWith(
                                                color: AppColors.kwhite),
                                          )));
                                          setState(() {
                                            _isLoading = false;
                                          });
                                        } else {
                                          _orderReturnBloc.add(
                                            SendConversationMessageEvent(
                                                widget.orderId,
                                                _messageController.text,
                                                _files),
                                          );
                                        }
                                        _messageController.clear();
                                      },
                                      title: "SEND",
                                      color: AppColors.kgreen),
                                ),
                                size2,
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
                                size2,
                              ],
                            );
                          }
                          return const Center(
                              child: CircularProgressIndicator());
                        },
                      ),
                    ]),
              ),
              _isLoading
                  ? BlurryContainer(
                      blur: 5,
                      // width: 200,
                      height: 90.h,
                      elevation: 0,
                      color: Colors.transparent,
                      padding: const EdgeInsets.all(8),
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  : const Text(''),
            ],
          )),
    );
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
        height: isMultiline ? 8.h : 7.h,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.kgrey.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(5.0),
            color: Colors.transparent,
          ),
          child: isDropdown
              ? TextField(
                  style: sans10light,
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

  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toLowerCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return int.parse(hexColor);
  }
}
