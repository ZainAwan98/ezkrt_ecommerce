/*
 * File: all_addressess.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:1/10/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/view/screens/checkoutscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Models/address_list_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import 'add_new_address_screen.dart';

class AllAdressScreen extends StatefulWidget {
  String? cartId;
  bool fromCart;
  String? addressType;

  AllAdressScreen({
    super.key,
    this.cartId = '',
    required this.fromCart,
    this.addressType,
  });

  @override
  State<AllAdressScreen> createState() => _AllAdressScreenState();
}

class _AllAdressScreenState extends State<AllAdressScreen> {
  AddressesBloc addressesBloc = AddressesBloc();
  CartBloc cartBloc = CartBloc();
  int selectedAddress = 0;
  bool _isLoading = false;

  @override
  void initState() {
    addressesBloc.add(GetAddressList(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        addressesBloc.add(GetAddressList(context));
        return Future.delayed(const Duration(seconds: 1), () {});
      },
      child: Stack(
        children: [
          Scaffold(
            body: SafeArea(
                child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          size: 5.h,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Image.asset(
                        "assets/icons/ezkrt_logo.png",
                        height: 6.h,
                      ),
                    ],
                  ),
                ),
                size2,
                CustomNameBar(
                  title: "Your Addresses".toUpperCase(),
                ),
                size2,
                BlocConsumer<AddressesBloc, AddressesBlocState>(
                  bloc: addressesBloc,
                  listener: (context, state) {
                    if (state is DeleteAddressSuccess) {
                      addressesBloc.add(GetAddressList(context));
                    } else if (state is AddressesBlocSuccess) {
                      setState(() {
                        _isLoading = false;
                      });
                    }
                  },
                  buildWhen: (previous, current) {
                    return current is AddressesBlocSuccess ? true : false;
                  },
                  builder: (context, state) {
                    if (state is AddressesBlocLoading) {
                      return const Expanded(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                          ],
                        ),
                      );
                    } else if (state is AddressesBlocSuccess) {
                      int index = state.addressListModel.data!.address!
                          .indexWhere((address) => address.isDefault == true);
                      return state.addressListModel.data!.address!.isEmpty
                          ? Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "No Address Found! Please Add New Address",
                                    style: sans12light,
                                  ),
                                ],
                              ),
                            )
                          : Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    size1,
                                    for (int i = 0;
                                        i <
                                            state.addressListModel.data!
                                                .address!.length;
                                        i++)
                                      InkWell(
                                        splashColor: AppColors.kTransparent,
                                        onTap: () {
                                          setState(() {
                                            selectedAddress = i;

                                            if (widget.addressType ==
                                                "Delivery") {
                                              cartBloc.add(UpdateCartEvent({
                                                'id_cart': widget.cartId!,
                                                'id_address_delivery': state
                                                    .addressListModel
                                                    .data!
                                                    .address![i]
                                                    .idAddress
                                                    .toString(),
                                              }));
                                              _isLoading = true;
                                            }
                                            if (widget.addressType ==
                                                "Invoice") {
                                              cartBloc.add(UpdateCartEvent({
                                                'id_cart': widget.cartId!,
                                                'id_address_invoice': state
                                                    .addressListModel
                                                    .data!
                                                    .address![i]
                                                    .idAddress
                                                    .toString(),
                                              }));
                                              _isLoading = true;
                                            }
                                            if (widget.addressType == "same") {
                                              cartBloc.add(
                                                UpdateCartEvent({
                                                  'id_cart': widget.cartId!,
                                                  'id_address_delivery': state
                                                      .addressListModel
                                                      .data!
                                                      .address![i]
                                                      .idAddress
                                                      .toString(),
                                                  'id_address_invoice': state
                                                      .addressListModel
                                                      .data!
                                                      .address![i]
                                                      .idAddress
                                                      .toString(),
                                                }),
                                              );
                                              _isLoading = true;
                                            }
                                          });

                                          // Navigator.popUntil(
                                          //   context,
                                          //   (route) {
                                          //     return route.isFirst;
                                          //   },
                                          // );
                                        },
                                        child: Column(children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5.w),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.location_on_outlined,
                                                  size: 15.sp,
                                                ),
                                                widget.fromCart
                                                    ? InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            selectedAddress = i;

                                                            if (widget
                                                                    .addressType ==
                                                                "Delivery") {
                                                              cartBloc.add(
                                                                UpdateCartEvent(
                                                                  {
                                                                    'id_cart':
                                                                        widget
                                                                            .cartId!,
                                                                    'id_address_delivery': state
                                                                        .addressListModel
                                                                        .data!
                                                                        .address![
                                                                            i]
                                                                        .idAddress
                                                                        .toString(),
                                                                  },
                                                                ),
                                                              );
                                                              _isLoading = true;
                                                            }
                                                            if (widget
                                                                    .addressType ==
                                                                "Invoice") {
                                                              cartBloc.add(
                                                                UpdateCartEvent({
                                                                  'id_cart': widget
                                                                      .cartId!,
                                                                  'id_address_invoice': state
                                                                      .addressListModel
                                                                      .data!
                                                                      .address![
                                                                          i]
                                                                      .idAddress
                                                                      .toString(),
                                                                }),
                                                              );

                                                              _isLoading = true;
                                                            }
                                                            if (widget
                                                                    .addressType ==
                                                                "same") {
                                                              cartBloc.add(
                                                                UpdateCartEvent({
                                                                  'id_cart': widget
                                                                      .cartId!,
                                                                  'id_address_delivery': state
                                                                      .addressListModel
                                                                      .data!
                                                                      .address![
                                                                          i]
                                                                      .idAddress
                                                                      .toString(),
                                                                  'id_address_invoice': state
                                                                      .addressListModel
                                                                      .data!
                                                                      .address![
                                                                          i]
                                                                      .idAddress
                                                                      .toString(),
                                                                }),
                                                              );
                                                              _isLoading = true;
                                                            }
                                                          });
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10),
                                                          decoration: BoxDecoration(
                                                              color: state
                                                                          .addressListModel
                                                                          .data!
                                                                          .address![
                                                                              i]
                                                                          .isDefault ??
                                                                      false
                                                                  ? AppColors
                                                                      .kgreen
                                                                  : AppColors
                                                                      .kgrey,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10)),
                                                          child: Text(
                                                            state
                                                                        .addressListModel
                                                                        .data!
                                                                        .address![
                                                                            i]
                                                                        .isDefault ==
                                                                    true
                                                                ? "Selected"
                                                                : "Select",
                                                            style: sans12light
                                                                .copyWith(
                                                                    color: AppColors
                                                                        .kwhite),
                                                          ),
                                                        ),
                                                      )
                                                    : const SizedBox(),
                                                Text(
                                                  state
                                                              .addressListModel
                                                              .data!
                                                              .address![i]
                                                              .verified ==
                                                          true
                                                      ? " Verified"
                                                      : "",
                                                  style: sans12light.copyWith(
                                                      color: AppColors.kgreen,
                                                      fontWeight:
                                                          FontWeight.w700),
                                                ),
                                                const Spacer(),
                                                InkWell(
                                                  onTap: () {
                                                    pushScreen(
                                                      context,
                                                      withNavBar: true,
                                                      screen: NewAddressScreen(
                                                        fromCart:
                                                            widget.fromCart,
                                                        addressType:
                                                            widget.addressType,
                                                        cartId: widget.cartId,
                                                        title:
                                                            "EDIT YOUR ADDRESS"
                                                                .toUpperCase(),
                                                        address: state
                                                            .addressListModel
                                                            .data!
                                                            .address![i],
                                                      ),
                                                    ).then((_) {
                                                      addressesBloc.add(
                                                          GetAddressList(
                                                              context));
                                                    });
                                                  },
                                                  child: Icon(
                                                    Icons.edit,
                                                    size: 15.sp,
                                                    color: AppColors.kgrey77,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 0.5.w,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    pushScreen(
                                                      context,
                                                      withNavBar: true,
                                                      screen: NewAddressScreen(
                                                        fromCart:
                                                            widget.fromCart,
                                                        addressType:
                                                            widget.addressType,
                                                        cartId: widget.cartId,
                                                        title:
                                                            "EDIT YOUR ADDRESS"
                                                                .toUpperCase(),
                                                        address: state
                                                            .addressListModel
                                                            .data!
                                                            .address![i],
                                                      ),
                                                    );
                                                  },
                                                  child: Text(
                                                    "Edit",
                                                    style: sans12light,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 3.w,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
                                                          return AlertDialog(
                                                            shadowColor: Platform
                                                                    .isIOS
                                                                ? AppColors
                                                                    .blackLight
                                                                    .withOpacity(
                                                                        0.5)
                                                                : null,
                                                            surfaceTintColor:
                                                                AppColors
                                                                    .kwhite,
                                                            backgroundColor:
                                                                AppColors
                                                                    .kwhite,
                                                            title: Center(
                                                              child: Text(
                                                                'Delete Address',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: TextStyle(
                                                                    fontFamily:
                                                                        'Calibri',
                                                                    color: AppColors
                                                                        .kgrey77,
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold),
                                                              ),
                                                            ),
                                                            content: Text(
                                                              'Please confirm, would you like to delete your address?',
                                                              style:
                                                                  sans12light,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                            ),
                                                            actions: <Widget>[
                                                              InkWell(
                                                                onTap: () {
                                                                  addressesBloc
                                                                      .add(
                                                                    DeleteAddress(
                                                                        state
                                                                            .addressListModel
                                                                            .data!
                                                                            .address![i]
                                                                            .idAddress
                                                                            .toString(),
                                                                        context),
                                                                  );
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                },
                                                                child:
                                                                    Container(
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  height: 5.h,
                                                                  width: 30.w,
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .greenDrak,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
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
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        right: 2
                                                                            .w),
                                                                child: InkWell(
                                                                  onTap: () {
                                                                    Navigator.pop(
                                                                        context);
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    height: 5.h,
                                                                    width: 30.w,
                                                                    decoration: BoxDecoration(
                                                                        color: AppColors
                                                                            .kred,
                                                                        borderRadius:
                                                                            BorderRadius.circular(1.h)),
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
                                                  child: Icon(
                                                    Icons.delete,
                                                    size: 15.sp,
                                                    color: AppColors.kgrey77,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 0.5.w,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
                                                          return AlertDialog(
                                                            shadowColor: Platform
                                                                    .isIOS
                                                                ? AppColors
                                                                    .blackLight
                                                                    .withOpacity(
                                                                        0.5)
                                                                : null,
                                                            surfaceTintColor:
                                                                AppColors
                                                                    .kwhite,
                                                            backgroundColor:
                                                                AppColors
                                                                    .kwhite,
                                                            title: Center(
                                                              child: Text(
                                                                'Delete Address',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style: TextStyle(
                                                                    fontFamily:
                                                                        'Calibri',
                                                                    color: AppColors
                                                                        .kgrey77,
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold),
                                                              ),
                                                            ),
                                                            content: Text(
                                                              'Please confirm, would you like to delete your address?',
                                                              style:
                                                                  sans12light,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                            ),
                                                            actions: <Widget>[
                                                              InkWell(
                                                                onTap: () {
                                                                  addressesBloc
                                                                      .add(
                                                                    DeleteAddress(
                                                                        state
                                                                            .addressListModel
                                                                            .data!
                                                                            .address![i]
                                                                            .idAddress
                                                                            .toString(),
                                                                        context),
                                                                  );
                                                                  Navigator.of(
                                                                          context)
                                                                      .pop();
                                                                },
                                                                child:
                                                                    Container(
                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  height: 5.h,
                                                                  width: 30.w,
                                                                  decoration: BoxDecoration(
                                                                      color: AppColors
                                                                          .greenDrak,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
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
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        right: 2
                                                                            .w),
                                                                child: InkWell(
                                                                  onTap: () {
                                                                    Navigator.pop(
                                                                        context);
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    height: 5.h,
                                                                    width: 30.w,
                                                                    decoration: BoxDecoration(
                                                                        color: AppColors
                                                                            .kred,
                                                                        borderRadius:
                                                                            BorderRadius.circular(1.h)),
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
                                                  child: Text(
                                                    "Delete",
                                                    style: sans12light,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Divider(),
                                          size1,
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5.w),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width: 30.w,
                                                  child: Text(
                                                    "Name",
                                                    style: sans12light,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 60.w,
                                                  child: Text(
                                                    "${state.addressListModel.data!.address![i].firstname} ${state.addressListModel.data!.address![i].lastname}",
                                                    style: sans12light,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          size1,
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5.w),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                    width: 30.w,
                                                    child: Text(
                                                      "Address",
                                                      style: sans12light,
                                                    )),
                                                SizedBox(
                                                  width: 60.w,
                                                  child: Text(
                                                    state.addressListModel.data!
                                                        .address![i].address
                                                        .toString(),
                                                    style: sans12light,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          size1,
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5.w),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                    width: 30.w,
                                                    child: Text(
                                                      "Mobile Number ",
                                                      style: sans12light,
                                                    )),
                                                SizedBox(
                                                  width: 60.w,
                                                  child: Text(
                                                    state.addressListModel.data!
                                                        .address![i].phonenumber
                                                        .toString(),
                                                    style: sans12light,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          size2,
                                        ]),
                                      ),
                                  ],
                                ),
                              ),
                            );
                    }
                    return const Expanded(
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [CircularProgressIndicator()]));
                  },
                ),
                size2,
                BlueRectangleButton2(
                    ontap: () {
                      pushScreen(
                        context,
                        withNavBar: true,
                        screen: NewAddressScreen(
                          fromCart: widget.fromCart,
                          addressType: widget.addressType,
                          cartId: widget.cartId,
                          title: "ADD NEW ADDRESS",
                          address: Address(),
                        ),
                      ).then((_) {
                        addressesBloc.add(GetAddressList(context));
                      });
                    },
                    title: "Add A New Address",
                    color: AppColors.kEmailButtonBlue),
                size3,
              ],
            )),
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
          BlocListener(
            bloc: cartBloc,
            listener: ((context, state) {
              if (state is UpdateCartSuccess) {
                setState(() {
                  _isLoading = false;
                });
                allScreensPop().then((_) {
                  pushScreen(
                    context,
                    withNavBar: true,
                    screen: ChekOutScreen(
                      cartId: widget.cartId!,
                      fromReOrder: false,
                    ),
                  );
                });
              }
            }),
            child: Container(),
          ),
        ],
      ),
    );
  }

  Future allScreensPop() async {
    Navigator.popUntil(
      context,
      (route) {
        return route.isFirst;
      },
    );
  }
}
