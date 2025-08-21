/*
 * File: wishlist_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Models/get_wishlist_model.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/Widgets/Registration/blue_rectangle_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/api_urls.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import 'wishlist_product_screen.dart';

class WishListScreen extends StatefulWidget {
  bool isBackButton;
  WishListScreen({
    super.key,
    this.isBackButton = true,
  });

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  final tabController = persistentTabControllerSingleton.controller;
  WishlishtBloc wishlishBloc = WishlishtBloc();
  TextEditingController controller = TextEditingController();
  TextEditingController renameController = TextEditingController();
  WishlishtBloc wishlistProductsBloc = WishlishtBloc();
  String wishlistiid = "";
  String wishlistName = "";
  CartBloc _cartBloc = CartBloc();
  bool loading = false;
  bool _isloadingforWishlist = true;
  bool _isAddingtoCart = false;
  final ScrollController _scrollController = ScrollController();
  int _pageNumber = 1;
  int _totalPages = 1;
  bool _shouldShowMessage = true;
  bool _isAtBottom = false;
  final List<String> _wishListNames = [];
  final List<WishList> _allWishLists = [];
  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _pageNumber++;
      if (_pageNumber <= _totalPages) {
        setState(() {
          _isAtBottom = true;
        });
        wishlishBloc.add(GetWishList(pageNumber: _pageNumber));
      }
    } else {
      setState(() {
        _isloadingforWishlist = false;
        _isAtBottom = false;
      });
    }
  }

  @override
  void initState() {
    _cartBloc = BlocProvider.of<CartBloc>(context);
    _scrollController.addListener(_scrollListener);
    wishlishBloc.add(GetWishList(pageNumber: _pageNumber));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      notificationPredicate: defaultScrollNotificationPredicate,
      triggerMode: RefreshIndicatorTriggerMode.anywhere,
      onRefresh: () {
        _allWishLists.clear();
        setState(() {
          _isloadingforWishlist = true;
          _pageNumber = 1;
        });
        wishlishBloc.add(GetWishList(pageNumber: _pageNumber));

        return Future.delayed(const Duration(seconds: 1), () {});
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Column(children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    children: [
                      widget.isBackButton
                          ? InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Icon(
                                Icons.arrow_back,
                                size: 5.h,
                              ),
                            )
                          : const SizedBox(),
                      SizedBox(
                        width: 5.w,
                      ),
                      Image.asset(
                        "assets/icons/ezkrt_logo.png",
                        height: 6.h,
                      ),
                    ],
                  ),
                ),
                size1,
                CustomNameBar(title: "YOUR SAVED WISHLISTS"),
                size2,
                BlocListener<WishlishtBloc, WishlistState>(
                  bloc: wishlishBloc,
                  listener: (context, state) {
                    if (state is CreateWishlistSuccess) {
                      controller.clear();
                      _allWishLists.clear();

                      wishlishBloc.add(
                        GetWishList(pageNumber: _pageNumber),
                      );
                      setState(() {
                        _isAtBottom = false;
                        _shouldShowMessage = false;
                      });
                    }
                  },
                  child: Padding(
                    padding: padding5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 55.w,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(0.8.h),
                              color: AppColors.kgrey.withOpacity(0.05),
                            ),
                            child: TextField(
                              style: sans12light,
                              controller: controller,
                              onSubmitted: (value) {
                                FocusScope.of(context)
                                    .requestFocus(FocusNode());
                                // wishlishBloc.add(CreateWishlist(controller.text));
                              },
                              decoration: InputDecoration(
                                filled: true,
                                hintText: "Create a new wishlist",
                                hintStyle: sans10light,
                                fillColor:
                                    AppColors.klightgrey.withOpacity(0.2),
                                contentPadding: EdgeInsets.only(
                                    left: 2.w, top: 1.h, bottom: 1.h),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            if (controller.text.isEmpty) {
                              FocusScope.of(context).requestFocus(FocusNode());
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ShowSnackBar.showSnackBar(
                                  context, 'Please enter a wishlist name');
                            } else if (controller.text.length < 4) {
                              FocusScope.of(context).requestFocus(FocusNode());
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ShowSnackBar.showSnackBar(context,
                                  'Wishlist Name must be atleast 4 characters long');
                            } else if (_wishListNames
                                .contains(controller.text.toString())) {
                              FocusScope.of(context).requestFocus(FocusNode());
                              ShowSnackBar.showSnackBar(context,
                                  'Wishlist with same name already exists');
                            } else {
                              FocusScope.of(context).requestFocus(FocusNode());
                              _pageNumber = 1;
                              wishlishBloc.add(
                                CreateWishlist(controller.text),
                              );

                              setState(() {
                                _isAtBottom = true;
                                controller.clear();
                                loading = true;
                                Future.delayed(const Duration(seconds: 5),
                                    () => loading = false);
                              });
                            }
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(top: 1.h, bottom: 1.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: AppColors.kblue,
                            ),
                            // height: 7.5.h,
                            width: 27.w,
                            child: Text(
                              "SAVE",
                              style: sans10light.copyWith(
                                  color: AppColors.kwhite, fontSize: 9.sp),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                size2,
                _isloadingforWishlist
                    ? const Expanded(
                        child: Center(child: CircularProgressIndicator()))
                    : _allWishLists.isEmpty && _shouldShowMessage == true
                        ? const Expanded(
                            child: Center(
                              child: Text(
                                "No Wishlist Found! \n Please create a new wishlist.",
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        : Expanded(
                            child: SizedBox(
                              child: ListView.builder(
                                  controller: _scrollController,
                                  shrinkWrap: true,
                                  // primary: true,
                                  // physics: const ScrollPhysics(),
                                  itemCount: _allWishLists.length,
                                  itemBuilder: ((context, i) {
                                    return Column(
                                      children: [
                                        if (_allWishLists.isEmpty &&
                                            loading == false)
                                          Center(
                                            child: SizedBox(
                                              height: 50.h,
                                              child: const Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Center(
                                                    child: Text(
                                                      "No Wishlist Added,\n Please Add the new Wishlist.",
                                                      textAlign:
                                                          TextAlign.center,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        Padding(
                                          padding: padding5,
                                          child: InkWell(
                                            onTap: () {
                                              setState(() {
                                                wishlistiid = _allWishLists[i]
                                                    .idWishlist
                                                    .toString();
                                                wishlistName = _allWishLists[i]
                                                    .name
                                                    .toString();
                                              });
                                              nextScreen(
                                                  context,
                                                  WishListProductScreen(
                                                    wishlistId: wishlistiid,
                                                    wishlistName: wishlistName,
                                                  ));
                                            },
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                size1,
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Wishlist Name",
                                                      style: sans12bold,
                                                    ),
                                                    const Spacer(),
                                                    Text(
                                                      "Date",
                                                      style: sans12bold,
                                                    ),
                                                  ],
                                                ),
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      _allWishLists[i]
                                                          .name
                                                          .toString(),
                                                      style: sans12light,
                                                    ),
                                                    Text(
                                                      "${_allWishLists[i].dateAdd!.day}/${_allWishLists[i].dateAdd!.month}/${_allWishLists[i].dateAdd!.year}",
                                                      style: sans12light,
                                                    ),
                                                  ],
                                                ),
                                                size2,
                                                Text(
                                                  "Action",
                                                  style: sans12bold,
                                                ),
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        renameController.text =
                                                            _allWishLists[i]
                                                                .name
                                                                .toString();
                                                        showDialog(
                                                          context: context,
                                                          barrierDismissible:
                                                              true, // user must tap button!
                                                          builder: (context) {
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
                                                                  'Enter a new name',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: sans12light.copyWith(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                ),
                                                              ),
                                                              content: StatefulBuilder(builder:
                                                                  (BuildContext
                                                                          context,
                                                                      StateSetter
                                                                          setState) {
                                                                return SizedBox(
                                                                  height: 20.h,
                                                                  child: Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceAround,
                                                                      children: [
                                                                        // --------------------------
                                                                        sizeMinor,
                                                                        SizedBox(
                                                                          width:
                                                                              90.w,
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                sans10light,
                                                                            controller:
                                                                                renameController,
                                                                            onChanged:
                                                                                (value) {
                                                                              setState(() {});
                                                                            },
                                                                            onSubmitted:
                                                                                (value) {
                                                                              FocusScope.of(context).requestFocus(FocusNode());
                                                                              // wishlishBloc.add(CreateWishlist(controller.text));
                                                                            },
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(
                                                                                  borderSide: BorderSide(
                                                                                color: renameController.text.length < 4 ? AppColors.kred : AppColors.kblue, // Set the border color when focused
                                                                              )),
                                                                              hintStyle: sans9,
                                                                              fillColor: AppColors.kprofileBackgroundColor,
                                                                              contentPadding: EdgeInsets.only(left: 2.w, top: 1.h, bottom: 1.h),
                                                                              border: OutlineInputBorder(borderSide: BorderSide(color: AppColors.kgrey77)),
                                                                              isDense: true,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        SizedBox(
                                                                          height:
                                                                              1.h,
                                                                        ),
                                                                        Text(
                                                                          "Wishlist Name must be atleast 4 characters long",
                                                                          style:
                                                                              TextStyle(color: AppColors.kgrey77),
                                                                        ),

                                                                        SizedBox(
                                                                          height:
                                                                              2.5.h,
                                                                        ),
                                                                        // --------------------------
                                                                        BlueRectangleButton2(
                                                                            ontap:
                                                                                () {
                                                                              if (renameController.text.length < 4) {
                                                                                Navigator.of(context).pop();
                                                                                FocusScope.of(context).unfocus();
                                                                                ShowSnackBar.showSnackBar(context, "Wishlist Name must be atleast 4 characters long", error: true);
                                                                              } else {
                                                                                wishlishBloc.add(
                                                                                  RenameWishList({
                                                                                    'name': renameController.text,
                                                                                    'id_wishlist': _allWishLists[i].idWishlist.toString()
                                                                                  }),
                                                                                );
                                                                                setState(() {
                                                                                  _isAtBottom = true;
                                                                                });
                                                                                Navigator.of(context).pop();
                                                                              }
                                                                            },
                                                                            title:
                                                                                'Rename',
                                                                            color:
                                                                                AppColors.kgreen)
                                                                      ]),
                                                                );
                                                              }),
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color:
                                                              AppColors.kblue,
                                                        ),
                                                        height: 5.h,
                                                        width: 27.w,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceAround,
                                                          children: [
                                                            size2,
                                                            Icon(
                                                              Icons.edit,
                                                              color: AppColors
                                                                  .kwhite,
                                                              size: 2.h,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .fromLTRB(
                                                                      Platform.isAndroid
                                                                          ? 1.w
                                                                          : 2.w,
                                                                      0,
                                                                      Platform.isAndroid
                                                                          ? 1.w
                                                                          : 2.w,
                                                                      0),
                                                              child: Text(
                                                                "Rename",
                                                                style: sans10light
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .kwhite),
                                                              ),
                                                            ),
                                                            size2,
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        showDialog(
                                                            context: context,
                                                            builder:
                                                                (BuildContext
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
                                                                    'Delete Wishlist',
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style: TextStyle(
                                                                        fontFamily:
                                                                            'Calibri',
                                                                        color: AppColors
                                                                            .kgrey77,
                                                                        fontSize: 14
                                                                            .sp,
                                                                        fontWeight:
                                                                            FontWeight.bold),
                                                                  ),
                                                                ),
                                                                content: Text(
                                                                  'Please confirm, would you like to delete this wishlist?',
                                                                  style:
                                                                      sans12light,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                actions: <Widget>[
                                                                  InkWell(
                                                                    onTap: () {
                                                                      Navigator.pop(
                                                                          context);
                                                                      wishlishBloc.add(DeleteWishList(_allWishLists[
                                                                              i]
                                                                          .idWishlist
                                                                          .toString()));
                                                                      setState(
                                                                          () {
                                                                        _isAtBottom =
                                                                            true;
                                                                      });
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      height:
                                                                          5.h,
                                                                      width:
                                                                          30.w,
                                                                      decoration: BoxDecoration(
                                                                          color: AppColors
                                                                              .greenDrak,
                                                                          borderRadius:
                                                                              BorderRadius.circular(1.h)),
                                                                      child:
                                                                          Text(
                                                                        "Yes",
                                                                        style: TextStyle(
                                                                            fontFamily:
                                                                                'Calibri',
                                                                            color:
                                                                                AppColors.white,
                                                                            fontSize: 14.sp),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsets.only(
                                                                        right: 2
                                                                            .w),
                                                                    child:
                                                                        InkWell(
                                                                      onTap:
                                                                          () {
                                                                        Navigator.pop(
                                                                            context);
                                                                      },
                                                                      child:
                                                                          Container(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        height:
                                                                            5.h,
                                                                        width:
                                                                            30.w,
                                                                        decoration: BoxDecoration(
                                                                            color:
                                                                                AppColors.kred,
                                                                            borderRadius: BorderRadius.circular(1.h)),
                                                                        child:
                                                                            Text(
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
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color: AppColors.kred,
                                                        ),
                                                        height: 5.h,
                                                        width: 23.w,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Icon(
                                                              CupertinoIcons
                                                                  .delete,
                                                              color: AppColors
                                                                  .kwhite,
                                                              size: 2.h,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal: Platform
                                                                              .isAndroid
                                                                          ? 1.w
                                                                          : 2.w),
                                                              child: Text(
                                                                "Delete",
                                                                style: sans12light.copyWith(
                                                                    color: AppColors
                                                                        .kwhite,
                                                                    fontSize: Platform
                                                                            .isAndroid
                                                                        ? 10.sp
                                                                        : 10.sp),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          _isAddingtoCart =
                                                              true;
                                                        });
                                                        wishlishBloc.add(
                                                          CartFromWishlist({
                                                            'id_wishlist':
                                                                _allWishLists[i]
                                                                    .idWishlist
                                                                    .toString(),
                                                          }, allItemsTocartfromWishlistEndpoint),
                                                        );
                                                      },
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          color:
                                                              AppColors.kgreen,
                                                        ),
                                                        height: 5.h,
                                                        width: 35.w,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            size1,
                                                            Icon(
                                                              CupertinoIcons
                                                                  .cart,
                                                              color: AppColors
                                                                  .kwhite,
                                                              size: 2.h,
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal: Platform
                                                                              .isAndroid
                                                                          ? 1.w
                                                                          : 2.w),
                                                              child: Text(
                                                                "Load To Cart",
                                                                style: sans12light.copyWith(
                                                                    color: AppColors
                                                                        .kwhite,
                                                                    fontSize: Platform
                                                                            .isAndroid
                                                                        ? 10.sp
                                                                        : 10.sp),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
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
                                        ),
                                      ],
                                    );
                                  })),
                            ),
                          ),
                // _allWishLists.isEmpty ? Container() : const Divider(),
                BlocConsumer<WishlishtBloc, WishlistState>(
                  listener: (context, state) {
                    if (state is DeleteWishlistSuccess) {
                      sharedPreferencesService.setString(
                          'wishlistUpdated', 'true');
                      ShowSnackBar.showSnackBar(
                          context, "Wishlist Deleted Successfully");
                      _allWishLists.clear();

                      _pageNumber = 1;
                      setState(() {
                        _isloadingforWishlist = false;
                        _isAtBottom = false;
                        _shouldShowMessage = false;
                      });
                      return wishlishBloc
                          .add(GetWishList(pageNumber: _pageNumber));
                    } else if (state is renameWishlistSuccess) {
                      sharedPreferencesService.setString(
                          'wishlistUpdated', 'true');
                      _allWishLists.clear();
                      _pageNumber = 1;
                      setState(() {
                        _isloadingforWishlist = false;
                        _isAtBottom = false;
                      });
                      return wishlishBloc
                          .add(GetWishList(pageNumber: _pageNumber));
                    } else if (state is CartFromWishlistSuccess) {
                      sharedPreferencesService.setString(
                          'wishlistUpdated', 'true');
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ShowSnackBar.showSnackBar(
                          context, 'Successfully added to cart');

                      setState(() {
                        _isAddingtoCart = false;
                        _isloadingforWishlist = false;
                      });
                      _cartBloc.add(GetCartEvent(
                          sharedPreferencesService.getString('cart_Id'),
                          context));

                      tabController.jumpToTab(3);
                    } else if (state is WishlistError) {
                      ScaffoldMessenger.of(context).clearSnackBars();
                      if (state.error == "null") {
                      } else {
                        ShowSnackBar.showSnackBar(
                            context, state.error.toString());
                      }

                      setState(() {
                        _isloadingforWishlist = false;
                        _isAddingtoCart = false;
                      });
                      setState(() {
                        _isAtBottom = false;
                      });
                    } else if (state is GetWishlistSuccess) {
                      if (state.getWishlistModel.data!.wishList!.isNotEmpty) {
                        for (var i = 0;
                            i < state.getWishlistModel.data!.wishList!.length;
                            i++) {
                          _allWishLists
                              .add(state.getWishlistModel.data!.wishList![i]);
                        }

                        _totalPages = state
                            .getWishlistModel.data!.pagination!.totalPages!;
                      } else if (state
                          .getWishlistModel.data!.wishList!.isEmpty) {
                        setState(() {
                          _shouldShowMessage = true;
                        });
                      }
                      setState(() {
                        _isloadingforWishlist = false;
                        _isAtBottom = false;

                        _wishListNames.clear();
                      });
                    }
                  },
                  bloc: wishlishBloc,
                  buildWhen: (previous, current) {
                    return current is GetWishlistSuccess ? true : false;
                  },
                  builder: (context, state) {
                    if (state is WishlistLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is GetWishlistSuccess) {
                      if (state.getWishlistModel.data!.wishList!.isNotEmpty) {
                        for (var element
                            in state.getWishlistModel.data!.wishList!) {
                          _wishListNames.add(element.name.toString());
                        }
                      }

                      return BlocListener<WishlishtBloc, WishlistState>(
                        bloc: wishlistProductsBloc,
                        listener: (contextt, listenstate) {},
                        child: Container(),
                      );
                    } else if (state is AddressesBlocError) {
                      return Text(
                        "Something went wrong!, Please Try again",
                        style: sans12light,
                      );
                    }

                    return Text(
                      "",
                      style: sans12light,
                    );
                  },
                ),
              ]),
              _isAddingtoCart || _isAtBottom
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

Future<void> _showMyDialog(ctx, Function() yesOntap) async {
  return showDialog<void>(
    context: ctx,
    barrierDismissible: true, // user must tap button!
    builder: (context) {
      return AlertDialog(
        shadowColor:
            Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
        backgroundColor: AppColors.kwhite,
        title: Text(
          'Are you sure, You want to Delete?',
          style: sans11,
        ),
        content:
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          InkWell(
            onTap: yesOntap,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.kgreen,
                  borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              height: 5.h,
              width: 20.w,
              child: Text(
                "Yes",
                style: sans12bold.copyWith(color: AppColors.kwhite),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: AppColors.kred,
                  borderRadius: BorderRadius.circular(10)),
              height: 5.h,
              width: 20.w,
              child: Text(
                "No",
                style: sans12bold.copyWith(color: AppColors.kwhite),
              ),
            ),
          )
        ]),
      );
    },
  );
}
