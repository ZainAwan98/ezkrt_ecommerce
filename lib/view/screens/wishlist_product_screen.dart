/*
 * File: wishlist_product_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/Widgets/Registration/blue_rectangle_button.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/api_urls.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';

class WishListProductScreen extends StatefulWidget {
  // final WishlistProductsModel wishlistProductsModel;
  final String wishlistId;
  final String wishlistName;

  const WishListProductScreen({
    super.key,
    // required this.wishlixstProductsModel,
    required this.wishlistId,
    required this.wishlistName,
  });

  @override
  State<WishListProductScreen> createState() => _WishListProductScreenState();
}

class _WishListProductScreenState extends State<WishListProductScreen> {
  final controller = persistentTabControllerSingleton.controller;
  WishlishtBloc wishlishtBloc = WishlishtBloc();
  GlobalKey<RefreshIndicatorState> refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  CartBloc cartBloc = CartBloc();
  bool _isAddingToCart = false;
  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    wishlishtBloc.add(GetWishListProducts(widget.wishlistId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.anywhere,
      strokeWidth: 2,
      key: refreshIndicatorKey,
      onRefresh: () {
        return Future.delayed(const Duration(seconds: 1), () {
          wishlishtBloc.add(GetWishListProducts(widget.wishlistId));
        });
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              BlocConsumer<WishlishtBloc, WishlistState>(
                listener: (context, state) {},
                builder: (context, state) {
                  return Column(children: [
                    SizedBox(
                      height: 1.h,
                    ),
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
                          SizedBox(
                            width: 5.w,
                          ),
                          Image.asset(
                            "assets/icons/ezkrt_logo.png",
                            height: 6.h,
                          )
                        ],
                      ),
                    ),
                    size1,
                    CustomNameBar(
                      title: widget.wishlistName.toUpperCase(),
                    ),
                    size2,
                    Expanded(
                      child: SingleChildScrollView(
                        child: BlocConsumer<WishlishtBloc, WishlistState>(
                          bloc: wishlishtBloc,
                          buildWhen: ((previous, current) {
                            if (current is WishlistProductsSuccess) {
                              return true;
                            } else {
                              return false;
                            }
                          }),
                          listener: (context, state) {
                            if (state is DeleteWishlistProductSuccess) {
                              wishlishtBloc
                                  .add(GetWishListProducts(widget.wishlistId));
                            } else if (state is CartFromWishlistLoading) {
                              setState(() {
                                _isAddingToCart = true;
                              });
                            } else if (state is CartFromWishlistSuccess) {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ShowSnackBar.showSnackBar(
                                  context, 'Successfully added to cart');
                              cartBloc.add(
                                GetCartEvent(
                                    sharedPreferencesService
                                        .getString('cart_Id')
                                        .toString(),
                                    context),
                              );

                              controller.jumpToTab(3);
                              setState(() {
                                _isAddingToCart = false;
                              });
                            } else if (state is WishlistError) {
                              ScaffoldMessenger.of(context).clearSnackBars();
                              if (state.error == "null") {
                              } else {
                                ShowSnackBar.showSnackBar(
                                    context, state.error.toString());
                              }

                              setState(() {
                                _isAddingToCart = false;
                              });
                            }
                          },
                          builder: (context, state) {
                            if (state is WishlistProductsSuccess) {
                              return state.wishlistProductsModel.data!
                                      .productList!.isEmpty
                                  ? SizedBox(
                                      height: 80.h,
                                      child: Center(
                                        child: Text(
                                          "Sorry, No Item Found in this Wishlist ",
                                          style: sans12light,
                                        ),
                                      ),
                                    )
                                  : Column(
                                      children: [
                                        for (int i = 0;
                                            i <
                                                state.wishlistProductsModel
                                                    .data!.productList!.length;
                                            i++)
                                          InkWell(
                                            onTap: () {
                                              nextScreen(
                                                  context,
                                                  ProductDetailScreen(
                                                    productID: state
                                                        .wishlistProductsModel
                                                        .data!
                                                        .productList![i]
                                                        .idProduct
                                                        .toString(),
                                                    body: const {},
                                                  ));
                                            },
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 5.w,
                                                      right: 5.w,
                                                      top: 1.h),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      CachedNetworkImage(
                                                        imageUrl: state
                                                            .wishlistProductsModel
                                                            .data!
                                                            .productList![i]
                                                            .image
                                                            .toString(),
                                                        httpHeaders: ApiHeaders
                                                            .apiHeaders,
                                                        height: 10.h,
                                                        fit: BoxFit.fill,
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Image.asset(
                                                          "assets/icons/no_photo_available.jpeg",
                                                        ),
                                                      ),
                                                      size2,
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          SizedBox(
                                                            width: 55.w,
                                                            child: Text(
                                                              state
                                                                  .wishlistProductsModel
                                                                  .data!
                                                                  .productList![
                                                                      i]
                                                                  .name
                                                                  .toString(),
                                                              maxLines: 2,
                                                              style: sans12bold,
                                                            ),
                                                          ),
                                                          state
                                                                      .wishlistProductsModel
                                                                      .data!
                                                                      .productList![
                                                                          i]
                                                                      .omaDiscount!
                                                                      .productPrice !=
                                                                  null
                                                              ? Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          state
                                                                              .wishlistProductsModel
                                                                              .data!
                                                                              .productList![i]
                                                                              .omaDiscount!
                                                                              .productPrice
                                                                              .toString(),
                                                                          style: TextStyle(
                                                                              fontSize: 8.sp,
                                                                              color: AppColors.kgrey77,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontFamily: 'Calibri',
                                                                              decoration: TextDecoration.lineThrough),
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              3.w,
                                                                        ),
                                                                        Text(
                                                                          state
                                                                              .wishlistProductsModel
                                                                              .data!
                                                                              .productList![i]
                                                                              .omaDiscount!
                                                                              .discountPrice
                                                                              .toString(),
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AppColors.kgrey77,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily:
                                                                                'Calibri',
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "${state.wishlistProductsModel.data!.productList![i].omaDiscount!.couponValue} OFF",
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AppColors.kgrey77,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily:
                                                                                'Calibri',
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                          ' | ',
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AppColors.kgrey77,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontFamily:
                                                                                'Calibri',
                                                                          ),
                                                                        ),
                                                                        Container(
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal: 4,
                                                                              vertical: 2), // Adjust padding as needed
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                Color(
                                                                              AppColors.getColorFromHex(state.wishlistProductsModel.data!.productList![i].omaDiscount!.bgColorCode.toString()),
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(5), // Adjust the radius for roundness
                                                                          ),
                                                                          child:
                                                                              Text(
                                                                            'Code: ${state.wishlistProductsModel.data!.productList![i].omaDiscount!.couponCode.toString()}',
                                                                            style:
                                                                                TextStyle(
                                                                              fontSize: 10.sp,
                                                                              color: Color(
                                                                                AppColors.getColorFromHex(state.wishlistProductsModel.data!.productList![i].omaDiscount!.textColorCode.toString()),
                                                                              ),
                                                                              fontWeight: FontWeight.bold,
                                                                              fontFamily: 'Calibri',
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                )
                                                              : Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    SizedBox(
                                                                      width:
                                                                          30.w,
                                                                      child:
                                                                          Text(
                                                                        "${state.wishlistProductsModel.data!.productList![i].discountedPrice}",
                                                                        style:
                                                                            sans12light,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                          state
                                                                      .wishlistProductsModel
                                                                      .data!
                                                                      .productList![
                                                                          i]
                                                                      .hasDiscount ==
                                                                  true
                                                              ? SizedBox(
                                                                  width: 60.w,
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Text(
                                                                        state
                                                                            .wishlistProductsModel
                                                                            .data!
                                                                            .productList![i]
                                                                            .price
                                                                            .toString(),
                                                                        style: sans12bold
                                                                            .copyWith(
                                                                          color:
                                                                              AppColors.kred,
                                                                          fontSize:
                                                                              9.sp,
                                                                          decoration:
                                                                              TextDecoration.lineThrough,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )
                                                              : Container(),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                size1,
                                                Padding(
                                                  padding: padding5,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    // crossAxisAlignment:
                                                    //     CrossAxisAlignment.start,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          wishlishtBloc.add(
                                                              DeleteProductFromWishList({
                                                            'id_product': state
                                                                .wishlistProductsModel
                                                                .data!
                                                                .productList![i]
                                                                .idProduct
                                                                .toString(),
                                                            'id_product_attribute': state
                                                                .wishlistProductsModel
                                                                .data!
                                                                .productList![i]
                                                                .idProductAttribute
                                                                .toString(),
                                                            'id_wishlist':
                                                                widget
                                                                    .wishlistId,
                                                          }));
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(4),
                                                          decoration: BoxDecoration(
                                                              border:
                                                                  Border.all(),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5)),
                                                          height: 4.h,
                                                          child: Row(
                                                            children: [
                                                              Icon(
                                                                Icons.delete,
                                                                size: 11.sp,
                                                                color: AppColors
                                                                    .kgrey,
                                                              ),
                                                              SizedBox(
                                                                width: 2.w,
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
                                                          wishlishtBloc.add(
                                                            CartFromWishlist({
                                                              'id_wishlist':
                                                                  widget
                                                                      .wishlistId,
                                                              'id_wishlist_product': state
                                                                  .wishlistProductsModel
                                                                  .data!
                                                                  .productList![
                                                                      i]
                                                                  .idWishlistProduct
                                                                  .toString(),
                                                            }, cartfromWishlistEndpoint),
                                                          );
                                                        },
                                                        child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              color: AppColors
                                                                  .kgreen,
                                                            ),
                                                            height: 5.h,
                                                            width: 32.w,
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Icon(
                                                                  CupertinoIcons
                                                                      .cart,
                                                                  color: AppColors
                                                                      .kwhite,
                                                                ),
                                                                SizedBox(
                                                                  width: 2.w,
                                                                ),
                                                                Text(
                                                                  "Add To Cart",
                                                                  style: sans10light
                                                                      .copyWith(
                                                                          color:
                                                                              AppColors.kwhite),
                                                                )
                                                              ],
                                                            )),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                size1,
                                                Container(
                                                  color: AppColors
                                                      .kprofileBackgroundColor,
                                                  width: 100.w,
                                                  height: 1.h,
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    );
                            }
                            return const CircularProgressIndicator();
                          },
                        ),
                      ),
                    ),
                    size2,
                    BlueRectangleButton(
                      image: true,
                      ontap: () {
                        setState(() {
                          _isAddingToCart = true;
                        });
                        wishlishtBloc.add(
                          CartFromWishlist({
                            'id_wishlist': widget.wishlistId,
                          }, allItemsTocartfromWishlistEndpoint),
                        );
                      },
                      title: 'Add All To Cart',
                      color: AppColors.kgreen,
                    ),
                  ]);
                },
              ),
              _isAddingToCart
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
          ),
        ),
      ),
    );
  }
}
