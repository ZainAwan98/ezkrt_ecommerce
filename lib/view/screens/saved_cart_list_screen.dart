// ignore_for_file: must_be_immutable

/*
 * File: saved_cart_list_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:07/04/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Saved%20Cart%20Bloc/save_cart_bloc.dart';
import 'package:ezkrt/Models/saved_cart_list_model.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/app_bar.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../../Utils/text_styles.dart';
import 'saved_cart_detail_screen.dart';

class SavedCartListScreen extends StatefulWidget {
  const SavedCartListScreen({super.key});

  @override
  State<SavedCartListScreen> createState() => _SavedCartListScreenState();
}

class _SavedCartListScreenState extends State<SavedCartListScreen> {
  final tabController = persistentTabControllerSingleton.controller;
  SaveCartBloc saveCartBloc = SaveCartBloc();
  CartBloc cartBloc = CartBloc();
  TextEditingController searchController = TextEditingController();

  TextEditingController renameController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  int _pageNumber = 1;
  int _totalPages = 1;
  bool _isAtBottom = false;
  bool _isLoading = false;
  final List<SavedCartList> _allCarts = [];

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _pageNumber++;
      if (_pageNumber <= _totalPages) {
        setState(() {
          _allCarts.clear();
          _isAtBottom = true;
        });
        saveCartBloc.add(
          GetSaveCartListEvent(
              pageNumber: _pageNumber, search: searchController.text),
        );
      }
    } else {
      setState(() {
        _isAtBottom = false;
      });
    }
  }

  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    saveCartBloc.add(
      GetSaveCartListEvent(
          pageNumber: _pageNumber, search: searchController.text),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        _allCarts.clear();
        setState(() {
          _pageNumber = 1;
          _isLoading = true;
        });
        saveCartBloc.add(
          GetSaveCartListEvent(
              pageNumber: _pageNumber, search: searchController.text),
        );
        return Future.delayed(const Duration(milliseconds: 1), () {});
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
                BlocConsumer<SaveCartBloc, SaveCartState>(
                  bloc: saveCartBloc,
                  listener: (context, state) {},
                  builder: (context, state) {
                    return Column(children: [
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
                            ),
                          ],
                        ),
                      ),
                      size2,
                      CustomNameBar(
                        title: "YOUR SAVED CART",
                      ),
                      size1,
                      Padding(
                        padding: padding5,
                        child: Row(
                          children: [
                            Text(
                              'Saved carts are displayed here.',
                              style: sans12light,
                            ),
                          ],
                        ),
                      ),
                      size1,
                      Padding(
                        padding: EdgeInsets.fromLTRB(3.w, 2.h, 5.w, 2.h),
                        child: Row(
                          children: [
                            Container(
                              height: 5.2.h,
                              padding: EdgeInsets.all(1.h),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  "SEARCH CART",
                                  style: sans12bold.copyWith(
                                      color: AppColors.kgrey77),
                                ),
                              ),
                            ),
                            const Spacer(),
                            Container(
                              height: 5.h,
                              width: 55.w,
                              // padding: EdgeInsets.fromLTRB(5.w, 0.0.h, 1.w, 0),
                              decoration: BoxDecoration(
                                color: AppColors.kgrey77.withOpacity(
                                    0.09), // Adjust the color as needed
                                borderRadius:
                                    BorderRadius.circular(5.0), // Same as above
                              ),
                              child: Center(
                                child: TextField(
                                  // cursorHeight: 1.h,
                                  onSubmitted: (_) {
                                    setState(() {
                                      _isLoading = false;
                                      _allCarts.clear();
                                    });
                                    saveCartBloc.add(
                                      GetSaveCartListEvent(
                                          pageNumber: _pageNumber,
                                          search: searchController.text),
                                    );
                                  },
                                  controller: searchController,
                                  cursorColor: AppColors.kblue,
                                  decoration: InputDecoration(
                                    contentPadding:
                                        EdgeInsets.fromLTRB(5.w, 0.2.h, 0, 0),
                                    border: InputBorder.none,
                                    // hintText: 'Search',
                                    suffixIcon: InkWell(
                                        onTap: () {
                                          FocusScope.of(context).unfocus();
                                          setState(() {
                                            _isLoading = true;
                                            _allCarts.clear();
                                          });
                                          saveCartBloc.add(
                                            GetSaveCartListEvent(
                                                pageNumber: _pageNumber,
                                                search: searchController.text),
                                          );
                                        },
                                        child: Icon(
                                          Icons.search,
                                          size: 3.h,
                                        )),

                                    hintStyle: sans10light.copyWith(
                                        color: AppColors.kgrey77),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      size1,
                      _isLoading == true
                          ? const Expanded(
                              child: Center(child: CircularProgressIndicator()),
                            )
                          : _allCarts.isEmpty
                              ? Expanded(
                                  child: Center(
                                    child: Text(
                                      "No saved Cart found!",
                                      style: sans12light,
                                    ),
                                  ),
                                )
                              : Expanded(
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: _allCarts.length,
                                    controller: _scrollController,
                                    itemBuilder: ((context, i) {
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: padding5,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                size1,
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Cart Name",
                                                      style: sans12bold,
                                                    ),
                                                    Text(
                                                      "Date",
                                                      style: sans12bold,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      _allCarts[i]
                                                          .cartName
                                                          .toString(),
                                                      style: sans12light,
                                                    ),
                                                    Text(
                                                      '${_allCarts[i].dateCreated!.day}-${_allCarts[i].dateCreated!.month}-${_allCarts[i].dateCreated!.year}',
                                                      style: sans12light,
                                                    ),
                                                  ],
                                                ),
                                                size1,
                                                Text(
                                                  "Action",
                                                  style: sans12bold,
                                                ),
                                                size1,
                                                Row(
                                                  // mainAxisAlignment:
                                                  //     MainAxisAlignment.spaceEvenly,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        nextScreen(
                                                          context,
                                                          SavedCartDetailScreen(
                                                              idCart: _allCarts[
                                                                      i]
                                                                  .idSaveandsharecart
                                                                  .toString()),
                                                        );
                                                      },
                                                      child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.h),
                                                            color:
                                                                AppColors.kblue,
                                                          ),
                                                          height: 5.h,
                                                          width: 30.w,
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Icon(
                                                                size: 2.h,
                                                                Icons
                                                                    .remove_red_eye,
                                                                color: AppColors
                                                                    .kwhite,
                                                              ),
                                                              SizedBox(
                                                                width: 2.w,
                                                              ),
                                                              Text(
                                                                "View Details",
                                                                style: sans10light
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .kwhite),
                                                              )
                                                            ],
                                                          )),
                                                    ),
                                                    const Spacer(),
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
                                                                    'Delete Saved Cart',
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
                                                                  'Please confirm, would you like to delete your saved cart?',
                                                                  style:
                                                                      sans12light,
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                actions: <Widget>[
                                                                  InkWell(
                                                                    onTap: () {
                                                                      saveCartBloc
                                                                          .add(
                                                                        DeleteSaveCartEvent(
                                                                          _allCarts[i]
                                                                              .idSaveandsharecart
                                                                              .toString(),
                                                                        ),
                                                                      );

                                                                      Navigator.pop(
                                                                          context);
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
                                                                  .circular(
                                                                      1.h),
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
                                                              size: 2.h,
                                                              color: AppColors
                                                                  .kwhite,
                                                            ),
                                                            SizedBox(
                                                              width: 2.w,
                                                            ),
                                                            Text(
                                                              "Delete",
                                                              style: sans10light
                                                                  .copyWith(
                                                                      color: AppColors
                                                                          .kwhite),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    InkWell(
                                                      onTap: () {
                                                        saveCartBloc.add(
                                                            LoadSaveCartEvent(
                                                                _allCarts[i]
                                                                    .idSaveandsharecart
                                                                    .toString()));
                                                      },
                                                      child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        1.h),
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
                                                                size: 2.h,
                                                                CupertinoIcons
                                                                    .cart,
                                                                color: AppColors
                                                                    .kwhite,
                                                              ),
                                                              SizedBox(
                                                                width: 2.w,
                                                              ),
                                                              Text(
                                                                "Load To Cart",
                                                                style: sans10light
                                                                    .copyWith(
                                                                        color: AppColors
                                                                            .kwhite),
                                                              ),
                                                            ],
                                                          )),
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
                                        ],
                                      );
                                    }),
                                  ),
                                ),
                      BlocConsumer<SaveCartBloc, SaveCartState>(
                        bloc: saveCartBloc,
                        listener: (context, state) {
                          if (state is SaveCartDeleteSuccess) {
                            setState(() {
                              _isLoading = false;
                            });
                            _pageNumber = 1;
                            _allCarts.clear();
                            ShowSnackBar.showSnackBar(
                                context, "Cart Deleted Successfully");

                            return saveCartBloc.add(GetSaveCartListEvent(
                                pageNumber: _pageNumber,
                                search: searchController.text));
                          } else if (state is SaveCartListSuccess) {
                            if (state.saveCartListModel.data!.savedCartList!
                                .isNotEmpty) {
                              for (var i = 0;
                                  i <
                                      state.saveCartListModel.data!
                                          .savedCartList!.length;
                                  i++) {
                                _allCarts.add(state
                                    .saveCartListModel.data!.savedCartList![i]);
                              }
                              _totalPages = state.saveCartListModel.data!
                                  .pagination!.totalPages!;
                            }
                            setState(() {
                              _isAtBottom = false;
                              _isLoading = false;
                            });
                          } else if (state is SaveCartLoading) {
                            setState(() {
                              _isLoading = true;
                            });
                          } else if (state is LoadSaveCartLoading) {
                            setState(() {
                              _isLoading = true;
                            });
                          } else if (state is LoadSaveCartSuccess) {
                            ShowSnackBar.showSnackBar(
                                context, "Cart Loaded Successfully");
                            sharedPreferencesService.removeString('cart_Id');

                            setState(() {
                              tabController.jumpToTab(3);
                              cartBloc.add(GetCartEvent(
                                  sharedPreferencesService.getString('cart_Id'),
                                  context));
                              _isLoading = false;
                            });
                          } else if (state is LoadSaveCartError) {
                            setState(() {
                              _isLoading = false;
                            });
                            ShowSnackBar.showSnackBar(context, state.error);
                          }
                        },
                        buildWhen: (previous, current) {
                          return current is SaveCartListSuccess ? true : false;
                        },
                        builder: (context, state) {
                          if (state is SaveCartListSuccess) {
                            return state.saveCartListModel.data!.savedCartList!
                                    .isNotEmpty
                                ? BlocListener<SaveCartBloc, SaveCartState>(
                                    bloc: saveCartBloc,
                                    listener: (context, listenstate) {},
                                    child: const SizedBox(),
                                  )
                                : const SizedBox();
                          }

                          return const SizedBox();
                        },
                      )
                    ]);
                  },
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
                    : const SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
