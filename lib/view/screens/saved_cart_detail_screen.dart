/*
 * File: saved_cart_detail_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Bloc/Coupon%20Bloc/coupon_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Bloc/Cart Bloc/cart_bloc.dart';
import '../../Bloc/Saved Cart Bloc/save_cart_bloc.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';
import 'select_delivery_location_screen.dart';

class SavedCartDetailScreen extends StatefulWidget {
  final String idCart;
  const SavedCartDetailScreen({
    super.key,
    required this.idCart,
  });

  @override
  State<SavedCartDetailScreen> createState() => _SavedCartDetailScreen();
}

class _SavedCartDetailScreen extends State<SavedCartDetailScreen> {
  final tabController = persistentTabControllerSingleton.controller;
  SaveCartBloc saveCartBloc = SaveCartBloc();
  String _itemCount = "0";

  CartBloc cartBloc = CartBloc();
  CouponBloc couponBloc = CouponBloc();
  List<DropdownMenuItem<String>> get dropdownItems {
    List<DropdownMenuItem<String>> menuItems = [
      for (int i = 1; i < 30; i++)
        DropdownMenuItem(
            value: "$i",
            child: Text(
              "$i",
              style: sans12light,
            )),
    ];
    return menuItems;
  }

  String selectedValue = "1";

  @override
  void initState() {
    saveCartBloc = BlocProvider.of<SaveCartBloc>(context);
    saveCartBloc.add(GetSaveCartDetailEvent(widget.idCart));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(
      children: [
        /* -------------------------------------------------------------------------- */
        /*                                   APP BAR                                  */
        /* -------------------------------------------------------------------------- */
        const LogoAndBackWidget(),
        size2,

        /* -------------------------------------------------------------------------- */
        /*                                    TITLE                                   */
        /* -------------------------------------------------------------------------- */
        CustomNameBar(
          title: int.parse(_itemCount) > 1
              ? "SHOPPING CART ($_itemCount Items)"
              : "SHOPPING CART ($_itemCount Item)",
        ),

        size1,
        /* -------------------------------------------------------------------------- */
        /*                              NAME ADDRESS BAR                              */
        /* -------------------------------------------------------------------------- */
        // NameAddressBar(widget.controller),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            children: [
              Icon(
                Icons.location_on,
                size: 15.sp,
              ),
              sharedPreferencesService.getString('emirateName').isNotEmpty
                  ? Text.rich(
                      TextSpan(
                        text: 'Delivering to ',
                        style: TextStyle(
                          fontSize: 10.sp,
                        ),
                        children: <InlineSpan>[
                          TextSpan(
                            text:
                                "${sharedPreferencesService.getString("emirateName")} ",
                            style: TextStyle(
                                fontSize: 10.sp, color: AppColors.kblue),
                          ),
                        ],
                      ),
                    )
                  : Text(
                      'Select Delivery Location',
                      style: sans12light.copyWith(color: AppColors.kgrey77),
                    ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  pushScreen(context,
                          withNavBar: false,
                          screen: const SelectDeliveryLocationScreen())
                      .then((_) {
                    setState(() {});
                  });
                },
                child: sharedPreferencesService
                        .getString('emirateName')
                        .isNotEmpty
                    ? Text(
                        'Change Address',
                        style: sans12light.copyWith(
                          color: AppColors.kblue,
                        ),
                      )
                    : Text(
                        'Select',
                        style:
                            sans12light.copyWith(color: AppColors.blueAccent),
                      ),
              ),
            ],
          ),
        ),
        size1,
        const Divider(),
        BlocConsumer<SaveCartBloc, SaveCartState>(
          bloc: saveCartBloc,
          // buildWhen: (previous, current) {
          //   // if (current is GetCartSuccess || current is CartError) {
          //   //   return true;
          //   // } else {
          //   //   return false;
          //   // }
          // },
          listener: (context, state) {
            if (state is SaveCartDeleteSuccess) {
              ShowSnackBar.showSnackBar(context, "Cart Deleted");
              saveCartBloc.add(GetSaveCartListEvent());
            }
          },
          builder: (context, getstate) {
            if (getstate is SaveCartLoading) {
              return SizedBox(
                height: 50.h,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                  ],
                ),
              );
            } else if (getstate is SaveCartDetailSuccess) {
              /* -------------------------------------------------------------------------- */
              /*                                  PROODUCTS                                 */
              /* -------------------------------------------------------------------------- */
              return Expanded(
                child: SingleChildScrollView(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        getstate.savedCartDetailModel.data != null
                            ? Column(
                                children: [
                                  for (int i = 0;
                                      i <
                                          getstate.savedCartDetailModel.data!
                                              .cartDetails!.products!.length;
                                      i++)
                                    InkWell(
                                      onTap: () {
                                        var body = {
                                          'id_product': getstate
                                              .savedCartDetailModel
                                              .data!
                                              .cartDetails!
                                              .products![i]
                                              .idProduct
                                              .toString(),
                                          'id_customization': '',
                                        };
                                        pushScreen(
                                          context,
                                          screen: ProductDetailScreen(
                                            productID: getstate
                                                .savedCartDetailModel
                                                .data!
                                                .cartDetails!
                                                .products![i]
                                                .idProduct
                                                .toString(),
                                            body: body,
                                          ),
                                        );
                                      },
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          size1,
                                          Padding(
                                            padding: EdgeInsets.only(
                                                left: 5.w,
                                                right: 5.w,
                                                top: 0.h),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 20.w,
                                                  child: CachedNetworkImage(
                                                    imageUrl: getstate
                                                        .savedCartDetailModel
                                                        .data!
                                                        .cartDetails!
                                                        .products![i]
                                                        .image
                                                        .toString(),
                                                    // height: 8.h,
                                                    fit: BoxFit.fill,
                                                    httpHeaders:
                                                        ApiHeaders.apiHeaders,
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Image.asset(
                                                      "assets/icons/no_photo_available.jpeg",
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 2.w,
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width: 60.w,
                                                      child: Text(
                                                        // "Running men shoes black color sports shoes for men best for running stylish sportswear.",

                                                        getstate
                                                            .savedCartDetailModel
                                                            .data!
                                                            .cartDetails!
                                                            .products![i]
                                                            .name
                                                            .toString(),
                                                        style: sans12light,
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                    size1,
                                                    SizedBox(
                                                      width: 55.w,
                                                      child: Text(
                                                        "${getstate.savedCartDetailModel.data!.cartDetails!.products![i].price}",
                                                        style: sans12bold,
                                                      ),
                                                    ),
                                                    getstate
                                                            .savedCartDetailModel
                                                            .data!
                                                            .cartDetails!
                                                            .products![i]
                                                            .isWishlist
                                                        ? Row(
                                                            children: [
                                                              SizedBox(
                                                                width: 30.w,
                                                                child: Text(
                                                                  "${getstate.savedCartDetailModel.data!.cartDetails!.products![i].originalPrice}",
                                                                  style: sans12bold.copyWith(
                                                                      color: AppColors
                                                                          .kgrey77,
                                                                      fontSize:
                                                                          9.sp,
                                                                      decoration:
                                                                          TextDecoration
                                                                              .lineThrough),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 5.w,
                                                              ),
                                                            ],
                                                          )
                                                        : const SizedBox(),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          size1,
                                          Container(
                                            color: AppColors
                                                .kprofileBackgroundColor,
                                            width: 100.w,
                                            height: 0.5.h,
                                          ),
                                        ],
                                      ),
                                    ),

                                  /* -------------------------------------------------------------------------- */
                                  /*                                    COUPON                                     */
                                  /* -------------------------------------------------------------------------- */
                                ],
                              )
                            : InkResponse(
                                onTap: () {
                                  cartBloc.add(GetCartEvent(
                                      sharedPreferencesService
                                          .getString("cart_Id")
                                          .toString(),
                                      context));
                                },
                                child: Container(
                                  height: 50.h,
                                  alignment: Alignment.center,
                                  child: Text(
                                    "Cart is empty. Please add item to cart",
                                    style: sans12light,
                                  ),
                                ),
                              ),
                        SizedBox(
                          height: 1.h,
                        ),
                      ]),
                ),
              );
            } else if (getstate is SaveCartError) {
              return SizedBox(
                height: 50.h,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Sorry, ${getstate.error}",
                        style: sans12light,
                      ),
                    ]),
              );
            }
            return const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [CircularProgressIndicator()],
            );
          },
        ),
        BlocConsumer<SaveCartBloc, SaveCartState>(
          bloc: saveCartBloc,
          listener: (context, state) {
            if (state is LoadSaveCartLoading) {
            } else if (state is LoadSaveCartSuccess) {
              ShowSnackBar.showSnackBar(context, "Cart Loaded Successfully");
              sharedPreferencesService.removeString('cart_Id');

              tabController.jumpToTab(3);
              Navigator.of(context).pop();
            } else if (state is LoadSaveCartError) {
              ShowSnackBar.showSnackBar(context, state.error);
            } else if (state is SaveCartDetailSuccess) {
              setState(() {
                _itemCount = state.savedCartDetailModel.data?.cartDetails
                        ?.products!.length
                        .toString() ??
                    "0";
              });
            }
          },
          builder: (context, bottomState) {
            if (bottomState is SaveCartDetailSuccess) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  size2,
                  Padding(
                    padding: padding5,
                    child: Text(
                      bottomState.savedCartDetailModel.data?.cartDetails
                                  ?.products!.length ==
                              1
                          ? "${bottomState.savedCartDetailModel.data?.cartDetails?.products!.length ?? "0"} Item"
                          : "${bottomState.savedCartDetailModel.data?.cartDetails?.products!.length ?? "0"} Items",
                      style: sans12bold,
                    ),
                  ),
                  Padding(
                    padding: padding5,
                    child: Material(
                      elevation: 3,
                      child: Container(
                        height: 4.h,
                        color: AppColors.kgreyButtonColor,
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 5.w),
                              child: Text(
                                "Cart Total",
                                style: sans12light,
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: EdgeInsets.only(right: 5.w),
                              child: Text(
                                bottomState.savedCartDetailModel.data
                                        ?.cartDetails?.totalPrice
                                        .toString() ??
                                    "0",
                                style: sans12bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Padding(
                    padding: padding5,
                    child: InkWell(
                      onTap: () {
                        saveCartBloc.add(LoadSaveCartEvent(widget.idCart));
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 100.w,
                        height: 6.h,
                        decoration: BoxDecoration(
                            color: AppColors.korange,
                            borderRadius: BorderRadius.circular(1.h)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 19.w,
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(0, 0.5.h, 0, 0),
                              child: Text(
                                AppStrings().loadYourCart,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.kwhite,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(
                              width: 12.w,
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(0, 1.h, 0, 0),
                              child: Image.asset(
                                "assets/icons/loadyourcart.png",
                                height: 3.h,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            } else if (bottomState is SaveCartError) {
              return const SizedBox();
            } else if (bottomState is SaveCartLoading) {
              return const SizedBox();
            }
            return const SizedBox();
          },
        ),
      ],
    )));
  }
}
