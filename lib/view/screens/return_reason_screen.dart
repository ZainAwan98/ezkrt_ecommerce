/*
 * File: return_reason_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Bloc/Order%20Return%20Bloc/order_return_bloc.dart';
import 'package:ezkrt/Models/address_list_model.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
// import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Utils/app_logs.dart';
import '../../Utils/snackbar.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class OrderReturnReason extends StatefulWidget {
  String imgUrl;
  String quantity;
  String title;
  String orderId;
  String idDetails;
  String returnEligibleDate;
  OrderReturnReason({
    super.key,
    required this.imgUrl,
    required this.quantity,
    required this.title,
    required this.orderId,
    required this.idDetails,
    required this.returnEligibleDate,
  });

  @override
  State<OrderReturnReason> createState() => _OrderReturnReasonState();
}

class _OrderReturnReasonState extends State<OrderReturnReason> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _commentController =
      TextEditingController(text: '');
  // final TextEditingController _addressController =
  //     TextEditingController(text: '');
  final TextEditingController _quantityController = TextEditingController();
  String _availableQuantity = '';
  final OrderReturnBloc orderReturnBloc = OrderReturnBloc();
  final FocusNode _focusNode = FocusNode();
  AddressesBloc addressesBloc = AddressesBloc();
  bool _isAddedAlready = false;
  bool _radio = true;
  final List<bool> _reasonSelection = [];
  final List<String> _files = [];
  String addressId = '0';
  List<Address>? _addresses = [];
  bool _isLoading = false;
  bool _showQuantityValidation = false;
  String reasonValue = "";
  String selectedValue = 'Please Choose';

  @override
  void initState() {
    super.initState();
    orderReturnBloc.add(GetAvailableQuantity(widget.idDetails, 'return'));

    orderReturnBloc.add(OrderReturnReasonEvent(widget.idDetails, context));
    _focusNode.addListener(_onFocusChange);
    addressesBloc.add(
      GetAddressList(context),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _commentController.dispose();

    _quantityController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LogoAndBackWidget(),
                  size2,

                  // Title
                  CustomNameBar(title: "Reason To Return".toUpperCase()),

                  size2,
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                        child: Text(
                          "Products",
                          style: sans12bold,
                        ),
                      ),
                    ],
                  ),

                  size1,
                  Padding(
                    padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 1.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                          child: CachedNetworkImage(
                            imageUrl: widget.imgUrl,
                            httpHeaders: ApiHeaders.apiHeaders,
                            errorWidget: ((context, url, error) {
                              return Image.asset(
                                "assets/icons/no_photo_available.jpeg",
                                height: 10.h,
                                width: 20.w,
                              );
                            }),
                          ),
                        ),
                        size2,
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 1.h,
                              ),
                              SizedBox(
                                width: 55.w,
                                child: Text(
                                  widget.title,
                                  style: sans12light,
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
                      children: [
                        Text(
                          'Return Quantity',
                          style: sans12bold,
                        ),
                      ],
                    ),
                  ),
                  size2,
                  Padding(
                    padding: padding5,
                    child: Row(
                      children: [
                        BlocConsumer(
                            bloc: orderReturnBloc,
                            buildWhen: (previous, current) {
                              return current is OrderReturnQuantitySuccess;
                            },
                            builder: ((context, state) {
                              if (state is OrderReturnQuantitySuccess) {
                                return InkWell(
                                  onTap: () {
                                    _focusNode.requestFocus();
                                  },
                                  child: Material(
                                    borderRadius: BorderRadius.circular(5.0),
                                    elevation: 2,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColors.klightgrey
                                              .withOpacity(0.7),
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
                                              Text(
                                                'Qty: ',
                                                style: sans12light,
                                              ),
                                              IntrinsicWidth(
                                                child: TextField(
                                                  onSubmitted: (value) {
                                                    if (int.parse(value) >
                                                        int.parse(
                                                            _availableQuantity)) {
                                                      setState(() {
                                                        _showQuantityValidation =
                                                            true;
                                                      });
                                                    } else {
                                                      setState(() {
                                                        _showQuantityValidation =
                                                            false;
                                                      });
                                                    }
                                                  },
                                                  focusNode: _focusNode,
                                                  inputFormatters: [
                                                    FilteringTextInputFormatter
                                                        .deny(RegExp(
                                                            r'^0[0-9]*')),
                                                    FilteringTextInputFormatter
                                                        .digitsOnly,
                                                    LengthLimitingTextInputFormatter(
                                                        4),
                                                  ],
                                                  style: sans12light,
                                                  decoration: InputDecoration(
                                                      contentPadding:
                                                          EdgeInsets.fromLTRB(
                                                              0, 0, 0, 0.25.h),
                                                      border: InputBorder.none),
                                                  controller:
                                                      _quantityController,
                                                ),
                                              ),
                                            ],
                                          ),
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

                  size1,

                  _showQuantityValidation
                      ? Padding(
                          padding: padding5,
                          child: Row(
                            children: [
                              Text(
                                'Quantity exceeds max available stock for this product',
                                style: sans8.copyWith(color: AppColors.kred),
                              ),
                            ],
                          ),
                        )
                      : Container(),

                  size2,

                  Divider(
                    color: AppColors.kprofileBackgroundColor,
                    thickness: 1.h,
                  ),
                  size2,
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                        child: RichText(
                          text: TextSpan(
                            text: 'Please choose a reason for return',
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
                  size2,
                  BlocConsumer<OrderReturnBloc, OrderReturnState>(
                    bloc: orderReturnBloc,
                    listener: (context, state) {
                      if (state is OrderReturnReasonSuccess) {}
                    },
                    builder: (context, state) {
                      if (state is OrderReturnLoading) {
                        return const CircularProgressIndicator();
                      } else if (state is OrderReturnReasonSuccess) {
                        return state.reasonReasonModel.data!.returnReason ==
                                null
                            ? Padding(
                                padding: padding5,
                                child: Text(
                                  "No Reason Found",
                                  style: sans10light,
                                ),
                              )
                            : Padding(
                                padding: EdgeInsets.only(
                                    left: 5.w, top: 0.5.h, right: 5.w),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: AppColors.kprofileBackgroundColor
                                            .withOpacity(0.8)),
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: Colors.transparent,
                                  ),
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: state.reasonReasonModel.data!
                                        .returnReason!.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final isLastItem = index ==
                                          state.reasonReasonModel.data!
                                                  .returnReason!.length -
                                              1;
                                      if (_isAddedAlready == false &&
                                          _reasonSelection.isEmpty) {
                                        for (var i = 0;
                                            i <=
                                                state.reasonReasonModel.data!
                                                    .returnReason!.length;
                                            i++) {
                                          _reasonSelection.add(false);
                                        }

                                        _isAddedAlready = true;
                                      } else {}
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5.w),
                                            child: Row(
                                              children: [
                                                InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  onTap: () {
                                                    _reasonSelection.clear();
                                                    for (var i = 0;
                                                        i <=
                                                            state
                                                                .reasonReasonModel
                                                                .data!
                                                                .returnReason!
                                                                .length;
                                                        i++) {
                                                      setState(() {
                                                        _reasonSelection
                                                            .add(false);
                                                      });
                                                    }
                                                    _reasonSelection[index] =
                                                        true;
                                                    reasonValue = state
                                                        .reasonReasonModel
                                                        .data!
                                                        .returnReason![index]
                                                        .idReturnReason
                                                        .toString();
                                                  },
                                                  child: Container(
                                                    height: 6.h,
                                                    width: 6.w,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color:
                                                            AppColors.kgrey77,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: _reasonSelection[
                                                                  index]
                                                              ? Colors.blue
                                                              : Colors
                                                                  .transparent,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 4.w,
                                                ),
                                                Flexible(
                                                  child: Text(
                                                    state
                                                        .reasonReasonModel
                                                        .data!
                                                        .returnReason![index]
                                                        .name
                                                        .toString(),
                                                    style: sans10light,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          if (!isLastItem) // Only show Divider for non-last items
                                            Divider(
                                              color: AppColors
                                                  .kprofileBackgroundColor
                                                  .withOpacity(0.8),
                                            ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              );
                      } else if (state is OrderReturnFailure) {
                        return Text(
                          "Error , Fetching in Reason : ${state.error}}",
                          style: sans12light,
                        );
                      }
                      return Text(
                        "Error , Fetching in Reason",
                        style: sans12light.copyWith(color: AppColors.kwhite),
                      );
                    },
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

                  size2,
                  buildTextField(
                    controller: _commentController,
                    isMultiline: true,
                  ),
                  size2,

                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 5.w, top: 0.5.h),
                        child: RichText(
                          text: TextSpan(
                            text: 'Pickup Address',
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
                  Padding(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      child: BlocConsumer<AddressesBloc, AddressesBlocState>(
                          bloc: addressesBloc,
                          builder: ((context, state) {
                            if (state is AddressesBlocLoading) {
                              return const CircularProgressIndicator();
                            } else if (state is AddressesBlocSuccess) {
                              List<DropdownItem<Object>> addressItems = [];
                              if (_addresses != null) {
                                for (var i = 0;
                                    i <
                                        state.addressListModel.data!.address!
                                            .length;
                                    i++) {
                                  _addresses =
                                      state.addressListModel.data!.address!;
                                }
                                addressItems = _addresses!.map((address) {
                                  return DropdownItem(
                                      label: address.address!,
                                      value: address.idAddress.toString());
                                }).toList();
                              }
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                child: Material(
                                  elevation: 1,
                                  borderRadius: BorderRadius.circular(10),
                                  shadowColor: AppColors.klightgrey,
                                  surfaceTintColor: AppColors.kTransparent,
                                  child:
                                      // const CircularProgressIndicator()
                                      MultiDropdown(
                                    items: addressItems,
                                    enabled: true,
                                    singleSelect: true,
                                    searchEnabled: false,
                                    fieldDecoration: FieldDecoration(
                                      hintText: selectedValue,
                                      hintStyle: const TextStyle(
                                          color: Colors.black87),
                                      showClearIcon: false,
                                      backgroundColor: AppColors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: const BorderSide(
                                            color: Colors.grey),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: AppColors.grey200,
                                        ),
                                      ),
                                    ),
                                    dropdownDecoration:
                                        const DropdownDecoration(
                                      marginTop: 2,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(10)),
                                      maxHeight: 350,
                                    ),
                                    onSelectionChange:
                                        (List<Object>? selectedItems) {
                                      setState(() {
                                        if (selectedItems == null ||
                                            selectedItems.isEmpty) {
                                          log("List empty ha");

                                          addressId = "";
                                        } else {
                                          addressId =
                                              selectedItems[0].toString();
                                        }
                                      });
                                    },
                                  ),
                                ),
                              );
                            }
                            return const CircularProgressIndicator();
                          }),
                          listener: ((context, state) {}))),

                  InkWell(
                    onTap: () async {
                      if (_files.isNotEmpty && _files.length == 3) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(
                          'Can`t add more than 3 files at a time',
                          style: sans12light.copyWith(color: AppColors.kwhite),
                        )));
                      } else {
                        FilePickerResult? result =
                            await FilePicker.platform.pickFiles();

                        if (result != null) {
                          List<PlatformFile> tempFiles = result.files;
                          for (PlatformFile file in tempFiles) {
                            setState(() {
                              _files.add(file.path!);
                            });

                            log('Selected file: ${file.path}');
                          }
                        } else {}
                      }
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                              left: 5.w, top: 0.5.h, right: 2.w),
                          child: Text(
                            'Attach Files',
                            style: sans12bold,
                          ),
                        ),
                        Image.asset(
                          "assets/iconsuo/attachment.png",
                          height: 2.h,
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 3, 0, 0),
                          child: Text(
                            '${_files.length} Attached',
                            style: sans10light,
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        _files.isNotEmpty
                            ? InkWell(
                                onTap: () {
                                  setState(() {
                                    _files.removeLast();
                                  });
                                },
                                child: Icon(
                                  Icons.delete_forever,
                                  color: AppColors.kgrey,
                                  size: 2.5.h,
                                ))
                            : Container(),
                      ],
                    ),
                  ),
                  size2,
                  Padding(
                    padding: padding5,
                    child: Row(
                      children: _files.asMap().entries.map((entry) {
                        final index = entry.key;
                        final filePath = entry.value;
                        final heroTag =
                            '$filePath-$index'; // Unique tag based on file path and index
                        return GestureDetector(
                          onTap: () {
                            pushScreen(
                              withNavBar: false,
                              context,
                              screen: ImageZoomScreen(
                                imagePath: filePath,
                                heroTag: heroTag,
                              ),
                            );
                          },
                          child: Hero(
                            tag: heroTag,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.kgreen,
                                    width: .5.w,
                                  ),

                                  borderRadius: BorderRadius.circular(
                                      10.0), // Adjust the radius as needed
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                      10.0), // Same as above
                                  child: Image.file(
                                    File(filePath),
                                    width: 20.w,
                                    height: 10.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    child: SizedBox(
                      child: Container(
                        decoration: BoxDecoration(
                          border:
                              Border.all(color: Colors.grey.withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(10.0),
                          color: Colors.transparent,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5.w,
                            vertical: 1.h,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 1.h,
                                  ),
                                  child: Text(
                                    'Refund on COD Disclaimer:',
                                    style: sans12bold,
                                  ),
                                ),
                                Text(
                                  'Additional fee of AED 15 will be charged for the refund of COD order. Customer shall be responsible for ensuring that the receipt of cash is signed by them for their respective order when the money is refunded back to them.',
                                  style:
                                      sans9.copyWith(color: AppColors.kgrey77),
                                ),
                                size1,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                    child: Row(
                      children: [
                        Checkbox(
                            activeColor: AppColors.kblue,
                            value: _radio,
                            onChanged: (_) {
                              setState(() {
                                _radio = !_radio;
                              });
                            }),
                        Flexible(
                          child: RichText(
                            text: TextSpan(
                              text: 'I agree to the',
                              style: sans12light,
                              children: [
                                TextSpan(
                                  text: ' terms and conditions ',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      _launchUrl("${baseUrl}cms&id=3");
                                    },
                                  style: sans12light.copyWith(
                                      color: AppColors.kblue),
                                ),
                                TextSpan(
                                  text:
                                      'and will adhere to them unconditionally',
                                  style: sans12light,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: BlueRectangleButton2(
                        ontap: () {
                          if (_reasonSelection.contains(true) != true) {
                            log("id order is ${widget.orderId} order details ${widget.idDetails} return description ${_commentController.text} address id is $addressId  quantitycontroller value ${_quantityController.text} ");

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Please selet a return reason',
                                  style: sans12light.copyWith(
                                      color: AppColors.kwhite),
                                ),
                              ),
                            );
                          } else if (int.parse(_quantityController.text) >
                              int.parse(_availableQuantity)) {
                            ShowSnackBar.showSnackBar(context,
                                'Quantity exceeds available stock. Please enter a valid quantity within the available stock limit');
                          } else if (_commentController.text == '') {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(
                              'Please add a comment',
                              style:
                                  sans12light.copyWith(color: AppColors.kwhite),
                            )));
                          } else if (addressId == '') {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(
                              'Please add an address',
                              style:
                                  sans12light.copyWith(color: AppColors.kwhite),
                            )));
                          } else if (!_radio) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(
                              'Please agree to terms and conditions',
                              style:
                                  sans12light.copyWith(color: AppColors.kwhite),
                            )));
                          } else {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  shadowColor: Platform.isIOS
                                      ? AppColors.blackLight.withOpacity(0.5)
                                      : null,
                                  contentPadding: const EdgeInsets.all(0),
                                  titlePadding:
                                      EdgeInsets.fromLTRB(2.w, 3.h, 4.w, 1.h),

                                  surfaceTintColor: AppColors.kwhite,
                                  title: Column(
                                    children: [
                                      Text(
                                        'Initiate Return',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'Calibri',
                                          color: AppColors.kgrey77,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      size1,
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 5.w,
                                            right:
                                                5.w), // Adjust the spacing here
                                        child: Text(
                                          'Please confirm, would you like to initiate a return request for this item?',
                                          textAlign: TextAlign.center,
                                          style: sans9.copyWith(
                                              color: AppColors.kgrey77),
                                        ),
                                      ),
                                      size1,
                                    ],
                                  ),

                                  backgroundColor: Colors
                                      .white, // Set the background color to white
                                  actions: <Widget>[
                                    Padding(
                                      padding: EdgeInsets.only(bottom: 1.h),
                                      child: InkWell(
                                        onTap: () {
                                          int selectedReasonIndex =
                                              _reasonSelection.indexOf(true) +
                                                  1;

                                          returnTheOrder(
                                            idorder: widget.orderId,
                                            orderDetails: widget.idDetails,
                                            returnDescription:
                                                _commentController.text.trim(),
                                            file: _files,
                                            pickupAddress: addressId,
                                            returnQuantity:
                                                _quantityController.text.trim(),
                                            returnReason:
                                                selectedReasonIndex.toString(),
                                            returnType: '1',
                                            context: context,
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
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        bottom: 1.h,
                                        right: 2.w,
                                      ),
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
                                              fontSize: 14.sp,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        },
                        title: 'CONTINUE',
                        color: AppColors.kred),
                  ),

                  Center(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                      child: RichText(
                        text: TextSpan(
                          text: 'Return eligibility ends on ',
                          style: sans12light,
                          children: [
                            TextSpan(
                              text: DateFormat('dd-MM-yyyy').format(
                                  DateTime.parse(
                                      widget.returnEligibleDate.toString())),
                              style: sans12light.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '',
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
                                'To initiate any exchange, refund, or repair, kindly present the Order Confirmation and Original Delivery Note as proof of purchase. Please note that we cannot process any exchange, refund, or repair without these documents. ',
                            style: sans10light,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 11.w, vertical: 1.h),
                    child: Row(
                      children: [
                        Text(
                          'For more information, read our',
                          style: sans10light,
                        ),
                        InkWell(
                          onTap: () {
                            _launchUrl("${baseUrl}cms&id=9");
                          },
                          child: Text(
                            ' Refund Policy',
                            style: sans10light.copyWith(
                              color: AppColors.kblue,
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
        ),
      ),
    );
  }

  returnTheOrder({
    String? idorder,
    String? orderDetails,
    String? returnQuantity,
    String? returnType,
    String? returnReason,
    String? returnDescription,
    String? pickupAddress,
    List? file,
    BuildContext? context,
  }) async {
    try {
      setState(() {
        _isLoading = true;
      });
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(baseUrl + getOrderReturnEndpoint),
      );
      request.fields.addAll({
        'id_order': idorder!,
        'id_order_detail': orderDetails!,
        'return_qty': returnQuantity!,
        'return_type': returnType!,
        'return_reason': returnReason!,
        'rma_description': returnDescription!,
        'pickup_address': pickupAddress!,
      });
      if (file != null && file.isNotEmpty) {
        for (var i = 0; i < file.length; i++) {
          String fileName = file[i].split('/').last;
          request.files.add(await http.MultipartFile.fromPath(
            'attachment[]',
            file[i],
            filename: fileName,
          ));
        }
      }

      request.headers.addAll(ApiHeaders().returnTheOrderHeaders);

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog(
              context: _scaffoldKey.currentContext!,
              builder: (BuildContext context) {
                return AlertDialog(
                  shadowColor: Platform.isIOS
                      ? AppColors.blackLight.withOpacity(0.5)
                      : null,
                  surfaceTintColor: AppColors.kwhite,
                  title: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 0.w),
                            child: Container(
                              height: 6.h, // Adjust the size of the circle
                              width: 6.w, // Adjust the size of the circle
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color:
                                    AppColors.kgreen, // Set the color to green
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
                            width: 1.w,
                          ),
                          Text(
                            'Return Initiated',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontFamily: 'Calibri',
                                color: AppColors.kgrey77,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      sizeMinor,
                      Padding(
                        padding:
                            EdgeInsets.only(right: 2.w, left: 2.w, bottom: 1.h),
                        child: Text(
                          'Your return request has been received. One of our representatives will reach out to you within 24-48 hours.',
                          textAlign: TextAlign.center,
                          style: sans10light,
                        ),
                      ),
                    ],
                  ),
                );
              }).then((_) {
            Navigator.pop(_scaffoldKey.currentContext!);
          });
        });
        setState(() {
          _isLoading = false;
        });
      } else {
        AppLogs.print(response.reasonPhrase.toString());
        AppLogs.print("Status code${response.statusCode}");

        setState(() {
          _isLoading = false;
        });
        ShowSnackBar.showSnackBar(context, response.reasonPhrase!, error: true);
      }
    } catch (e) {
      log("Erorr is:$e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && _quantityController.text.isEmpty) {
      setState(() {
        _quantityController.text = _availableQuantity;
      });
    }
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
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
          border: Border.all(color: AppColors.klightgrey.withOpacity(0.7)),
          borderRadius: BorderRadius.circular(10.0),
          color: AppColors.klightgrey.withOpacity(0.7),
        ),
        child: isDropdown
            ? TextField(
                style: sans12light,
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
                                style: sans12light.copyWith(
                                    color: AppColors.kwhite),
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
                style: sans12light,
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

Widget filterRadio(String text, bool isChecked, int index) {
  return SafeArea(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
      child: Row(
        children: [
          InkWell(
            onTap: () {},
            child: Container(
              height: 6.h,
              width: 6.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: isChecked ? Colors.blue : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 4.w,
          ),
          Text(
            text,
            style: sans10light,
          ),
        ],
      ),
    ),
  );
}

class ImageZoomScreen extends StatelessWidget {
  final String imagePath;
  final String heroTag;

  const ImageZoomScreen(
      {super.key, required this.imagePath, required this.heroTag});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.kblack,
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 3.h),
          child: Center(
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Hero(
                tag: heroTag,
                child: Image.file(
                  File(imagePath),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
