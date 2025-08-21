/*
 * File: cart_checkout.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/coupon_api.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/wishlist_api.dart';
import 'package:ezkrt/Bloc/Coupon%20Bloc/coupon_bloc.dart';
import 'package:ezkrt/Bloc/Saved%20Cart%20Bloc/save_cart_bloc.dart';
import 'package:ezkrt/Models/order_create_model.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/view/screens/checkoutscreen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:ezkrt/view/screens/vouchers_screen.dart';
import 'package:ezkrt/view/welcome_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Bloc/Cart Bloc/cart_bloc.dart';
import '../../Bloc/Order Bloc/order_bloc.dart';
import '../../Bloc/Voucher Bloc/voucher_bloc.dart';
import '../../Bloc/Wishlist Bloc/wishlish_bloc.dart';
import '../../Models/get_wishlist_model.dart';
import '../../Package Files/blurry_container.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class CartCheckOutScreen extends StatefulWidget {
  final String cartId;
  final PersistentTabController controller;
  final bool isback;
  final bool fromBuyNow;

  const CartCheckOutScreen({
    super.key,
    required this.cartId,
    this.isback = false,
    required this.controller,
    this.fromBuyNow = false,
  });

  @override
  State<CartCheckOutScreen> createState() => _CartCheckOutScreenState();
}

class _CartCheckOutScreenState extends State<CartCheckOutScreen> {
  SaveCartBloc saveCartBloc = SaveCartBloc();
  GlobalKey<RefreshIndicatorState> refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  CartBloc cartBloc = CartBloc();
  CouponApi couponApi = CouponApi();
  OrderBloc orderBloc = OrderBloc();
  final couponController = TextEditingController();
  OrderCreateModel orderCreateModel = OrderCreateModel();
  TextEditingController cartNameController = TextEditingController();
  TextEditingController createWishlistController = TextEditingController();
  WishlishtBloc wishlishtBloc = WishlishtBloc();
  GetWishlistModel getWishlistModel = GetWishlistModel();
  WishlistApi wishlistApi = WishlistApi();
  List<WishList> allWishlists = [];
  VoucherBloc voucherBloc = VoucherBloc();
  CouponBloc couponBloc = CouponBloc();
  String? selectedValue;
  String wishListDialogTitle = 'Select Your Wishlist';
  String wishlistId = "0";
  int? quantity;
  bool _isLoading = false;
  bool quantityButtonPressed = false;
  final _debouncer = Debouncer(milliseconds: 500);
  bool _outOfStock = false;
  String cartItems = '0';
  final bool _validate = false;

  Future<void> fetchWishlist() async {
    allWishlists.clear();
    try {
      getWishlistModel = await wishlistApi.getWishList();
      for (int i = 0; i < getWishlistModel.data!.wishList!.length; i++) {
        allWishlists.add(getWishlistModel.data!.wishList![i]);
      }
    } catch (e) {
      log("error:$e");
    }
  }

  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    cartBloc.add(
      GetCartEvent(
          widget.fromBuyNow
              ? widget.cartId
              : sharedPreferencesService.getString("cart_Id"),
          context),
    );
    // voucherBloc.add(GetVoucherList());

    super.initState();
  }

  @override
  void didUpdateWidget(covariant CartCheckOutScreen oldWidget) {
    if (oldWidget.cartId != widget.cartId) {
      cartBloc.add(
        GetCartEvent(sharedPreferencesService.getString("cart_Id"), context),
      );
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    cartNameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      key: refreshIndicatorKey,
      onRefresh: () {
        return Future.delayed(const Duration(seconds: 1), () {
          cartBloc.add(
            GetCartEvent(
                widget.fromBuyNow
                    ? widget.cartId
                    : sharedPreferencesService.getString("cart_Id"),
                context),
          );
          // voucherBloc.add(GetVoucherList());
        });
      },
      child: Scaffold(
          body: SafeArea(
              child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /* -------------------------------------------------------------------------- */
              /*                                   APP BAR                                  */
              /* -------------------------------------------------------------------------- */
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    widget.isback
                        ? InkWell(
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
                          )
                        : const SizedBox(),
                    SizedBox(
                      width: widget.isback ? 5.w : 0,
                    ),
                    Image.asset(
                      "assets/icons/ezkrt_logo.png",
                      height: 7.h,
                    )
                  ],
                ),
              ),
              size2,

              /* -------------------------------------------------------------------------- */
              /*                                    TITLE                                   */
              /* -------------------------------------------------------------------------- */
              CustomNameBar(
                  title: cartItems == '1'
                      ? "${"Shopping Cart".toUpperCase()} ($cartItems ITEM)"
                      : "${"Shopping Cart".toUpperCase()} ($cartItems ITEMS)"),
              size1,
              /* -------------------------------------------------------------------------- */
              /*                              NAME ADDRESS BAR                              */
              /* -------------------------------------------------------------------------- */

              BlocConsumer<CartBloc, CartState>(
                bloc: cartBloc,
                buildWhen: (previous, current) {
                  if (current is GetCartSuccess) {
                    final cartDetails = current.getCartModel.data?.cartDetails;

                    if (cartDetails != null &&
                        cartDetails.products != null &&
                        cartDetails.products!.isNotEmpty) {
                      setState(() {
                        cartItems = cartDetails.products!.length.toString();
                      });
                    }

                    return true;
                  } else if (current is CartError) {
                    return true;
                  } else {
                    return false;
                  }
                },
                listener: (context, state) {
                  if (state is CartLoading) {
                    setState(() {
                      _isLoading = true;
                    });
                  } else if (state is DeleteFromCartSuccess) {
                    ShowSnackBar.showSnackBar(
                        context, "Item Is Removed from the cart");
                    cartBloc.add(GetCartEvent(
                        sharedPreferencesService
                            .getString('cart_Id')
                            .toString(),
                        context));
                    setState(() {
                      _isLoading = false;
                    });
                  } else if (state is UpdateCartSuccess) {
                    ShowSnackBar.showSnackBar(
                        context, state.updateCartModel.message.toString());
                    cartBloc.add(GetCartEvent(
                        sharedPreferencesService
                            .getString('cart_Id')
                            .toString(),
                        context));
                    setState(() {
                      _isLoading = false;
                    });
                  } else if (state is UpdateCartError) {
                    setState(() {
                      _isLoading = false;
                    });
                    ShowSnackBar.showSnackBar(context, state.error,
                        error: true);
                    // cartBloc.add(GetCartEvent(box.read('cartId').toString()));
                  } else if (state is CartError) {
                    setState(() {
                      _isLoading = false;
                    });
                    // ShowSnackBar.showSnackBar(context, state.error, error: true);
                  } else {
                    log(state.toString());
                    setState(() {
                      _isLoading = false;
                    });
                  }
                },
                builder: (context, getstate) {
                  log("This is cart State $getstate");
                  if (getstate is CartLoading) {
                    return const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                      ],
                    );
                  } else if (getstate is GetCartSuccess) {
                    if (getstate.getCartModel.data?.cartDetails == null) {
                      sharedPreferencesService.removeString('cart_Id');
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        setState(() {
                          cartItems = '0';
                        });
                      });
                    }
                    /* -------------------------------------------------------------------------- */
                    /*                                  PROODUCTS                                 */
                    /* -------------------------------------------------------------------------- */
                    return Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              size1,
                              Padding(
                                padding: padding5,
                                child: Text(
                                  "Your Shopping Cart",
                                  style: sans12bold.copyWith(
                                      color: AppColors.kgrey77),
                                ),
                              ),
                              size1,

                              getstate.getCartModel.data?.cartDetails != null &&
                                      getstate.getCartModel.data?.cartDetails!
                                              .products!.isNotEmpty ==
                                          true
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (int i = 0;
                                            i <
                                                getstate
                                                    .getCartModel
                                                    .data!
                                                    .cartDetails!
                                                    .products!
                                                    .length;
                                            i++)
                                          InkWell(
                                            onTap: (() {
                                              var body = {
                                                'id_product': getstate
                                                    .getCartModel
                                                    .data!
                                                    .cartDetails!
                                                    .products![i]
                                                    .idProduct
                                                    .toString(),
                                                'id_customization': getstate
                                                    .getCartModel
                                                    .data!
                                                    .cartDetails!
                                                    .products![i]
                                                    .idCustomization
                                                    .toString(),
                                              };
                                              pushScreen(
                                                context,
                                                withNavBar: true,
                                                screen: ProductDetailScreen(
                                                  productID: getstate
                                                      .getCartModel
                                                      .data!
                                                      .cartDetails!
                                                      .products![i]
                                                      .idProduct
                                                      .toString(),
                                                  body: body,
                                                ),
                                              );
                                            }),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      SizedBox(
                                                        width: 20.w,
                                                        child:
                                                            CachedNetworkImage(
                                                          imageUrl: getstate
                                                              .getCartModel
                                                              .data!
                                                              .cartDetails!
                                                              .products![i]
                                                              .image
                                                              .toString(),
                                                          // height: 8.h,
                                                          fit: BoxFit.fill,
                                                          httpHeaders:
                                                              ApiHeaders
                                                                  .apiHeaders,
                                                          errorWidget: (context,
                                                                  url, error) =>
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
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          SizedBox(
                                                            width: 60.w,
                                                            child: Text(
                                                              // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                                              "${getstate.getCartModel.data!.cartDetails!.products![i].name}",
                                                              style:
                                                                  sans12light,
                                                              maxLines: 2,
                                                            ),
                                                          ),
                                                          getstate
                                                                      .getCartModel
                                                                      .data!
                                                                      .cartDetails!
                                                                      .products![
                                                                          i]
                                                                      .inStock ??
                                                                  false
                                                              ? const SizedBox()
                                                              : SizedBox(
                                                                  width: 60.w,
                                                                  child: Text(
                                                                    // "Running men shoes black color sports shoes for men best for running stylish sportswear.",
                                                                    "Out of stock",
                                                                    style: sans12bold
                                                                        .copyWith(
                                                                            color:
                                                                                AppColors.kred),
                                                                    maxLines: 2,
                                                                  ),
                                                                ),
                                                          size1,
                                                          SizedBox(
                                                            child: Row(
                                                              children: [
                                                                SizedBox(
                                                                  width: 35.w,
                                                                  child: Text(
                                                                    "${getstate.getCartModel.data!.cartDetails!.products![i].price}",
                                                                    style:
                                                                        sans12bold,
                                                                  ),
                                                                ),
                                                                // const Spacer(),
                                                                getstate
                                                                            .getCartModel
                                                                            .data!
                                                                            .cartDetails!
                                                                            .products![
                                                                                i]
                                                                            .deliveryMessage !=
                                                                        ''
                                                                    ? Image.asset(
                                                                        height:
                                                                            2.h,
                                                                        width:
                                                                            4.w,
                                                                        'assets/iconsuo/thunder_icon.png')
                                                                    : const SizedBox(),
                                                                SizedBox(
                                                                  // height: 3.h,
                                                                  width: Platform
                                                                          .isIOS
                                                                      ? 28.w
                                                                      : 26.w,
                                                                  child: Text(
                                                                    getstate
                                                                        .getCartModel
                                                                        .data!
                                                                        .cartDetails!
                                                                        .products![
                                                                            i]
                                                                        .deliveryMessage!,
                                                                    maxLines: 2,
                                                                    style: sans12bold
                                                                        .copyWith(
                                                                      color: AppColors
                                                                          .kyellow,
                                                                      fontSize:
                                                                          9.sp,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Row(
                                                            children: [
                                                              getstate
                                                                          .getCartModel
                                                                          .data!
                                                                          .cartDetails!
                                                                          .products![
                                                                              i]
                                                                          .hasDiscount ==
                                                                      true
                                                                  ? SizedBox(
                                                                      width:
                                                                          30.w,
                                                                      child:
                                                                          Text(
                                                                        getstate
                                                                            .getCartModel
                                                                            .data!
                                                                            .cartDetails!
                                                                            .products![i]
                                                                            .originalPrice,
                                                                        style: sans12light.copyWith(
                                                                            color:
                                                                                AppColors.kgrey77,
                                                                            fontSize: 9.sp,
                                                                            decoration: TextDecoration.lineThrough),
                                                                      ),
                                                                    )
                                                                  : Container(),
                                                              SizedBox(
                                                                width: getstate
                                                                            .getCartModel
                                                                            .data!
                                                                            .cartDetails!
                                                                            .products![i]
                                                                            .hasDiscount ==
                                                                        true
                                                                    ? 5.w
                                                                    : 35.w,
                                                              ),
                                                            ],
                                                          ),
                                                          getstate
                                                                      .getCartModel
                                                                      .data!
                                                                      .cartDetails!
                                                                      .products![
                                                                          i]
                                                                      .hasDiscount ==
                                                                  true
                                                              ? Row(
                                                                  children: [
                                                                    SizedBox(
                                                                      width:
                                                                          30.w,
                                                                      child:
                                                                          Text(
                                                                        "AED ${getstate.getCartModel.data!.cartDetails!.products![i].reduction} OFF",
                                                                        style: sans12bold
                                                                            .copyWith(
                                                                          color:
                                                                              AppColors.kred,
                                                                          fontSize:
                                                                              9.sp,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                )
                                                              : Container(),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                size2,
                                                Padding(
                                                  padding: padding5,
                                                  child: Row(
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            getstate
                                                                    .getCartModel
                                                                    .data!
                                                                    .cartDetails!
                                                                    .products![i]
                                                                    .qtycollapse =
                                                                !getstate
                                                                    .getCartModel
                                                                    .data!
                                                                    .cartDetails!
                                                                    .products![
                                                                        i]
                                                                    .qtycollapse;
                                                          });
                                                        },
                                                        child: Container(
                                                          height: 4.h,
                                                          width: 15.w,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration: BoxDecoration(
                                                              border: Border.all(
                                                                  color: getstate
                                                                          .getCartModel
                                                                          .data!
                                                                          .cartDetails!
                                                                          .products![
                                                                              i]
                                                                          .qtycollapse
                                                                      ? AppColors
                                                                          .kblue
                                                                      : AppColors
                                                                          .kgrey77),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5)),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceAround,
                                                            children: [
                                                              Text(
                                                                "${getstate.getCartModel.data!.cartDetails!.products![i].quantity}",
                                                                style: sans9.copyWith(
                                                                    color: AppColors
                                                                        .kgrey),
                                                              ),
                                                              !getstate
                                                                      .getCartModel
                                                                      .data!
                                                                      .cartDetails!
                                                                      .products![
                                                                          i]
                                                                      .qtycollapse
                                                                  ? const Icon(Icons
                                                                      .keyboard_arrow_down)
                                                                  : Icon(
                                                                      Icons
                                                                          .keyboard_arrow_up,
                                                                      color: AppColors
                                                                          .kblue,
                                                                    )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          cartBloc.add(
                                                            DeleteFromCartEvent({
                                                              'id_cart':
                                                                  '${getstate.getCartModel.data!.cartDetails!.idCart}',
                                                              'id_product':
                                                                  '${getstate.getCartModel.data!.cartDetails!.products![i].idProduct}',
                                                              'id_customization':
                                                                  '${getstate.getCartModel.data!.cartDetails!.products![i].idCustomization}',
                                                              'id_product_attribute':
                                                                  '${getstate.getCartModel.data!.cartDetails!.products![i].idProductAttribute}',
                                                              'delete': '1',
                                                            }),
                                                          );
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4),
                                                          decoration:
                                                              BoxDecoration(
                                                            border: Border.all(
                                                              color: AppColors
                                                                  .kgrey77,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                          ),
                                                          height: 4.h,
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                CupertinoIcons
                                                                    .delete,
                                                                size: 2.h,
                                                              ),
                                                              SizedBox(
                                                                width: 1.w,
                                                              ),
                                                              Text(
                                                                "Remove",
                                                                style:
                                                                    sans10light,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      const Spacer(),
                                                      InkWell(
                                                        onTap: () {
                                                          if (sharedPreferencesService
                                                              .getString(
                                                                  'loginToken')
                                                              .isNotEmpty) {
                                                            _debouncer.run(
                                                              () {
                                                                fetchWishlist()
                                                                    .then((_) {
                                                                  wishlishtBloc.add(
                                                                      GetWishList());
                                                                  showDialog(
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (context) {
                                                                        return AlertDialog(
                                                                          shadowColor: Platform.isIOS
                                                                              ? AppColors.blackLight.withOpacity(0.5)
                                                                              : null,
                                                                          backgroundColor:
                                                                              AppColors.kwhite,
                                                                          title:
                                                                              Padding(
                                                                            padding: EdgeInsets.fromLTRB(
                                                                                11.w,
                                                                                0,
                                                                                0,
                                                                                0),
                                                                            child:
                                                                                Text(
                                                                              wishListDialogTitle,
                                                                              style: sans15.copyWith(color: AppColors.kgrey),
                                                                            ),
                                                                          ),
                                                                          content:
                                                                              StatefulBuilder(builder: (BuildContext context, StateSetter setState) {
                                                                            return BlocConsumer(
                                                                              bloc: wishlishtBloc,
                                                                              listener: (context, state) {},
                                                                              builder: ((context, wishliststate) {
                                                                                if (wishliststate is WishlistLoading) {
                                                                                  return SizedBox(height: 15.h, child: const Center(child: CircularProgressIndicator()));
                                                                                } else if (wishliststate is GetWishlistSuccess) {
                                                                                  return SizedBox(
                                                                                    height: wishliststate.getWishlistModel.data!.wishList!.isEmpty ? 20.h : 15.h,
                                                                                    child: Column(
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                            ? SizedBox(
                                                                                                width: 70.w,
                                                                                                child: TextField(
                                                                                                  style: sans12light,
                                                                                                  controller: createWishlistController,
                                                                                                  onChanged: (s) {
                                                                                                    setState(() {});
                                                                                                  },
                                                                                                  onSubmitted: (value) {
                                                                                                    FocusScope.of(context).requestFocus(FocusNode());
                                                                                                    // wishlishBloc.add(CreateWishlist(controller.text));
                                                                                                  },
                                                                                                  decoration: InputDecoration(
                                                                                                    hintText: "Create a new Wishlist",
                                                                                                    hintStyle: sans9,
                                                                                                    fillColor: AppColors.klightgrey,
                                                                                                    contentPadding: EdgeInsets.only(left: 2.w, top: 1.h, bottom: 1.h),
                                                                                                    border: const OutlineInputBorder(),
                                                                                                    focusedBorder: OutlineInputBorder(borderSide: createWishlistController.text.length < 4 ? BorderSide(color: AppColors.kred) : BorderSide(color: AppColors.kgrey77)),
                                                                                                    isDense: true,
                                                                                                  ),
                                                                                                ),
                                                                                              )
                                                                                            : DropdownButton<String>(
                                                                                                hint: Text(
                                                                                                  'None',
                                                                                                  style: sans12light,
                                                                                                ),
                                                                                                value: selectedValue != null && allWishlists.any((element) => element.name == selectedValue) ? selectedValue : allWishlists[0].name,
                                                                                                onChanged: (newValue) {
                                                                                                  setState(() {
                                                                                                    selectedValue = newValue.toString();
                                                                                                    wishlistId = allWishlists.firstWhere((element) => element.name == newValue).idWishlist.toString();
                                                                                                  });
                                                                                                },
                                                                                                items: allWishlists.map<DropdownMenuItem<String>>((s) {
                                                                                                  return DropdownMenuItem<String>(
                                                                                                    value: s.name,
                                                                                                    child: Text(
                                                                                                      s.name.toString(),
                                                                                                      style: sans10light,
                                                                                                    ),
                                                                                                  );
                                                                                                }).toList(),
                                                                                              ),
                                                                                        wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                            ? SizedBox(
                                                                                                height: 1.h,
                                                                                              )
                                                                                            : const SizedBox(),
                                                                                        wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                            ? const Text(
                                                                                                "Wishlist Name must be atleast 4 characters long",
                                                                                              )
                                                                                            : const SizedBox(),
                                                                                        size2,
                                                                                        wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                            ? BlueRectangleButton2(
                                                                                                title: 'Save',
                                                                                                ontap: () {
                                                                                                  if (createWishlistController.text.length < 4) {
                                                                                                  } else {
                                                                                                    Navigator.of(context).pop();
                                                                                                    FocusScope.of(context).requestFocus(FocusNode());

                                                                                                    wishlishtBloc.add(CreateWishlist(createWishlistController.text));
                                                                                                    createWishlistController.clear();
                                                                                                    setState(() {});
                                                                                                  }
                                                                                                },
                                                                                                color: AppColors.kred,
                                                                                              )
                                                                                            : BlueRectangleButton2(
                                                                                                title: 'Save',
                                                                                                ontap: () {
                                                                                                  if (wishlistId == "0") {
                                                                                                    wishlistId = allWishlists[0].idWishlist!;
                                                                                                  }
                                                                                                  Navigator.of(context).pop();
                                                                                                  Map<String, String> map = {
                                                                                                    'id_wishlist': wishlistId.toString(),
                                                                                                    'id_product': getstate.getCartModel.data!.cartDetails!.products![i].idProduct.toString(),
                                                                                                    'id_customization': getstate.getCartModel.data!.cartDetails!.products![i].idCustomization.toString(),
                                                                                                    'quantity': '1'
                                                                                                  };

                                                                                                  // for (int j = 0; j < state.productDetailModel.data!.product!.attributeKeys!.group!.entries.length; j++) {
                                                                                                  //   map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] = state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).value.toString();
                                                                                                  // }
                                                                                                  log(map.toString());

                                                                                                  wishlishtBloc.add(AddToWishList(map));
                                                                                                },
                                                                                                color: AppColors.kred,
                                                                                              ),
                                                                                      ],
                                                                                    ),
                                                                                  );
                                                                                }
                                                                                return SizedBox(
                                                                                  height: 15.h,
                                                                                  child: const Center(
                                                                                      child: Column(
                                                                                    children: [],
                                                                                  )),
                                                                                );
                                                                              }),
                                                                            );
                                                                          }),
                                                                        );
                                                                      });
                                                                });
                                                              },
                                                            );
                                                          } else {
                                                            setState(() {
                                                              pushScreen(
                                                                      context,
                                                                      screen:
                                                                          const LoginHomeScreen(),
                                                                      withNavBar:
                                                                          false)
                                                                  .then(
                                                                      (value) {
                                                                cartBloc.add(GetCartEvent(
                                                                    sharedPreferencesService
                                                                        .getString(
                                                                            'cart_Id'),
                                                                    context));
                                                              });
                                                            });
                                                          }
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4),
                                                          decoration:
                                                              BoxDecoration(
                                                                  border: Border
                                                                      .all(
                                                                    color: AppColors
                                                                        .kgrey77,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              5)),
                                                          height: 4.h,
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .favorite_border,
                                                                size: 2.h,
                                                              ),
                                                              SizedBox(
                                                                width: 1.w,
                                                              ),
                                                              Text(
                                                                "Move to Wishlist",
                                                                style:
                                                                    sans10light,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                size1,
                                                !getstate
                                                        .getCartModel
                                                        .data!
                                                        .cartDetails!
                                                        .products![i]
                                                        .qtycollapse
                                                    ? const SizedBox()
                                                    : Padding(
                                                        padding: padding5,
                                                        child: Row(
                                                          children: [
                                                            InkWell(
                                                              onTap: () {
                                                                if (!quantityButtonPressed) {
                                                                  setState(() {
                                                                    quantityButtonPressed =
                                                                        true;
                                                                  });
                                                                  cartBloc.add(
                                                                      UpdateCartEvent(
                                                                    {
                                                                      'id_product':
                                                                          '${getstate.getCartModel.data!.cartDetails!.products![i].idProduct}',
                                                                      'id_product_attribute':
                                                                          '${getstate.getCartModel.data!.cartDetails!.products![i].idProductAttribute}',
                                                                      'qty':
                                                                          '${getstate.getCartModel.data!.cartDetails!.products![i].quantity! + 1}',
                                                                      'update':
                                                                          '1',
                                                                      'id_cart':
                                                                          '${getstate.getCartModel.data!.cartDetails!.idCart}',
                                                                    },
                                                                  ));

                                                                  Future.delayed(
                                                                      const Duration(
                                                                        seconds:
                                                                            2,
                                                                      ), () {
                                                                    setState(
                                                                        () {
                                                                      quantityButtonPressed =
                                                                          false;
                                                                    });
                                                                  });
                                                                } else {
                                                                  Future.delayed(
                                                                      const Duration(
                                                                        seconds:
                                                                            2,
                                                                      ), () {
                                                                    setState(
                                                                        () {
                                                                      quantityButtonPressed =
                                                                          false;
                                                                    });
                                                                  });
                                                                }
                                                              },
                                                              child: Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  boxShadow: [
                                                                    BoxShadow(
                                                                      color: Platform
                                                                              .isIOS
                                                                          ? Colors.white.withOpacity(
                                                                              0.5)
                                                                          : Colors
                                                                              .black
                                                                              .withOpacity(0.5),
                                                                      spreadRadius:
                                                                          1,
                                                                      blurRadius:
                                                                          1,
                                                                      blurStyle:
                                                                          BlurStyle
                                                                              .outer,
                                                                      offset: const Offset(
                                                                          0.5,
                                                                          0.5), // changes the position of the shadow
                                                                    ),
                                                                  ],
                                                                  border: Platform
                                                                          .isIOS
                                                                      ? Border
                                                                          .all(
                                                                          color: AppColors
                                                                              .kgrey
                                                                              .withOpacity(0.2),
                                                                        )
                                                                      : Border
                                                                          .all(
                                                                          color:
                                                                              AppColors.kTransparent,
                                                                        ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .only(
                                                                    topLeft: Radius
                                                                        .circular(
                                                                            1.h),
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                            1.h),
                                                                  ),
                                                                ),
                                                                height: 5.h,
                                                                width: 10.w,
                                                                child: Icon(
                                                                  Icons.add,
                                                                  color: AppColors
                                                                      .kgrey77,
                                                                ),
                                                              ),
                                                            ),
                                                            InkWell(
                                                              onTap: () {
                                                                if (getstate
                                                                        .getCartModel
                                                                        .data!
                                                                        .cartDetails!
                                                                        .products![
                                                                            i]
                                                                        .quantity! >
                                                                    1) {
                                                                  cartBloc.add(
                                                                    UpdateCartEvent(
                                                                      {
                                                                        'id_product':
                                                                            '${getstate.getCartModel.data!.cartDetails!.products![i].idProduct}',
                                                                        'id_product_attribute':
                                                                            '${getstate.getCartModel.data!.cartDetails!.products![i].idProductAttribute}',
                                                                        'qty':
                                                                            '${getstate.getCartModel.data!.cartDetails!.products![i].quantity! - 1}',
                                                                        'update':
                                                                            '1',
                                                                        'id_cart':
                                                                            '${getstate.getCartModel.data!.cartDetails!.idCart}',
                                                                      },
                                                                    ),
                                                                  );
                                                                }
                                                              },
                                                              child: Container(
                                                                height: 5.h,
                                                                width: 10.w,
                                                                decoration: BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Platform.isIOS
                                                                            ? Colors.white.withOpacity(0.5)
                                                                            : Colors.black.withOpacity(0.5),
                                                                        spreadRadius:
                                                                            1,
                                                                        blurRadius:
                                                                            1,
                                                                        blurStyle:
                                                                            BlurStyle.outer,
                                                                        offset: const Offset(
                                                                            0.5,
                                                                            0.5), // changes the position of the shadow
                                                                      ),
                                                                    ],
                                                                    border: Platform.isIOS
                                                                        ? Border.all(
                                                                            color:
                                                                                AppColors.kgrey.withOpacity(0.2),
                                                                          )
                                                                        : Border.all(
                                                                            color:
                                                                                AppColors.kTransparent,
                                                                          ),
                                                                    borderRadius: BorderRadius.only(
                                                                      topRight:
                                                                          Radius.circular(
                                                                              1.h),
                                                                      bottomRight:
                                                                          Radius.circular(
                                                                              1.h),
                                                                    )),
                                                                child: Icon(
                                                                  Icons.remove,
                                                                  color: AppColors
                                                                      .kgrey77,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                i ==
                                                        getstate
                                                                .getCartModel
                                                                .data!
                                                                .cartDetails!
                                                                .products!
                                                                .length -
                                                            1
                                                    ? Container()
                                                    : size1,
                                                i ==
                                                        getstate
                                                                .getCartModel
                                                                .data!
                                                                .cartDetails!
                                                                .products!
                                                                .length -
                                                            1
                                                    ? Container()
                                                    : Container(
                                                        color: AppColors
                                                            .kprofileBackgroundColor,
                                                        width: 100.w,
                                                        height: 1.h,
                                                      ),
                                                size1,
                                              ],
                                            ),
                                          ),

                                        /* -------------------------------------------------------------------------- */
                                        /*                                pAYMENT CARD                                */
                                        /* -------------------------------------------------------------------------- */

                                        Container(
                                          alignment: Alignment.center,
                                          color:
                                              AppColors.kprofileBackgroundColor,
                                          width: 100.w,
                                          height: 1.h,
                                        ),
                                        /* -------------------------------------------------------------------------- */
                                        /*                                Addresses CARD                                */
                                        /* -------------------------------------------------------------------------- */

                                        Container(
                                          alignment: Alignment.center,
                                          color:
                                              AppColors.kprofileBackgroundColor,
                                          width: 100.w,
                                          height: 4.h,
                                        ),
                                        /* -------------------------------------------------------------------------- */
                                        /*                                    COUPON                                     */
                                        /* -------------------------------------------------------------------------- */
                                        BlocListener<CouponBloc, CouponState>(
                                          bloc: couponBloc,
                                          listener: (context, cstate) {
                                            if (cstate is CouponApplySuccess) {
                                              cartBloc.add(GetCartEvent(
                                                  sharedPreferencesService
                                                      .getString("cart_Id")
                                                      .toString(),
                                                  context));
                                            } else if (cstate
                                                is CouponRemoveSuccess) {
                                              cartBloc.add(GetCartEvent(
                                                  sharedPreferencesService
                                                      .getString("cart_Id")
                                                      .toString(),
                                                  context));
                                            } else if (cstate is CouponError) {
                                              ShowSnackBar.showSnackBar(
                                                  context, cstate.Error);
                                            }
                                          },
                                          child: Container(
                                            width: 100.w,
                                            padding: padding5,
                                            color: AppColors
                                                .kprofileBackgroundColor,
                                            child: Column(
                                              children: [
                                                getstate
                                                        .getCartModel
                                                        .data!
                                                        .cartDetails!
                                                        .cartRule!
                                                        .isEmpty
                                                    ? Card(
                                                        child: Column(
                                                            children: [
                                                              Container(
                                                                color: AppColors
                                                                    .kwhite,
                                                                child: Column(
                                                                    children: [
                                                                      Padding(
                                                                        padding: EdgeInsets.fromLTRB(
                                                                            2.w,
                                                                            0,
                                                                            0.w,
                                                                            0),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            SizedBox(
                                                                              width: 70.w,
                                                                              child: TextFormField(
                                                                                controller: couponController,
                                                                                decoration: InputDecoration(
                                                                                  hintText: "Enter Coupon Code",
                                                                                  hintStyle: sans12light,
                                                                                  isDense: true,
                                                                                  border: const OutlineInputBorder(borderSide: BorderSide.none),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            InkWell(
                                                                              onTap: () {
                                                                                FocusScope.of(context).unfocus();

                                                                                couponBloc.add(ApplyCouponEvent({
                                                                                  'id_cart': getstate.getCartModel.data!.cartDetails!.idCart.toString(),
                                                                                  'coupon_code': couponController.text,
                                                                                }));
                                                                                couponController.clear();
                                                                              },
                                                                              child: Text(
                                                                                "Apply",
                                                                                style: sans12bold.copyWith(color: AppColors.kblue),
                                                                              ),
                                                                            )
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      const Divider(),
                                                                      ListTile(
                                                                        onTap:
                                                                            () {
                                                                          voucherBloc
                                                                              .add(GetVoucherList());
                                                                          showModalBottomSheet<void>(
                                                                              backgroundColor: AppColors.kwhite,
                                                                              context: context,
                                                                              builder: (BuildContext context) {
                                                                                return Column(
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    size5,
                                                                                    Container(
                                                                                      color: AppColors.kprofileBackgroundColor,
                                                                                      width: 100.w,
                                                                                      height: 5.h,
                                                                                      child: Center(
                                                                                        child: Text(
                                                                                          "Vouchers",
                                                                                          style: sans12bold,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Expanded(
                                                                                      // height: 70.h,
                                                                                      child: SingleChildScrollView(
                                                                                        child: Column(
                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                          children: [
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Text(
                                                                                                "Coupon Codes",
                                                                                                style: sans12bold,
                                                                                              ),
                                                                                            ),
                                                                                            size2,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Divider(
                                                                                                color: AppColors.kprofileBackgroundColor,
                                                                                              ),
                                                                                            ),
                                                                                            BlocBuilder<VoucherBloc, VoucherState>(
                                                                                              bloc: voucherBloc,
                                                                                              builder: (context, state) {
                                                                                                if (state is GetVoucherError) {
                                                                                                  return SizedBox(
                                                                                                    height: 7.h,
                                                                                                    child: Center(
                                                                                                      child: Text(
                                                                                                        AppStrings().noVoucherAvailable,
                                                                                                        style: TextStyle(
                                                                                                          color: AppColors.kgrey77,
                                                                                                          fontSize: 12.sp,
                                                                                                          fontFamily: 'Calibri',
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  );
                                                                                                } else if (state is GetVoucherListSuccess) {
                                                                                                  log("length is ${state.voucherListModel.data!.discountList!.length}");
                                                                                                  return state.voucherListModel.data!.discountList!.isEmpty
                                                                                                      ? SizedBox(
                                                                                                          height: 7.h,
                                                                                                          child: Center(
                                                                                                            child: Text(
                                                                                                              AppStrings().noVoucherAvailable,
                                                                                                              style: TextStyle(
                                                                                                                color: AppColors.kgrey77,
                                                                                                                fontSize: 12.sp,
                                                                                                                fontFamily: 'Calibri',
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        )
                                                                                                      : Column(
                                                                                                          children: [
                                                                                                            for (int i = 0; i < state.voucherListModel.data!.discountList!.length; i++)
                                                                                                              VoucherWidget(
                                                                                                                name: state.voucherListModel.data!.discountList![i].name.toString(),
                                                                                                                code: state.voucherListModel.data!.discountList![i].code.toString(),
                                                                                                                condition: state.voucherListModel.data!.discountList![i].voucherMinimal.toString(),
                                                                                                                date: state.voucherListModel.data!.discountList![i].voucherDate.toString(),
                                                                                                              ),
                                                                                                          ],
                                                                                                        );
                                                                                                  // }
                                                                                                }
                                                                                                return const SizedBox();
                                                                                              },
                                                                                            ),
                                                                                            size3,
                                                                                            Container(
                                                                                              color: AppColors.kprofileBackgroundColor,
                                                                                              width: 100.w,
                                                                                              height: 4.h,
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Text(
                                                                                                "Bank Offers",
                                                                                                style: sans12bold,
                                                                                              ),
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: ClipRRect(
                                                                                                borderRadius: BorderRadius.circular(15),
                                                                                                child: Image.asset('assets/iconsuo/adcb.png'),
                                                                                              ),
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: ClipRRect(
                                                                                                borderRadius: BorderRadius.circular(15),
                                                                                                child: Image.asset('assets/iconsuo/liv.png'),
                                                                                              ),
                                                                                            ),
                                                                                            size12,
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                );
                                                                              });
                                                                          // nextScreen(
                                                                          //     context,
                                                                          //     const VouchersScreen());
                                                                        },
                                                                        leading:
                                                                            Image.asset(
                                                                          Appimages
                                                                              .coupon_logo,
                                                                          height:
                                                                              20.sp,
                                                                        ),
                                                                        title:
                                                                            Text(
                                                                          "View Available Offers",
                                                                          style: sans12light.copyWith(
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.kblue),
                                                                        ),
                                                                        trailing:
                                                                            Icon(
                                                                          size:
                                                                              2.h,
                                                                          Icons
                                                                              .arrow_forward_ios,
                                                                          color:
                                                                              AppColors.kblue,
                                                                        ),
                                                                      ),
                                                                    ]),
                                                              ),
                                                            ]),
                                                      )
                                                    : Card(
                                                        child: Column(
                                                            children: [
                                                              Container(
                                                                color: AppColors
                                                                    .kwhite,
                                                                child: Column(
                                                                    children: [
                                                                      ListTile(
                                                                        title:
                                                                            Row(
                                                                          children: [
                                                                            Flexible(
                                                                              child: Text(
                                                                                getstate.getCartModel.data!.cartDetails!.cartRule![0].code.toString(),
                                                                                style: TextStyle(fontFamily: 'Calibri', fontSize: 12.sp, fontWeight: FontWeight.w700, color: AppColors.kred),
                                                                              ),
                                                                            ),
                                                                            SizedBox(
                                                                              width: 3.w,
                                                                            ),
                                                                            CircleAvatar(
                                                                              backgroundColor: AppColors.kred,
                                                                              radius: 10.sp,
                                                                              child: Icon(
                                                                                size: 10.sp,
                                                                                Icons.done,
                                                                                color: AppColors.kwhite,
                                                                              ),
                                                                            )
                                                                          ],
                                                                        ),
                                                                        trailing:
                                                                            InkWell(
                                                                          onTap:
                                                                              () {
                                                                            couponBloc.add(RemoveCouponEvent({
                                                                              'id_cart': getstate.getCartModel.data!.cartDetails!.idCart.toString(),
                                                                              'id_cart_rule': getstate.getCartModel.data!.cartDetails!.cartRule![0].idCartRule.toString(),
                                                                            }));
                                                                          },
                                                                          child:
                                                                              Text(
                                                                            "Remove",
                                                                            style:
                                                                                sans12bold.copyWith(color: AppColors.kred),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      const Divider(),
                                                                      ListTile(
                                                                        onTap:
                                                                            () {
                                                                          voucherBloc
                                                                              .add(GetVoucherList());
                                                                          showModalBottomSheet<void>(
                                                                              backgroundColor: AppColors.kwhite,
                                                                              context: context,
                                                                              builder: (BuildContext context) {
                                                                                return Column(
                                                                                  children: [
                                                                                    size5,
                                                                                    Container(
                                                                                      color: AppColors.kprofileBackgroundColor,
                                                                                      width: 100.w,
                                                                                      height: 4.h,
                                                                                      child: Center(
                                                                                        child: Text(
                                                                                          "Vouchers",
                                                                                          style: sans12bold,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Expanded(
                                                                                      child: SingleChildScrollView(
                                                                                        child: Column(
                                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                                          children: [
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Text(
                                                                                                "Coupon Codes",
                                                                                                style: sans12bold,
                                                                                              ),
                                                                                            ),
                                                                                            size2,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Divider(
                                                                                                color: AppColors.kprofileBackgroundColor,
                                                                                              ),
                                                                                            ),
                                                                                            BlocBuilder<VoucherBloc, VoucherState>(
                                                                                              bloc: voucherBloc,
                                                                                              builder: (context, state) {
                                                                                                if (state is GetVoucherError) {
                                                                                                  return const CircularProgressIndicator();
                                                                                                } else if (state is GetVoucherError) {
                                                                                                  return SizedBox(
                                                                                                    height: 7.h,
                                                                                                    child: Center(
                                                                                                      child: Text(
                                                                                                        AppStrings().noVoucherAvailable,
                                                                                                        style: TextStyle(
                                                                                                          color: AppColors.kgrey77,
                                                                                                          fontSize: 12.sp,
                                                                                                          fontFamily: 'Calibri',
                                                                                                        ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  );
                                                                                                } else if (state is GetVoucherListSuccess) {
                                                                                                  log("length is ${state.voucherListModel.data!.discountList!.length}");
                                                                                                  return state.voucherListModel.data!.discountList!.isEmpty
                                                                                                      ? SizedBox(
                                                                                                          height: 7.h,
                                                                                                          child: Center(
                                                                                                            child: Text(
                                                                                                              AppStrings().noVoucherAvailable,
                                                                                                              style: TextStyle(
                                                                                                                color: AppColors.kgrey77,
                                                                                                                fontSize: 12.sp,
                                                                                                                fontFamily: 'Calibri',
                                                                                                              ),
                                                                                                            ),
                                                                                                          ),
                                                                                                        )
                                                                                                      : Column(
                                                                                                          children: [
                                                                                                            for (int i = 0; i < state.voucherListModel.data!.discountList!.length; i++)
                                                                                                              VoucherWidget(
                                                                                                                name: state.voucherListModel.data!.discountList![i].name.toString(),
                                                                                                                code: state.voucherListModel.data!.discountList![i].code.toString(),
                                                                                                                condition: state.voucherListModel.data!.discountList![i].voucherMinimal.toString(),
                                                                                                                date: state.voucherListModel.data!.discountList![i].voucherDate.toString(),
                                                                                                              )
                                                                                                          ],
                                                                                                        );
                                                                                                  // }
                                                                                                }
                                                                                                return const SizedBox();
                                                                                              },
                                                                                            ),
                                                                                            size3,
                                                                                            Container(
                                                                                              color: AppColors.kprofileBackgroundColor,
                                                                                              width: 100.w,
                                                                                              height: 4.h,
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: Text(
                                                                                                "Bank Offers",
                                                                                                style: sans12bold,
                                                                                              ),
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: ClipRRect(
                                                                                                borderRadius: BorderRadius.circular(15),
                                                                                                child: Image.asset('assets/iconsuo/adcb.png'),
                                                                                              ),
                                                                                            ),
                                                                                            size3,
                                                                                            Padding(
                                                                                              padding: padding5,
                                                                                              child: ClipRRect(
                                                                                                borderRadius: BorderRadius.circular(15),
                                                                                                child: Image.asset('assets/iconsuo/liv.png'),
                                                                                              ),
                                                                                            ),
                                                                                            size12,
                                                                                          ],
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                );
                                                                              });
                                                                        },
                                                                        leading:
                                                                            Image.asset(
                                                                          Appimages
                                                                              .coupon_logo,
                                                                          height:
                                                                              3.h,
                                                                        ),
                                                                        title:
                                                                            Text(
                                                                          "View Available Offers",
                                                                          style: sans12light.copyWith(
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.kblue),
                                                                        ),
                                                                        trailing:
                                                                            Icon(
                                                                          size:
                                                                              10.sp,
                                                                          Icons
                                                                              .arrow_forward_ios,
                                                                          color:
                                                                              AppColors.kblue,
                                                                        ),
                                                                      ),
                                                                    ]),
                                                              ),
                                                            ]),
                                                      ),
                                                size3,

                                                /* -------------------------------------------------------------------------- */
                                                /*                                 Totals Card                                */
                                                /* -------------------------------------------------------------------------- */
                                                Card(
                                                  child: Column(children: [
                                                    Container(
                                                      color: AppColors.kwhite,
                                                      child: Column(children: [
                                                        ListTile(
                                                          title: Text(
                                                            "SubTotal",
                                                            style: sans10light,
                                                          ),
                                                          trailing: Text(
                                                            getstate
                                                                    .getCartModel
                                                                    .data
                                                                    ?.cartDetails
                                                                    ?.subTotal
                                                                    .toString() ??
                                                                "0",
                                                            style: sans12bold,
                                                          ),
                                                        ),
                                                        ListTile(
                                                          title: Text(
                                                            "Shipping & Handling Cost",
                                                            style: sans10light,
                                                          ),
                                                          trailing: Text(
                                                            getstate
                                                                    .getCartModel
                                                                    .data
                                                                    ?.cartDetails
                                                                    ?.shippingPrice
                                                                    .toString() ??
                                                                "0",
                                                            style: sans12bold,
                                                          ),
                                                        ),
                                                        getstate
                                                                .getCartModel
                                                                .data!
                                                                .cartDetails!
                                                                .cartRule!
                                                                .isNotEmpty
                                                            ? ListTile(
                                                                title: Text(
                                                                    "Coupon Applied",
                                                                    style: sans12bold
                                                                        .copyWith(
                                                                      color: AppColors
                                                                          .couponBlue,
                                                                    )),
                                                                trailing: Text(
                                                                    getstate
                                                                            .getCartModel
                                                                            .data
                                                                            ?.cartDetails
                                                                            ?.discountAmount
                                                                            .toString() ??
                                                                        "0",
                                                                    style: sans12bold
                                                                        .copyWith(
                                                                      color: AppColors
                                                                          .couponBlue,
                                                                    )),
                                                              )
                                                            : const SizedBox(),
                                                        const Divider(),
                                                        ListTile(
                                                          title: Text(
                                                            "Total",
                                                            style: sans10light,
                                                          ),
                                                          trailing: Text(
                                                            getstate
                                                                    .getCartModel
                                                                    .data
                                                                    ?.cartDetails
                                                                    ?.totalPrice
                                                                    .toString() ??
                                                                "0",
                                                            style: sans12bold,
                                                          ),
                                                        ),
                                                      ]),
                                                    )
                                                  ]),
                                                ),
                                              ],
                                            ),
                                            // }),
                                          ),
                                        ),
                                        Container(
                                          alignment: Alignment.center,
                                          color:
                                              AppColors.kprofileBackgroundColor,
                                          width: 100.w,
                                          height: 3.h,
                                        ),
                                        size1,
                                      ],
                                    )
                                  : Container(
                                      height: 50.h,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Cart is empty. Please add item to cart",
                                        style: sans12light,
                                      ),
                                    ),
                              // RelatedProductWidget(relatedProducts: ,),

                              SizedBox(
                                height: 1.h,
                              ),
                            ]),
                      ),
                    );
                  } else if (getstate is CartError) {
                    return Center(
                      child: Container(
                          alignment: Alignment.center,
                          height: Platform.isAndroid ? 70.h : 65.h,
                          child: Text(
                            "Cart is empty. Please add item to cart",
                            style: sans12light,
                          )),
                    );
                  }
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          size3,
                          const CircularProgressIndicator(),
                        ],
                      )
                    ],
                  );
                },
              ),
              BlocBuilder<CartBloc, CartState>(
                bloc: cartBloc,
                buildWhen: (previous, current) {
                  if (current is GetCartSuccess) {
                    return true;
                  } else if (current is CartError) {
                    return true;
                  } else {
                    return false;
                  }
                },
                builder: (context, getstate) {
                  if (getstate is GetCartSuccess) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        size2,
                        sharedPreferencesService.getString('loginToken').isEmpty
                            ? Container()
                            : Padding(
                                padding: padding5,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      getstate.getCartModel.data?.cartDetails
                                                  ?.products?.length ==
                                              1
                                          ? "${getstate.getCartModel.data?.cartDetails?.products!.length ?? 0} Item"
                                          : "${getstate.getCartModel.data?.cartDetails?.products!.length ?? 0} Items",
                                      style: sans12bold,
                                    ),
                                    getstate.getCartModel.data!.cartDetails ==
                                            null
                                        ? const SizedBox()
                                        : BlocListener<SaveCartBloc,
                                            SaveCartState>(
                                            bloc: saveCartBloc,
                                            listener: (context, saveState) {
                                              if (saveState
                                                  is SaveCartSuccess) {
                                                ShowSnackBar.showSnackBar(
                                                  context,
                                                  "Cart Saved Successfully!",
                                                );
                                              } else if (saveState
                                                  is SaveCartError) {
                                                ShowSnackBar.showSnackBar(
                                                  context,
                                                  saveState.error,
                                                );
                                              }
                                            },
                                            child: InkWell(
                                              onTap: () {
                                                cartNameController.clear();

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
                                                        titleTextStyle:
                                                            sans12bold,
                                                        surfaceTintColor:
                                                            AppColors.kwhite,
                                                        backgroundColor:
                                                            AppColors.kwhite,
                                                        title: Text(
                                                          'Enter Cart Name',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: sans12light
                                                              .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                        ),
                                                        content: StatefulBuilder(
                                                            builder: (BuildContext
                                                                    context,
                                                                StateSetter
                                                                    setState) {
                                                          return SizedBox(
                                                            height: 20.h,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                sizeMinor,
                                                                SizedBox(
                                                                  width: 90.w,
                                                                  child:
                                                                      TextField(
                                                                    style:
                                                                        sans10light,
                                                                    controller:
                                                                        cartNameController,
                                                                    onChanged:
                                                                        (s) {
                                                                      setState(
                                                                          () {});
                                                                    },
                                                                    onSubmitted:
                                                                        (value) {},
                                                                    decoration:
                                                                        InputDecoration(
                                                                      focusedBorder: OutlineInputBorder(
                                                                          borderSide: cartNameController.text.length < 4
                                                                              ? BorderSide(color: AppColors.kred)
                                                                              : BorderSide(
                                                                                  color: AppColors.kblue, // Set the border color when focused
                                                                                )),
                                                                      hintStyle:
                                                                          sans9,
                                                                      fillColor:
                                                                          AppColors
                                                                              .kprofileBackgroundColor,
                                                                      contentPadding: EdgeInsets.only(
                                                                          left: 2
                                                                              .w,
                                                                          top: 1
                                                                              .h,
                                                                          bottom:
                                                                              1.h),
                                                                      border: OutlineInputBorder(
                                                                          borderSide: cartNameController.text.length < 4
                                                                              ? BorderSide(color: AppColors.kred)
                                                                              : BorderSide(color: AppColors.kgrey77)),
                                                                      isDense:
                                                                          true,
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  height: 1.h,
                                                                ),
                                                                const Text(
                                                                  "Cart Name must be atleast 4 characters long",
                                                                ),
                                                                SizedBox(
                                                                  height: 2.5.h,
                                                                ),
                                                                BlueRectangleButton2(
                                                                  title: 'Save',
                                                                  ontap: () {
                                                                    FocusScope.of(
                                                                            context)
                                                                        .unfocus();

                                                                    if (cartNameController
                                                                            .text
                                                                            .length <
                                                                        4) {
                                                                    } else if (cartNameController
                                                                            .text
                                                                            .length >
                                                                        25) {
                                                                      ShowSnackBar
                                                                          .showSnackBar(
                                                                        context,
                                                                        'Cart Name too long',
                                                                      );
                                                                    } else {
                                                                      saveCartBloc.add(SaveCartDataEvent(
                                                                          getstate
                                                                              .getCartModel
                                                                              .data!
                                                                              .cartDetails!
                                                                              .idCart
                                                                              .toString(),
                                                                          cartNameController
                                                                              .text));
                                                                      Navigator.pop(
                                                                          context);
                                                                      cartNameController
                                                                          .clear();
                                                                    }
                                                                  },
                                                                  color:
                                                                      AppColors
                                                                          .kred,
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        }),
                                                      );
                                                    });
                                              },
                                              child: Text("Save your cart",
                                                  style: TextStyle(
                                                      fontFamily: 'Calibri',
                                                      fontSize: 10.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: AppColors.kblue,
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          AppColors.kblue)),
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                        size1,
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
                                      getstate.getCartModel.data?.cartDetails
                                              ?.totalPrice
                                              .toString() ??
                                          "AED 0.00",
                                      style: sans12bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        size1,
                        BlueRectangleButton(
                            image: true,
                            ontap: () {
                              setState(() {
                                _outOfStock = false;
                              });
                              for (var i = 0;
                                  i <
                                      getstate.getCartModel.data!.cartDetails!
                                          .products!.length;
                                  i++) {
                                if (getstate.getCartModel.data!.cartDetails!
                                        .products![i].inStock ==
                                    false) {
                                  setState(() {
                                    _outOfStock = true;
                                  });
                                } else {}
                              }
                              if (getstate.getCartModel.data!.cartDetails ==
                                  null) {
                                ShowSnackBar.showSnackBar(
                                    context, "Please Add Items in Your cart");
                              } else if (sharedPreferencesService
                                  .getString('loginToken')
                                  .isEmpty) {
                                pushScreen(context,
                                    screen: const LoginHomeScreen(),
                                    withNavBar: false);
                                cartBloc.add(GetCartEvent(
                                    sharedPreferencesService
                                        .getString('cart_Id'),
                                    context));
                                // });
                              } else if (_outOfStock) {
                                ShowSnackBar.showSnackBar(context,
                                    "One or more items in your cart out of stock");
                              } else {
                                nextScreen(
                                  context,
                                  ChekOutScreen(
                                    cartId: getstate
                                        .getCartModel.data!.cartDetails!.idCart
                                        .toString(),
                                    isback: true,
                                    fromReOrder: false,
                                  ),
                                );
                              }
                            },
                            title: "CHECKOUT",
                            color: AppColors.kEmailButtonBlue),
                      ],
                    );
                  }
                  return const SizedBox();
                },
              ),
              BlocListener<WishlishtBloc, WishlistState>(
                  bloc: wishlishtBloc,
                  listener: ((context, state) {
                    if (state is AddToWishlistSuccess) {
                      ShowSnackBar.showSnackBar(
                          context, "Item successfully moved to wishlist");
                    }
                  }),
                  child: Container()),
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
      ))),
    );
  }
}

class LogoAndBackWidget extends StatelessWidget {
  const LogoAndBackWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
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
    );
  }
}

class Debouncer {
  final int milliseconds;
  Timer? _timer;
  Debouncer({required this.milliseconds});
  void run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}
