/*
 * File: search_product_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:developer';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Listing/product_listing_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Smart%20Search/product_smart_search_bloc.dart';
import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/Registration/blue_rectangle_button2.dart';
import 'package:ezkrt/view/screens/cart_checkout.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Base/wishlist_api.dart';
import '../../Api Services/Api Header/api_header.dart';
import '../../Models/get_wishlist_model.dart';
import '../../Models/product_listing_model.dart';
import '../../Package Files/blurry_container.dart';
import '../../Utils/app_images.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../Widgets/Product Detail Screen/search_bar_widget.dart';
import '../Widgets/Product discovery Widgets/search_product_grid_widget.dart';
import '../Widgets/Product discovery Widgets/search_product_list_widget.dart';
import '../welcome_screen.dart';
import 'filters_main_screen.dart';

class SearchProductScreen extends StatefulWidget {
  static String screenName = 'SearchProductScreen';

  const SearchProductScreen({
    super.key,
    required this.keyword,
  });
  final String keyword;

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  final controller = persistentTabControllerSingleton.controller;
  ProductListingBloc productListingBloc = ProductListingBloc();
  TextEditingController searchController = TextEditingController();
  bool listview = false;
  final ScrollController _scrollController = ScrollController();
  WishlishtBloc wishlishtBloc = WishlishtBloc();
  final List<SearchResult> _productsList = [];
  CartBloc _cartBloc = CartBloc();
  ProductSmartSearchBloc searchBloc = ProductSmartSearchBloc();
  TextEditingController createWishlistController = TextEditingController();
  List<WishList> allWishlists = [];
  bool isloading = false;
  String sortOrder = '';
  String sortingOrder = "";
  GetWishlistModel getWishlistModel = GetWishlistModel();
  WishlistApi wishlistApi = WishlistApi();
  int pageNumber = 1;
  int totalPages = 1;
  bool _isOnSameScreen = true;
  String? selectedValue;
  String wishlistId = "0";
  Map<String, String> bodyMap = {};
  final Debouncer _debouncer = Debouncer(milliseconds: 500);

  bool _isLoading = false;
  Map<String, String> _filtersBody = {};

  Future<void> fetchWishlist() async {
    try {
      getWishlistModel = await wishlistApi.getWishList();
      for (int i = 0; i < getWishlistModel.data!.wishList!.length; i++) {
        setState(() {
          allWishlists.add(getWishlistModel.data!.wishList![i]);
          selectedValue = getWishlistModel.data!.wishList![0].name;
        });
      }
    } catch (e) {
      log("error:$e");
    }
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      pageNumber++;

      log(pageNumber.toString());
      if (pageNumber <= totalPages) {
        productListingBloc.add(GetProductListing(
            _filtersBody.isEmpty ? bodyMap : _filtersBody,
            sortingOrder,
            '20',
            pageNumber));
      }
    }
  }

  Future<void> fetchWishlistUpdate() async {
    allWishlists.clear();
    try {
      getWishlistModel = await wishlistApi.getWishList();
      for (int i = 0; i < getWishlistModel.data!.wishList!.length; i++) {
        setState(() {
          allWishlists.add(getWishlistModel.data!.wishList![i]);
          selectedValue = getWishlistModel.data!.wishList![0].name;
        });
      }
      sharedPreferencesService.setString('wishlistUpdated', 'false');
    } catch (e) {
      log("error:$e");
    }
  }

  @override
  void initState() {
    _cartBloc = BlocProvider.of<CartBloc>(context);

    searchController.text = widget.keyword;
    bodyMap.addAll({
      'search_key': widget.keyword,
    });
    if (sharedPreferencesService.getString("loginToken").isNotEmpty) {
      fetchWishlist();
    }
    _scrollController.addListener(_scrollListener);
    productListingBloc.add(
      GetProductListing(bodyMap, sortingOrder, '20', pageNumber),
    );
    searchController.text = widget.keyword;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (sharedPreferencesService.getString('loginToken').isNotEmpty) {
      sharedPreferencesService.getString('wishlistUpdated') == 'true'
          ? fetchWishlistUpdate()
          : null;
    }
    return ScrollsToTop(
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: SizedBox(
              height: 89.h,
              child: Stack(
                children: [
                  Column(
                    children: [
                      SizedBox(
                          height: 17.h,
                          child: BlocConsumer<ProductListingBloc,
                                  ProductListingState>(
                              listener: (context, state) {
                                if (state is ProductListingLoading) {
                                  setState(() {
                                    _isLoading = true;
                                  });
                                } else if (state is ProductListingSuccess) {
                                  if (state.productListingModel.data!
                                          .paginationParams!.currentPage! <=
                                      state.productListingModel.data!
                                          .paginationParams!.pagesCount!) {
                                    for (int i = 0;
                                        i <=
                                            state.productListingModel.data!
                                                    .searchResult!.length -
                                                1;
                                        i++) {
                                      setState(() {
                                        _productsList.add(state
                                            .productListingModel
                                            .data!
                                            .searchResult![i]);
                                      });
                                    }
                                  }
                                  setState(() {
                                    _isLoading = false;
                                  });
                                } else if (state is ProductListingError) {
                                  setState(() {
                                    _isLoading = false;
                                  });
                                }
                              },
                              bloc: productListingBloc,
                              buildWhen: (previous, current) {
                                return current is ProductListingSuccess
                                    ? true
                                    : false;
                              },
                              builder: (context, state) {
                                if (state is ProductListingSuccess) {
                                  totalPages = state.productListingModel.data!
                                      .paginationParams!.pagesCount!;
                                }

                                return SingleChildScrollView(
                                    child: Flex(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        direction: Axis.vertical,
                                        children: [
                                      SearchBarWidget(
                                        controller: searchController,
                                        fromProductDetail: true,
                                      ),
                                      if (state is ProductListingSuccess)
                                        Row(
                                          children: [
                                            Text(
                                              "There are ${state.productListingModel.data!.paginationParams!.totalItems ?? ""} Products",
                                              style: Platform.isIOS
                                                  ? sans8.copyWith(
                                                      color: AppColors.kgrey77,
                                                    )
                                                  : sans9.copyWith(
                                                      color: AppColors.kgrey77,
                                                    ),
                                            ),
                                            const Spacer(),
                                            InkWell(
                                              onTap: () {
                                                showModalBottomSheet(
                                                    backgroundColor:
                                                        AppColors.klightgrey,
                                                    context: context,
                                                    builder:
                                                        (BuildContext context) {
                                                      return Container(
                                                          // height: 45.h,
                                                          child: Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    5.w),
                                                        child:
                                                            SingleChildScrollView(
                                                          child: Column(
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .fromLTRB(
                                                                  0,
                                                                  1.h,
                                                                  3.w,
                                                                  0.h,
                                                                ),
                                                                child: ListTile(
                                                                  title: Text(
                                                                    "Sort",
                                                                    style: sans12bold.copyWith(
                                                                        fontSize:
                                                                            18.sp),
                                                                  ),
                                                                  trailing:
                                                                      InkWell(
                                                                    onTap: () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .pop();
                                                                    },
                                                                    child: Icon(
                                                                      size: 3.h,
                                                                      Icons
                                                                          .close,
                                                                      color: AppColors
                                                                          .kgrey77,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              const Divider(),
                                                              for (int i = 0;
                                                                  i <
                                                                      state
                                                                          .productListingModel
                                                                          .data!
                                                                          .sortings!
                                                                          .length;
                                                                  i++)
                                                                ListTile(
                                                                  title: Text(
                                                                      state
                                                                          .productListingModel
                                                                          .data!
                                                                          .sortings![
                                                                              i]
                                                                          .label
                                                                          .toString(),
                                                                      style:
                                                                          sans12light),
                                                                  trailing: Radio(
                                                                      // fillColor: MaterialStateProperty.all(AppColors
                                                                      //     .kblue),
                                                                      overlayColor: WidgetStateProperty.all(AppColors.kgrey),
                                                                      activeColor: AppColors.kblue,
                                                                      value: true,
                                                                      groupValue: state.productListingModel.data!.sortings![i].current,
                                                                      onChanged: (s) {
                                                                        pageNumber =
                                                                            1;

                                                                        _productsList
                                                                            .clear();
                                                                        sortingOrder = state
                                                                            .productListingModel
                                                                            .data!
                                                                            .sortings![i]
                                                                            .urlParameter
                                                                            .toString();
                                                                        productListingBloc.add(GetProductListing(
                                                                            bodyMap,
                                                                            state.productListingModel.data!.sortings![i].urlParameter.toString(),
                                                                            '20',
                                                                            pageNumber));
                                                                        Navigator.pop(
                                                                            context);
                                                                      }),
                                                                  onTap: () {
                                                                    setState(
                                                                        () {
                                                                      _productsList
                                                                          .clear();
                                                                      pageNumber =
                                                                          1;
                                                                      sortingOrder = state
                                                                          .productListingModel
                                                                          .data!
                                                                          .sortings![
                                                                              i]
                                                                          .urlParameter
                                                                          .toString();
                                                                    });
                                                                    productListingBloc.add(GetProductListing(
                                                                        _filtersBody.isEmpty
                                                                            ? bodyMap
                                                                            : _filtersBody,
                                                                        state
                                                                            .productListingModel
                                                                            .data!
                                                                            .sortings![i]
                                                                            .urlParameter
                                                                            .toString(),
                                                                        '20',
                                                                        pageNumber));
                                                                    Navigator.pop(
                                                                        context);
                                                                  },
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ));
                                                    });
                                              },
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    'assets/iconsuo/rotate_icon.png',
                                                    height: 3.h,
                                                  ),
                                                  Text(
                                                    "Sort",
                                                    style: sans10.copyWith(
                                                        color:
                                                            AppColors.kgrey77),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size1,
                                            InkWell(
                                              onTap: () {
                                                pushScreen(context,
                                                    withNavBar: false,
                                                    screen: FiltersMainScreen(
                                                      method:
                                                          "product-list&page=$pageNumber&resultsPerPage=20&order=$sortOrder",
                                                      filters: state
                                                          .productListingModel
                                                          .data!
                                                          .filterBy!,
                                                    )).then((val) {
                                                  if (val == null) {
                                                  } else {
                                                    _filtersBody = val
                                                        as Map<String, String>;
                                                    pageNumber = 1;
                                                    _productsList.clear();
                                                    _filtersBody
                                                        .addAll(bodyMap);
                                                    productListingBloc.add(
                                                      GetProductListing(
                                                          _filtersBody,
                                                          sortingOrder,
                                                          '20',
                                                          pageNumber),
                                                    );
                                                  }
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    'assets/iconsuo/product_filter.png',
                                                    height: 3.h,
                                                  ),
                                                  Text(
                                                    "Filter",
                                                    style: sans10.copyWith(
                                                        color:
                                                            AppColors.kgrey77),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            size1,
                                            InkWell(
                                              onTap: () {
                                                setState(() {
                                                  listview = !listview;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  listview
                                                      ? Image.asset(
                                                          'assets/iconsuo/product_category.png',
                                                          height: 3.h,
                                                        )
                                                      : Icon(
                                                          Icons
                                                              .format_list_bulleted_outlined,
                                                          color:
                                                              AppColors.kgrey77,
                                                          size: 3.h,
                                                        ),
                                                  size1,
                                                  Text(
                                                    "View",
                                                    style: sans10.copyWith(
                                                        color:
                                                            AppColors.kgrey77),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                    ]));
                              })),
                      Expanded(
                        child: NotificationListener<ScrollNotification>(
                          onNotification: (scrollNotification) {
                            // if (scrollNotification is ScrollEndNotification) {
                            //   AppLogs.print('Reached the bottom of the screen');
                            // }
                            return true;
                          },
                          child: MultiBlocListener(
                            listeners: [
                              BlocListener<CartBloc, CartState>(
                                bloc: _cartBloc,
                                listenWhen: (previous, current) {
                                  if (current != previous && _isOnSameScreen) {
                                    return true;
                                  } else {
                                    return false;
                                  }
                                },
                                listener: (context, addState) {
                                  if (addState is AddToCartSuccess &&
                                      ModalRoute.of(context)!.isCurrent) {
                                    showModalBottomSheet<void>(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.kwhite,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(5.h),
                                                  topRight:
                                                      Radius.circular(5.h),
                                                ),
                                              ),
                                              height: 35.h,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 5.w),
                                                child: Column(
                                                  children: [
                                                    size3,
                                                    ListTile(
                                                      leading: CircleAvatar(
                                                          backgroundColor:
                                                              AppColors.kred,
                                                          child: Icon(
                                                            size: 3.h,
                                                            Icons.done,
                                                            color: AppColors
                                                                .kwhite,
                                                          )),
                                                      title: Text(
                                                        "Your Product is added to cart",
                                                        style: sans12light,
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: padding5,
                                                      child: Material(
                                                        elevation: 3,
                                                        child: Container(
                                                          height: 4.h,
                                                          color: AppColors
                                                              .kgreyButtonColor,
                                                          child: Row(
                                                            children: [
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        left: 5
                                                                            .w),
                                                                child: Text(
                                                                  "Cart Total",
                                                                  style:
                                                                      sans12light,
                                                                ),
                                                              ),
                                                              const Spacer(),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        right: 5
                                                                            .w),
                                                                child: Text(
                                                                  addState.addToCartModel.data!
                                                                              .cartDetails ==
                                                                          null
                                                                      ? "0"
                                                                      : "${addState.addToCartModel.data!.cartDetails!.totalPrice}",
                                                                  style:
                                                                      sans12bold,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    size1,
                                                    Padding(
                                                      padding: padding5,
                                                      child: InkWell(
                                                        onTap: () {
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        child: Container(
                                                          height: 5.h,
                                                          width: 100.w,
                                                          decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              border: Border.all(
                                                                  color: AppColors
                                                                      .kgrey77)),
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            "Continue Shopping",
                                                            style: sans12light,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    size1,
                                                    Padding(
                                                      padding: padding5,
                                                      child: InkWell(
                                                        onTap: () {
                                                          log("View Cart Pressed 2");
                                                          Navigator.pop(
                                                              context);
                                                          _cartBloc.add(GetCartEvent(
                                                              sharedPreferencesService
                                                                  .getString(
                                                                      'cart_Id'),
                                                            
                                                              context));
                                                          setState(() {
                                                            controller
                                                                .jumpToTab(3);
                                                          });
                                                        },
                                                        child: Container(
                                                          height: 5.h,
                                                          width: 100.w,
                                                          decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .kEmailButtonBlue,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5),
                                                              border: Border.all(
                                                                  color: AppColors
                                                                      .kgrey77)),
                                                          alignment:
                                                              Alignment.center,
                                                          child: Text(
                                                            "VIEW CART",
                                                            style: sans12bold
                                                                .copyWith(
                                                                    color: AppColors
                                                                        .kwhite),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ));
                                        });
                                  } else if (addState is CartError) {
                                    if (addState.error ==
                                        "The product is no longer available in this quantity.") {
                                      ShowSnackBar.showSnackBar(
                                          context, addState.error);
                                    }
                                  } else if (addState is UpdateCartSuccess &&
                                      ModalRoute.of(context)!.isCurrent) {
                                    if (addState.updateCartModel.message ==
                                        "Carrier updated successfully") {
                                      return;
                                    }
                                    _cartBloc.add(GetCartEvent(
                                        sharedPreferencesService
                                            .getString('cart_Id')
                                            .toString(),
                                      
                                        context));
                                    showModalBottomSheet<void>(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.kwhite,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(5.h),
                                                  topRight:
                                                      Radius.circular(5.h),
                                                ),
                                              ),
                                              height: 35.h,
                                              child: Column(
                                                children: [
                                                  Padding(
                                                    padding: padding5,
                                                    child: ListTile(
                                                      leading: CircleAvatar(
                                                          backgroundColor:
                                                              AppColors.kred,
                                                          child: Icon(
                                                            size: 3.h,
                                                            Icons.done,
                                                            color: AppColors
                                                                .kwhite,
                                                          )),
                                                      title: Text(
                                                        'Your Product is added to cart'
                                                            .toString(),
                                                        style: sans12light,
                                                        maxLines: 2,
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: padding5,
                                                    child: Material(
                                                      elevation: 3,
                                                      child: Container(
                                                        height: 4.h,
                                                        color: AppColors
                                                            .kgreyButtonColor,
                                                        child: Row(
                                                          children: [
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left:
                                                                          5.w),
                                                              child: Text(
                                                                "Cart Total",
                                                                style:
                                                                    sans12light,
                                                              ),
                                                            ),
                                                            const Spacer(),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      right:
                                                                          5.w),
                                                              child: Text(
                                                                addState.updateCartModel.data!
                                                                            .cartDetails ==
                                                                        null
                                                                    ? "0"
                                                                    : "${addState.updateCartModel.data!.cartDetails!.totalPrice}",
                                                                style:
                                                                    sans12bold,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  size1,
                                                  Padding(
                                                    padding: padding5,
                                                    child: InkWell(
                                                      onTap: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: Container(
                                                        height: 5.h,
                                                        width: 100.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                            5,
                                                          ),
                                                          border: Border.all(
                                                            color: AppColors
                                                                .kgrey77,
                                                          ),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          "Continue Shopping",
                                                          style: sans12light,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  size1,
                                                  Padding(
                                                    padding: padding5,
                                                    child: InkWell(
                                                      onTap: () {
                                                        log("View Cart Pressed 1");
                                                        setState(() {
                                                          Navigator.of(context)
                                                              .pop();
                                                          _cartBloc.add(
                                                            GetCartEvent(
                                                                sharedPreferencesService
                                                                    .getString(
                                                                        'cart_Id'),
                                                                
                                                                context),
                                                          );
                                                          controller
                                                              .jumpToTab(3);
                                                          _cartBloc.add(GetCartEvent(
                                                              sharedPreferencesService
                                                                  .getString(
                                                                      'cart_Id'),
                                                             
                                                              context));
                                                        });
                                                      },
                                                      child: Container(
                                                        height: 5.h,
                                                        width: 100.w,
                                                        decoration: BoxDecoration(
                                                            color: AppColors
                                                                .kEmailButtonBlue,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .kgrey77)),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          "VIEW CART",
                                                          style: sans12bold
                                                              .copyWith(
                                                                  color: AppColors
                                                                      .kwhite),
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ));
                                        });
                                  }
                                },
                              ),
                              BlocListener(
                                bloc: wishlishtBloc,
                                listener: (context, wishListstate) {
                                  if (wishListstate is AddToWishlistSuccess) {
                                    ShowSnackBar.showSnackBar(context,
                                        "Item Successfully added to Wishlist");
                                  } else if (wishListstate is WishlistLoading) {
                                    // setState(() {
                                    //   // _isCreatingWishlist = true;
                                    // });
                                  } else if (wishListstate is WishlistError) {
                                    ShowSnackBar.showSnackBar(context,
                                        "Error: ${wishListstate.error}");
                                  } else if (wishListstate
                                      is CreateWishlistSuccess) {
                                    ScaffoldMessenger.of(context)
                                        .clearSnackBars();
                                    ShowSnackBar.showSnackBar(context,
                                        'Successfully created a wishlist');
                                  } else if (wishListstate
                                      is GetWishlistSuccess) {
                                    if (wishListstate.getWishlistModel.data!
                                            .wishList![0].name !=
                                        null) {
                                      setState(() {
                                        selectedValue = wishListstate
                                            .getWishlistModel
                                            .data!
                                            .wishList![0]
                                            .name;
                                      });
                                    }
                                  }
                                },
                              )
                            ],
                            child: _productsList.isEmpty
                                ? const Center(child: Text("No Product Found"))
                                : RefreshIndicator(
                                    onRefresh: () {
                                      return Future.delayed(
                                          const Duration(milliseconds: 1), () {
                                        _productsList.clear();
                                        pageNumber = 1;
                                        searchController.text = widget.keyword;
                                        bodyMap.addAll({
                                          'search_key': widget.keyword,
                                        });
                                        if (sharedPreferencesService
                                            .getString("loginToken")
                                            .isNotEmpty) {
                                          allWishlists.clear();
                                          fetchWishlist();
                                        }
                                        _scrollController
                                            .addListener(_scrollListener);
                                        productListingBloc.add(
                                          GetProductListing(bodyMap,
                                              sortingOrder, '20', pageNumber),
                                        );
                                        searchController.text = widget.keyword;
                                      });
                                      //   },
                                    },
                                    child: GridView.builder(
                                      controller: _scrollController,
                                      itemCount: _productsList.length,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: listview ? 1 : 2,
                                        childAspectRatio: listview ? 2.2 : 0.62,
                                        mainAxisSpacing: 0,
                                      ),
                                      itemBuilder: ((context, index) {
                                        return listview
                                            ? Stack(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      SearchProductListWidget(
                                                        omaDiscount:
                                                            _productsList[index]
                                                                .omaDiscount!,
                                                        isWishlist:
                                                            _productsList[index]
                                                                    .isWishlist ??
                                                                false,
                                                        dotsIndicator: _productsList[
                                                                        index]
                                                                    .allImageUrls!
                                                                    .length <
                                                                2
                                                            ? const SizedBox()
                                                            : DotsIndicator(
                                                                decorator:
                                                                    DotsDecorator(
                                                                  size: const Size
                                                                      .square(
                                                                      5),
                                                                  activeSize:
                                                                      const Size
                                                                          .square(
                                                                          5),
                                                                  spacing:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          3.0),
                                                                  activeColor:
                                                                      AppColors
                                                                          .kblue,
                                                                  color: AppColors
                                                                      .kgrey77
                                                                      .withOpacity(
                                                                          0.3),
                                                                ),
                                                                axis: Axis
                                                                    .horizontal,
                                                                dotsCount: _productsList[index]
                                                                            .allImageUrls!
                                                                            .length >
                                                                        4
                                                                    ? 4
                                                                    : _productsList[
                                                                            index]
                                                                        .allImageUrls!
                                                                        .length,
                                                                position: _productsList[
                                                                        index]
                                                                    .imageIndex),
                                                        carousalSlider:
                                                            Flexible(
                                                          child: CarouselSlider(
                                                            options:
                                                                CarouselOptions(
                                                              viewportFraction:
                                                                  0.9,
                                                              autoPlay: false,
                                                              aspectRatio: 1.0,
                                                              enableInfiniteScroll:
                                                                  false,
                                                              enlargeCenterPage:
                                                                  true,
                                                              onPageChanged:
                                                                  (imgIndex,
                                                                      reason) {
                                                                setState(() {
                                                                  _productsList[
                                                                              index]
                                                                          .imageIndex =
                                                                      imgIndex %
                                                                          4;
                                                                });
                                                              },
                                                            ),
                                                            items: [
                                                              for (int i = 0;
                                                                  i <
                                                                      _productsList[
                                                                              index]
                                                                          .allImageUrls!
                                                                          .length;
                                                                  i++)
                                                                Image.network(
                                                                  _productsList[
                                                                          index]
                                                                      .allImageUrls![
                                                                          i]
                                                                      .toString(),
                                                                  errorBuilder:
                                                                      (context,
                                                                          error,
                                                                          stackTrace) {
                                                                    return Image.asset(
                                                                        Appimages
                                                                            .no_image);
                                                                  },
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  // height: 3.5.h,
                                                                  // width: 60.w,
                                                                )
                                                            ],
                                                          ),
                                                        ),
                                                        productOnTap: () {
                                                          setState(() {
                                                            _isOnSameScreen =
                                                                false;
                                                          });
                                                          Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) => ProductDetailScreen(
                                                                 
                                                                    productID: _productsList[
                                                                            index]
                                                                        .productId
                                                                        .toString(),
                                                                    body: {
                                                                      'id_product': _productsList[
                                                                              index]
                                                                          .productId
                                                                          .toString(),
                                                                      'id_customization':
                                                                          "0",
                                                                    }),
                                                              )).then((_) {
                                                            setState(() {
                                                              _isOnSameScreen =
                                                                  true;
                                                            });
                                                          });
                                                        },
                                                        unfavoriteOnTap: () {
                                                          if (kDebugMode) {
                                                            log("Favourite tap");
                                                          }
                                                          if (sharedPreferencesService
                                                              .getString(
                                                                  'loginToken')
                                                              .isNotEmpty) {
                                                            wishlishtBloc.add(
                                                                GetWishList(
                                                                    pageNumber:
                                                                        1,
                                                                    productId:
                                                                        '${_productsList[index].productId!}'));
                                                            showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return AlertDialog(
                                                                    shadowColor: Platform
                                                                            .isIOS
                                                                        ? AppColors
                                                                            .blackLight
                                                                            .withOpacity(0.5)
                                                                        : null,
                                                                    backgroundColor:
                                                                        AppColors
                                                                            .kwhite,
                                                                    surfaceTintColor:
                                                                        AppColors
                                                                            .kwhite,
                                                                    title:
                                                                        Padding(
                                                                      padding: EdgeInsets
                                                                          .fromLTRB(
                                                                              9.5.w,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      child:
                                                                          Text(
                                                                        AppStrings()
                                                                            .wishListDialogTitle,
                                                                        style: sans15.copyWith(
                                                                            color:
                                                                                AppColors.kgrey77),
                                                                      ),
                                                                    ),
                                                                    content: StatefulBuilder(builder: (BuildContext
                                                                            context,
                                                                        StateSetter
                                                                            setState) {
                                                                      return BlocBuilder(
                                                                        bloc:
                                                                            wishlishtBloc,
                                                                        builder:
                                                                            ((context,
                                                                                wishliststate) {
                                                                          if (wishliststate
                                                                              is GetWishlistSuccess) {
                                                                            return SizedBox(
                                                                              height: wishliststate.getWishlistModel.data!.wishList!.isEmpty ? 20.h : 15.h,
                                                                              child: Column(
                                                                                children: [
                                                                                  wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                      ? SizedBox(
                                                                                          width: 55.w,
                                                                                          child: TextField(
                                                                                            style: sans12light,
                                                                                            controller: createWishlistController,
                                                                                            onSubmitted: (value) {
                                                                                              FocusScope.of(context).requestFocus(FocusNode());

                                                                                              wishlishtBloc.add(CreateWishlist(createWishlistController.text));
                                                                                            },
                                                                                            decoration: InputDecoration(
                                                                                              hintText: "Create a new Wishlist",
                                                                                              hintStyle: sans9,
                                                                                              fillColor: AppColors.klightgrey,
                                                                                              contentPadding: EdgeInsets.only(left: 2.w, top: 1.h, bottom: 1.h),
                                                                                              border: const OutlineInputBorder(),
                                                                                              isDense: true,
                                                                                            ),
                                                                                          ),
                                                                                        )
                                                                                      // : const Text("data"),
                                                                                      : DropdownButton<String>(
                                                                                          hint: const Text('None'),
                                                                                          style: sans10light,
                                                                                          value: selectedValue != null && allWishlists.any((element) => element.name == selectedValue) ? selectedValue : wishliststate.getWishlistModel.data!.wishList![0].name,
                                                                                          onChanged: null,
                                                                                          items: allWishlists.map<DropdownMenuItem<String>>((s) {
                                                                                            return DropdownMenuItem<String>(
                                                                                              value: s.name,
                                                                                              child: Text(
                                                                                                s.name.toString(),
                                                                                                style: sans12light,
                                                                                              ),
                                                                                            );
                                                                                          }).toList(),
                                                                                        ),
                                                                                  // Text(wishliststate.getWishlistModel.data!.wishList!.length.toString()),
                                                                                  size2,
                                                                                  wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                      ? BlocListener<WishlishtBloc, WishlistState>(
                                                                                          bloc: wishlishtBloc,
                                                                                          listener: (context, state) {
                                                                                            if (state is DeleteWishlistProductSuccess) {}
                                                                                          },
                                                                                          child: InkWell(
                                                                                            onTap: () {
                                                                                              Navigator.of(context).pop();

                                                                                              FocusScope.of(context).requestFocus(FocusNode());

                                                                                              wishlishtBloc.add(CreateWishlist(createWishlistController.text));
                                                                                              createWishlistController.clear();
                                                                                              setState(() {
                                                                                                isloading = false;
                                                                                              });
                                                                                            },
                                                                                            child: const WishlistSaveButton(),
                                                                                          ),
                                                                                        )
                                                                                      : BlueRectangleButton2(
                                                                                          color: AppColors.kgreen,
                                                                                          title: 'Select',
                                                                                          ontap: () {
                                                                                            Navigator.pop(context);
                                                                                            showDialog(
                                                                                                context: context,
                                                                                                builder: (BuildContext context) {
                                                                                                  return AlertDialog(
                                                                                                    shadowColor: Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
                                                                                                    surfaceTintColor: AppColors.kwhite,
                                                                                                    backgroundColor: AppColors.kwhite,
                                                                                                    title: Center(
                                                                                                      child: Text(
                                                                                                        'Confirm Cancellation',
                                                                                                        textAlign: TextAlign.center,
                                                                                                        style: TextStyle(fontFamily: 'Calibri', color: AppColors.kgrey77, fontSize: 14.sp, fontWeight: FontWeight.bold),
                                                                                                      ),
                                                                                                    ),
                                                                                                    content: Text(
                                                                                                      'Please confirm, would you like to delete this item from wishlist?',
                                                                                                      style: sans12light,
                                                                                                      textAlign: TextAlign.center,
                                                                                                    ),
                                                                                                    actions: <Widget>[
                                                                                                      InkWell(
                                                                                                        onTap: () {
                                                                                                          wishlishtBloc.add(DeleteProductFromWishList(
                                                                                                            {
                                                                                                              'id_product': _productsList[index].productId.toString(),
                                                                                                              'id_product_attribute': '',
                                                                                                              'id_wishlist': wishliststate.getWishlistModel.data!.wishList![0].idWishlist.toString(),
                                                                                                            },
                                                                                                          ));

                                                                                                          Navigator.pop(context);
                                                                                                          showDialog(
                                                                                                              context: context,
                                                                                                              builder: (BuildContext context) {
                                                                                                                return AlertDialog(
                                                                                                                  shadowColor: Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
                                                                                                                  surfaceTintColor: AppColors.kwhite,
                                                                                                                  backgroundColor: AppColors.kwhite,
                                                                                                                  title: Center(
                                                                                                                    child: Row(
                                                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                                                      children: [
                                                                                                                        CircleAvatar(
                                                                                                                          radius: 1.5.h,
                                                                                                                          backgroundColor: AppColors.kgreen,
                                                                                                                          child: Icon(
                                                                                                                            Icons.done,
                                                                                                                            weight: 2.0,
                                                                                                                            color: AppColors.kwhite,
                                                                                                                          ),
                                                                                                                        ),
                                                                                                                        size3,
                                                                                                                        Text(
                                                                                                                          'Item Removed',
                                                                                                                          textAlign: TextAlign.center,
                                                                                                                          style: TextStyle(fontFamily: 'Calibri', color: AppColors.kgrey77, fontSize: 14.sp, fontWeight: FontWeight.bold),
                                                                                                                        ),
                                                                                                                      ],
                                                                                                                    ),
                                                                                                                  ),
                                                                                                                  content: Text(
                                                                                                                    'Your item is successfully removed from your selected wishlist. Please tap on your screen to continue shopping at ezkrt.',
                                                                                                                    style: sans12light,
                                                                                                                    textAlign: TextAlign.center,
                                                                                                                  ),
                                                                                                                );
                                                                                                              }).then((value) {
                                                                                                            productListingBloc.add(
                                                                                                              GetProductListing(bodyMap, sortingOrder, '20', pageNumber),
                                                                                                            );

                                                                                                            _productsList.clear();
                                                                                                          });
                                                                                                        },
                                                                                                        child: Container(
                                                                                                          alignment: Alignment.center,
                                                                                                          height: 5.h,
                                                                                                          width: 30.w,
                                                                                                          decoration: BoxDecoration(color: AppColors.greenDrak, borderRadius: BorderRadius.circular(1.h)),
                                                                                                          child: Text(
                                                                                                            "Yes",
                                                                                                            style: TextStyle(fontFamily: 'Calibri', color: AppColors.white, fontSize: 14.sp),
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
                                                                                                            decoration: BoxDecoration(color: AppColors.kred, borderRadius: BorderRadius.circular(1.h)),
                                                                                                            child: Text(
                                                                                                              "No",
                                                                                                              style: TextStyle(fontFamily: 'Calibri', color: AppColors.white, fontSize: 14.sp),
                                                                                                            ),
                                                                                                          ),
                                                                                                        ),
                                                                                                      ),
                                                                                                    ],
                                                                                                  );
                                                                                                });
                                                                                          },
                                                                                        ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          }

                                                                          return SizedBox(
                                                                            height:
                                                                                15.h,
                                                                            child:
                                                                                const Center(child: CircularProgressIndicator()),
                                                                          );
                                                                        }),
                                                                      );
                                                                    }),
                                                                  );
                                                                });
                                                          }
                                                        },
                                                        addToCartOnTap: () {
                                                          if (sharedPreferencesService
                                                              .getString(
                                                                  "cart_Id")
                                                              .isEmpty) {
                                                            _cartBloc.add(
                                                                AddToCartEvent(
                                                              {
                                                                'id_product':
                                                                    _productsList[
                                                                            index]
                                                                        .productId
                                                                        .toString(),
                                                                'qty': '1',
                                                                'add': '1',
                                                              },
                                                            ));
                                                          } else {
                                                            //In case of token stored
                                                            _cartBloc.add(
                                                                UpdateCartEvent(
                                                              {
                                                                'id_product':
                                                                    _productsList[
                                                                            index]
                                                                        .productId
                                                                        .toString(),
                                                                'qty': '1',
                                                                'update': '1',
                                                                'id_cart': sharedPreferencesService
                                                                    .getString(
                                                                        "cart_Id"),
                                                                'id_customization':
                                                                    "0"
                                                              },
                                                            ));
                                                          }
                                                        },
                                                        imageString:
                                                            _productsList[index]
                                                                .coverImageUrl
                                                                .toString(),
                                                        title:
                                                            _productsList[index]
                                                                .name
                                                                .toString(),
                                                        price:
                                                            _productsList[index]
                                                                .price
                                                                .toString(),
                                                        reduction: _productsList[
                                                                    index]
                                                                .specificPrices!
                                                                .reduction ??
                                                            "",
                                                        reductionType: _productsList[
                                                                    index]
                                                                .specificPrices!
                                                                .reductionType ??
                                                            "",
                                                        hasdiscount:
                                                            _productsList[index]
                                                                    .hasDiscount ??
                                                                false,
                                                        discountprice:
                                                            _productsList[index]
                                                                .discountedPrice
                                                                .toString(),
                                                        deliveryMessage:
                                                            _productsList[index]
                                                                .deliveryMessage
                                                                .toString(),
                                                        favoriteOnTap: () {
                                                          if (sharedPreferencesService
                                                              .getString(
                                                                  'loginToken')
                                                              .isEmpty) {
                                                            _cartBloc.add(GetCartEvent(
                                                                sharedPreferencesService
                                                                    .getString(
                                                                        'cart_Id'),
                                                               
                                                                context));
                                                            pushScreen(context,
                                                                screen:
                                                                    const LoginHomeScreen(),
                                                                withNavBar:
                                                                    false);
                                                          } else {
                                                            wishlishtBloc.add(
                                                                GetWishList());

                                                            showDialog(
                                                                context:
                                                                    context,
                                                                builder:
                                                                    (context) {
                                                                  return AlertDialog(
                                                                    shadowColor: Platform
                                                                            .isIOS
                                                                        ? AppColors
                                                                            .blackLight
                                                                            .withOpacity(0.5)
                                                                        : null,
                                                                    backgroundColor:
                                                                        AppColors
                                                                            .kwhite,
                                                                    title:
                                                                        Padding(
                                                                      padding: EdgeInsets
                                                                          .fromLTRB(
                                                                              11.w,
                                                                              0,
                                                                              0,
                                                                              0),
                                                                      child:
                                                                          Text(
                                                                        'Select Your Wishlist',
                                                                        style: sans15.copyWith(
                                                                            color:
                                                                                AppColors.kgrey),
                                                                      ),
                                                                    ),
                                                                    content: StatefulBuilder(builder: (BuildContext
                                                                            context,
                                                                        StateSetter
                                                                            setState) {
                                                                      return BlocBuilder(
                                                                        bloc:
                                                                            wishlishtBloc,
                                                                        builder:
                                                                            ((context,
                                                                                wishliststate) {
                                                                          if (wishliststate
                                                                              is GetWishlistSuccess) {
                                                                            allWishlists.clear();

                                                                            for (int i = 0;
                                                                                i < wishliststate.getWishlistModel.data!.wishList!.length;
                                                                                i++) {
                                                                              allWishlists.add(wishliststate.getWishlistModel.data!.wishList![i]);

                                                                              selectedValue ??= wishliststate.getWishlistModel.data!.wishList![0].name;
                                                                            }

                                                                            return SizedBox(
                                                                              height: wishliststate.getWishlistModel.data!.wishList!.isEmpty ? 20.h : 15.h,
                                                                              child: Column(
                                                                                children: [
                                                                                  wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                                      ? SizedBox(
                                                                                          width: 70.w,
                                                                                          child: TextField(
                                                                                            style: sans12light,
                                                                                            controller: createWishlistController,
                                                                                            onChanged: (value) {
                                                                                              setState(() {});
                                                                                            },
                                                                                            onSubmitted: (value) {
                                                                                              FocusScope.of(context).requestFocus(FocusNode());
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
                                                                                          hint: const Text('None'),
                                                                                          style: sans10light,
                                                                                          value: selectedValue != null && allWishlists.any((element) => element.name == selectedValue) ? selectedValue : wishliststate.getWishlistModel.data!.wishList![0].name,
                                                                                          onChanged: null,
                                                                                          items: allWishlists.map<DropdownMenuItem<String>>((s) {
                                                                                            return DropdownMenuItem<String>(
                                                                                              value: s.name,
                                                                                              child: Text(
                                                                                                s.name.toString(),
                                                                                                style: sans12light,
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
                                                                                      ? BlocListener<WishlishtBloc, WishlistState>(
                                                                                          bloc: wishlishtBloc,
                                                                                          listener: (context, state) {},
                                                                                          child: InkWell(
                                                                                            onTap: () {
                                                                                              if (createWishlistController.text.length < 4) {
                                                                                              } else {
                                                                                                Navigator.of(context).pop();

                                                                                                FocusScope.of(context).requestFocus(FocusNode());

                                                                                                wishlishtBloc.add(CreateWishlist(createWishlistController.text));

                                                                                                setState(() {
                                                                                                  createWishlistController.clear();
                                                                                                });
                                                                                              }
                                                                                            },
                                                                                            child: const WishlistSaveButton(),
                                                                                          ),
                                                                                        )
                                                                                      : InkWell(
                                                                                          onTap: () {
                                                                                            if (wishlistId == "0") {
                                                                                              wishlistId = allWishlists[0].idWishlist!;
                                                                                            }

                                                                                            Map<String, String> map = {
                                                                                              'id_wishlist': wishlistId.toString(),
                                                                                              'id_product': _productsList[index].productId.toString(),
                                                                                              'id_customization': '0',
                                                                                              'quantity': '1'
                                                                                            };

                                                                                            // for (int j = 0; j < state.productDetailModel.data!.product!.attributeKeys!.group!.entries.length; j++) {
                                                                                            //   map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] = state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).value.toString();
                                                                                            // }

                                                                                            log(map.toString());

                                                                                            wishlishtBloc.add(AddToWishList(map));
                                                                                            productListingBloc.add(
                                                                                              GetProductListing(bodyMap, sortingOrder, '20', pageNumber),
                                                                                            );
                                                                                            _productsList.clear();
                                                                                            Navigator.of(context).pop();
                                                                                          },
                                                                                          child: const WishlistSaveButton(),
                                                                                        ),
                                                                                ],
                                                                              ),
                                                                            );
                                                                          }

                                                                          return SizedBox(
                                                                            height:
                                                                                15.h,
                                                                            child:
                                                                                const Center(child: CircularProgressIndicator()),
                                                                          );
                                                                        }),
                                                                      );
                                                                    }),
                                                                  );
                                                                });
                                                          }
                                                        },
                                                      ),
                                                      const Divider(),
                                                    ],
                                                  ),
                                                  _productsList[index].onSale
                                                      ? Positioned(
                                                          top: 0.h,
                                                          left: 0.w,
                                                          child: Image.asset(
                                                            "assets/iconsuo/sale_tag.png",

                                                            fit: BoxFit.contain,
                                                            height: 1.5.h,
                                                            // width: 60.w,
                                                          ),
                                                        )
                                                      : const SizedBox(),
                                                ],
                                              )

                                            /* -------------------------------------------------------------------------- */
                                            /*                              GRID VIEW PRODUCT                             */
                                            /* -------------------------------------------------------------------------- */
                                            : SearchProductGridWidget(
                                                omaDiscount:
                                                    _productsList[index]
                                                        .omaDiscount,
                                                onsale:
                                                    _productsList[index].onSale,
                                                caroselSlider: Center(
                                                  child: CarouselSlider(
                                                    options: CarouselOptions(
                                                      viewportFraction: 1,
                                                      autoPlay: false,
                                                      aspectRatio: 1.4,
                                                      enableInfiniteScroll:
                                                          false,
                                                      enlargeCenterPage: true,
                                                      onPageChanged:
                                                          (imgindex, reason) {
                                                        setState(() {
                                                          _productsList[index]
                                                                  .imageIndex =
                                                              imgindex % 4;
                                                        });
                                                      },
                                                    ),
                                                    items: [
                                                      for (int k = 0;
                                                          k <
                                                              _productsList[
                                                                      index]
                                                                  .allImageUrls!
                                                                  .length;
                                                          k++)
                                                        Image.network(
                                                          _productsList[index]
                                                              .allImageUrls![k]
                                                              .toString(),
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return Image.asset(
                                                                Appimages
                                                                    .no_image);
                                                          },
                                                          fit: BoxFit.contain,
                                                        )
                                                    ],
                                                  ),
                                                ),
                                                dotsIndicator: _productsList[
                                                                index]
                                                            .allImageUrls!
                                                            .length <
                                                        2
                                                    ? const SizedBox()
                                                    : DotsIndicator(
                                                        decorator:
                                                            DotsDecorator(
                                                          size:
                                                              const Size.square(
                                                                  5),
                                                          activeSize:
                                                              const Size.square(
                                                                  5),
                                                          spacing:
                                                              const EdgeInsets
                                                                  .all(3.0),
                                                          activeColor:
                                                              AppColors.kblue,
                                                          color: AppColors
                                                              .kgrey77
                                                              .withOpacity(0.3),
                                                        ),
                                                        dotsCount: _productsList[
                                                                        index]
                                                                    .allImageUrls!
                                                                    .length >
                                                                4
                                                            ? 4
                                                            : _productsList[
                                                                    index]
                                                                .allImageUrls!
                                                                .length,
                                                        position:
                                                            _productsList[index]
                                                                .imageIndex,
                                                      ),
                                                isWishlist: _productsList[index]
                                                    .isWishlist!,
                                                border: index % 2 == 0
                                                    ? Border(
                                                        right: BorderSide(
                                                            width: 0.2,
                                                            color: AppColors
                                                                .kgrey77
                                                                .withOpacity(
                                                                    0.3)), // Left border
                                                        bottom: BorderSide(
                                                            width: 0.2,
                                                            color: AppColors
                                                                .kgrey77
                                                                .withOpacity(
                                                                    0.3)), // Bottom border
                                                      )
                                                    : Border(
                                                        left: BorderSide(
                                                            width: 0.2,
                                                            color: AppColors
                                                                .kgrey77
                                                                .withOpacity(
                                                                    0.3)), // Left border
                                                        bottom: BorderSide(
                                                            width: 0.2,
                                                            color: AppColors
                                                                .kgrey77
                                                                .withOpacity(
                                                                    0.3)), // Bottom border
                                                      ),
                                                hasdiscount:
                                                    _productsList[index]
                                                            .hasDiscount ??
                                                        false,
                                                discount: _productsList[index]
                                                    .discountedPrice
                                                    .toString(),
                                                imageString:
                                                    _productsList[index]
                                                        .coverImageUrl
                                                        .toString(),
                                                title: _productsList[index]
                                                    .name
                                                    .toString(),
                                                price: _productsList[index]
                                                    .price
                                                    .toString(),
                                                reduction: _productsList[index]
                                                        .specificPrices!
                                                        .reduction ??
                                                    "",
                                                discountType:
                                                    _productsList[index]
                                                            .specificPrices!
                                                            .reductionType ??
                                                        "",
                                                deliveryMessage:
                                                    _productsList[index]
                                                        .deliveryMessage
                                                        .toString(),
                                                shareOnTap: () {
                                                  Share.share(
                                                      _productsList[index]
                                                          .productUrl
                                                          .toString());
                                                },
                                                unfavouriteOnTap: () {
                                                  if (kDebugMode) {
                                                    log("Favourite tap");
                                                  }
                                                  if (sharedPreferencesService
                                                      .getString('loginToken')
                                                      .isNotEmpty) {
                                                    wishlishtBloc.add(GetWishList(
                                                        pageNumber: 1,
                                                        productId:
                                                            '${_productsList[index].productId!}'));
                                                    showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return AlertDialog(
                                                            shadowColor: Platform
                                                                    .isIOS
                                                                ? AppColors
                                                                    .blackLight
                                                                    .withOpacity(
                                                                        0.5)
                                                                : null,
                                                            backgroundColor:
                                                                AppColors
                                                                    .kwhite,
                                                            surfaceTintColor:
                                                                AppColors
                                                                    .kwhite,
                                                            title: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .fromLTRB(
                                                                          9.5.w,
                                                                          0,
                                                                          0,
                                                                          0),
                                                              child: Text(
                                                                AppStrings()
                                                                    .wishListDialogTitle,
                                                                style: sans15.copyWith(
                                                                    color: AppColors
                                                                        .kgrey77),
                                                              ),
                                                            ),
                                                            content: StatefulBuilder(
                                                                builder: (BuildContext
                                                                        context,
                                                                    StateSetter
                                                                        setState) {
                                                              return BlocBuilder(
                                                                bloc:
                                                                    wishlishtBloc,
                                                                builder: ((context,
                                                                    wishliststate) {
                                                                  if (wishliststate
                                                                      is GetWishlistSuccess) {
                                                                    return SizedBox(
                                                                      height: wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? 20.h
                                                                          : 15.h,
                                                                      child:
                                                                          Column(
                                                                        children: [
                                                                          wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                              ? SizedBox(
                                                                                  width: 55.w,
                                                                                  child: TextField(
                                                                                    style: sans12light,
                                                                                    controller: createWishlistController,
                                                                                    onSubmitted: (value) {
                                                                                      FocusScope.of(context).requestFocus(FocusNode());

                                                                                      wishlishtBloc.add(CreateWishlist(createWishlistController.text));
                                                                                    },
                                                                                    decoration: InputDecoration(
                                                                                      hintText: "Create a new Wishlist",
                                                                                      hintStyle: sans9,
                                                                                      fillColor: AppColors.klightgrey,
                                                                                      contentPadding: EdgeInsets.only(left: 2.w, top: 1.h, bottom: 1.h),
                                                                                      border: const OutlineInputBorder(),
                                                                                      isDense: true,
                                                                                    ),
                                                                                  ),
                                                                                )
                                                                              // : const Text("data"),
                                                                              : DropdownButton<String>(
                                                                                  hint: const Text('None'),
                                                                                  style: sans10light,
                                                                                  value: selectedValue != null && allWishlists.any((element) => element.name == selectedValue) ? selectedValue : wishliststate.getWishlistModel.data!.wishList![0].name,
                                                                                  onChanged: null,
                                                                                  items: allWishlists.map<DropdownMenuItem<String>>((s) {
                                                                                    return DropdownMenuItem<String>(
                                                                                      value: s.name,
                                                                                      child: Text(
                                                                                        s.name.toString(),
                                                                                        style: sans12light,
                                                                                      ),
                                                                                    );
                                                                                  }).toList(),
                                                                                ),
                                                                          // Text(wishliststate.getWishlistModel.data!.wishList!.length.toString()),
                                                                          size2,
                                                                          wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                              ? BlocListener<WishlishtBloc, WishlistState>(
                                                                                  bloc: wishlishtBloc,
                                                                                  listener: (context, state) {
                                                                                    if (state is DeleteWishlistProductSuccess) {}
                                                                                  },
                                                                                  child: InkWell(
                                                                                    onTap: () {
                                                                                      Navigator.of(context).pop();

                                                                                      FocusScope.of(context).requestFocus(FocusNode());

                                                                                      wishlishtBloc.add(CreateWishlist(createWishlistController.text));
                                                                                      createWishlistController.clear();
                                                                                      setState(() {
                                                                                        isloading = false;
                                                                                      });
                                                                                    },
                                                                                    child: const WishlistSaveButton(),
                                                                                  ),
                                                                                )
                                                                              : BlueRectangleButton2(
                                                                                  color: AppColors.kgreen,
                                                                                  title: 'Select',
                                                                                  ontap: () {
                                                                                    Navigator.pop(context);
                                                                                    showDialog(
                                                                                        context: context,
                                                                                        builder: (BuildContext context) {
                                                                                          return AlertDialog(
                                                                                            shadowColor: Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
                                                                                            surfaceTintColor: AppColors.kwhite,
                                                                                            backgroundColor: AppColors.kwhite,
                                                                                            title: Center(
                                                                                              child: Text(
                                                                                                'Confirm Cancellation',
                                                                                                textAlign: TextAlign.center,
                                                                                                style: TextStyle(fontFamily: 'Calibri', color: AppColors.kgrey77, fontSize: 14.sp, fontWeight: FontWeight.bold),
                                                                                              ),
                                                                                            ),
                                                                                            content: Text(
                                                                                              'Please confirm, would you like to delete this item from wishlist?',
                                                                                              style: sans12light,
                                                                                              textAlign: TextAlign.center,
                                                                                            ),
                                                                                            actions: <Widget>[
                                                                                              InkWell(
                                                                                                onTap: () {
                                                                                                  wishlishtBloc.add(DeleteProductFromWishList(
                                                                                                    {
                                                                                                      'id_product': _productsList[index].productId.toString(),
                                                                                                      'id_product_attribute': '',
                                                                                                      'id_wishlist': wishliststate.getWishlistModel.data!.wishList![0].idWishlist.toString(),
                                                                                                    },
                                                                                                  ));

                                                                                                  Navigator.pop(context);
                                                                                                  showDialog(
                                                                                                      context: context,
                                                                                                      builder: (BuildContext context) {
                                                                                                        return AlertDialog(
                                                                                                          shadowColor: Platform.isIOS ? AppColors.blackLight.withOpacity(0.5) : null,
                                                                                                          surfaceTintColor: AppColors.kwhite,
                                                                                                          backgroundColor: AppColors.kwhite,
                                                                                                          title: Center(
                                                                                                            child: Row(
                                                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                                                              children: [
                                                                                                                CircleAvatar(
                                                                                                                  radius: 1.5.h,
                                                                                                                  backgroundColor: AppColors.kgreen,
                                                                                                                  child: Icon(
                                                                                                                    Icons.done,
                                                                                                                    weight: 2.0,
                                                                                                                    color: AppColors.kwhite,
                                                                                                                  ),
                                                                                                                ),
                                                                                                                size3,
                                                                                                                Text(
                                                                                                                  'Item Removed',
                                                                                                                  textAlign: TextAlign.center,
                                                                                                                  style: TextStyle(fontFamily: 'Calibri', color: AppColors.kgrey77, fontSize: 14.sp, fontWeight: FontWeight.bold),
                                                                                                                ),
                                                                                                              ],
                                                                                                            ),
                                                                                                          ),
                                                                                                          content: Text(
                                                                                                            'Your item is successfully removed from your selected wishlist. Please tap on your screen to continue shopping at ezkrt.',
                                                                                                            style: sans12light,
                                                                                                            textAlign: TextAlign.center,
                                                                                                          ),
                                                                                                        );
                                                                                                      }).then((value) {
                                                                                                    productListingBloc.add(
                                                                                                      GetProductListing(bodyMap, sortingOrder, '20', pageNumber),
                                                                                                    );

                                                                                                    _productsList.clear();
                                                                                                  });
                                                                                                },
                                                                                                child: Container(
                                                                                                  alignment: Alignment.center,
                                                                                                  height: 5.h,
                                                                                                  width: 30.w,
                                                                                                  decoration: BoxDecoration(color: AppColors.greenDrak, borderRadius: BorderRadius.circular(1.h)),
                                                                                                  child: Text(
                                                                                                    "Yes",
                                                                                                    style: TextStyle(fontFamily: 'Calibri', color: AppColors.white, fontSize: 14.sp),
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
                                                                                                    decoration: BoxDecoration(color: AppColors.kred, borderRadius: BorderRadius.circular(1.h)),
                                                                                                    child: Text(
                                                                                                      "No",
                                                                                                      style: TextStyle(fontFamily: 'Calibri', color: AppColors.white, fontSize: 14.sp),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          );
                                                                                        });
                                                                                  },
                                                                                ),
                                                                        ],
                                                                      ),
                                                                    );
                                                                  }

                                                                  return SizedBox(
                                                                    height:
                                                                        15.h,
                                                                    child: const Center(
                                                                        child:
                                                                            CircularProgressIndicator()),
                                                                  );
                                                                }),
                                                              );
                                                            }),
                                                          );
                                                        });
                                                  }
                                                },
                                                favouriteOnTap: () {
                                                  if (sharedPreferencesService
                                                      .getString('loginToken')
                                                      .isEmpty) {
                                                    // widget.controller
                                                    //     .jumpToTab(4);
                                                    _cartBloc.add(GetCartEvent(
                                                        sharedPreferencesService
                                                            .getString(
                                                                'cart_Id'),
                                            
                                                        context));
                                                    pushScreen(context,
                                                        screen:
                                                            const LoginHomeScreen(),
                                                        withNavBar: false);
                                                  } else {
                                                    wishlishtBloc
                                                        .add(GetWishList());

                                                    showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return AlertDialog(
                                                            shadowColor: Platform
                                                                    .isIOS
                                                                ? AppColors
                                                                    .blackLight
                                                                    .withOpacity(
                                                                        0.5)
                                                                : null,
                                                            backgroundColor:
                                                                AppColors
                                                                    .kwhite,
                                                            surfaceTintColor:
                                                                AppColors
                                                                    .kwhite,
                                                            title: Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .fromLTRB(
                                                                          9.5.w,
                                                                          0,
                                                                          0,
                                                                          0),
                                                              child: Text(
                                                                'Select Your Wishlist',
                                                                style: sans15.copyWith(
                                                                    color: AppColors
                                                                        .kgrey),
                                                              ),
                                                            ),
                                                            content: StatefulBuilder(
                                                                builder: (BuildContext
                                                                        context,
                                                                    StateSetter
                                                                        setState) {
                                                              return BlocBuilder(
                                                                bloc:
                                                                    wishlishtBloc,
                                                                builder: ((context,
                                                                    wishliststate) {
                                                                  if (wishliststate
                                                                      is GetWishlistSuccess) {
                                                                    allWishlists
                                                                        .clear();

                                                                    for (int i =
                                                                            0;
                                                                        i < wishliststate.getWishlistModel.data!.wishList!.length;
                                                                        i++) {
                                                                      allWishlists.add(wishliststate
                                                                          .getWishlistModel
                                                                          .data!
                                                                          .wishList![i]);

                                                                      selectedValue ??= wishliststate
                                                                          .getWishlistModel
                                                                          .data!
                                                                          .wishList![
                                                                              0]
                                                                          .name;
                                                                    }
                                                                    return SizedBox(
                                                                      height: wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? 20.h
                                                                          : 15.h,
                                                                      child:
                                                                          Column(
                                                                        children: [
                                                                          wishliststate.getWishlistModel.data!.wishList!.isEmpty
                                                                              ? SizedBox(
                                                                                  width: 70.w,
                                                                                  child: TextField(
                                                                                    style: sans12light,
                                                                                    controller: createWishlistController,
                                                                                    onChanged: (value) {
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
                                                                                  hint: const Text('None'),
                                                                                  style: sans10light,
                                                                                  value: selectedValue != null && wishliststate.getWishlistModel.data!.wishList!.any((element) => element.name == selectedValue) ? selectedValue : allWishlists[0].name,
                                                                                  onChanged: _productsList[index].isWishlist!
                                                                                      ? null
                                                                                      : (newValue) {
                                                                                          setState(() {
                                                                                            selectedValue = newValue;
                                                                                            wishlistId = allWishlists.firstWhere((element) => element.name == newValue).idWishlist.toString();
                                                                                          });
                                                                                        },
                                                                                  items: allWishlists.map<DropdownMenuItem<String>>((s) {
                                                                                    return DropdownMenuItem<String>(
                                                                                      value: s.name,
                                                                                      child: Text(
                                                                                        s.name.toString(),
                                                                                        style: sans12light,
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
                                                                              ? BlocListener<WishlishtBloc, WishlistState>(
                                                                                  bloc: wishlishtBloc,
                                                                                  listener: (context, state) {},
                                                                                  child: InkWell(
                                                                                    onTap: () {
                                                                                      if (createWishlistController.text.length < 4) {
                                                                                      } else {
                                                                                        Navigator.of(context).pop();

                                                                                        FocusScope.of(context).requestFocus(FocusNode());

                                                                                        wishlishtBloc.add(CreateWishlist(createWishlistController.text));

                                                                                        setState(() {
                                                                                          createWishlistController.clear();
                                                                                        });
                                                                                      }
                                                                                    },
                                                                                    child: Container(
                                                                                      alignment: Alignment.center,
                                                                                      height: 5.h,
                                                                                      width: 100.w,
                                                                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(1.h), color: AppColors.kred),
                                                                                      child: Text(
                                                                                        "SAVE",
                                                                                        style: TextStyle(color: AppColors.kwhite, fontFamily: 'Calibri', fontSize: SizerUtil.deviceType == DeviceType.mobile ? 15.sp : 12.sp, fontWeight: FontWeight.bold),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                )
                                                                              : InkWell(
                                                                                  onTap: () {
                                                                                    if (wishlistId == "0") {
                                                                                      wishlistId = allWishlists[0].idWishlist!;
                                                                                    }
                                                                                    Map<String, String> map = {
                                                                                      'id_wishlist': wishlistId.toString(),
                                                                                      'id_product': _productsList[index].productId.toString(),
                                                                                      'id_customization': '0',
                                                                                      'quantity': '1'
                                                                                    };

                                                                                    log(map.toString());

                                                                                    wishlishtBloc.add(AddToWishList(map));
                                                                                    wishlishtBloc.add(AddToWishList(map));
                                                                                    productListingBloc.add(
                                                                                      GetProductListing(bodyMap, sortingOrder, '20', pageNumber),
                                                                                    );
                                                                                    _productsList.clear();

                                                                                    Navigator.of(context).pop();
                                                                                  },
                                                                                  child: const WishlistSaveButton(),
                                                                                ),
                                                                        ],
                                                                      ),
                                                                    );
                                                                  }

                                                                  return SizedBox(
                                                                    height:
                                                                        15.h,
                                                                    child: const Center(
                                                                        child:
                                                                            CircularProgressIndicator()),
                                                                  );
                                                                }),
                                                              );
                                                            }),
                                                          );
                                                        });
                                                  }
                                                },
                                                productOnTap: () {
                                                  setState(() {
                                                    _isOnSameScreen = false;
                                                  });
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            ProductDetailScreen(
                                                             
                                                                productID: _productsList[
                                                                        index]
                                                                    .productId
                                                                    .toString(),
                                                                body: {
                                                              'id_product':
                                                                  _productsList[
                                                                          index]
                                                                      .productId
                                                                      .toString(),
                                                              'id_customization':
                                                                  "0",
                                                            }),
                                                      )).then((_) {
                                                    setState(() {
                                                      _isOnSameScreen = true;
                                                    });
                                                  });
                                                },
                                                addtoCartOntap: () {
                                                  _debouncer.run(() {
                                                    if (sharedPreferencesService
                                                        .getString("cart_Id")
                                                        .isEmpty) {
                                                      _cartBloc
                                                          .add(AddToCartEvent(
                                                        {
                                                          'id_product':
                                                              _productsList[
                                                                      index]
                                                                  .productId
                                                                  .toString(),
                                                          'qty': '1',
                                                          'add': '1',
                                                        },
                                                      ));
                                                    } else {
                                                      //In case of token stored
                                                      _cartBloc
                                                          .add(UpdateCartEvent(
                                                        {
                                                          'id_product':
                                                              _productsList[
                                                                      index]
                                                                  .productId
                                                                  .toString(),
                                                          'qty': '1',
                                                          'update': '1',
                                                          'id_cart':
                                                              sharedPreferencesService
                                                                  .getString(
                                                                      "cart_Id"),
                                                          'id_customization':
                                                              "0"
                                                        },
                                                      ));
                                                    }
                                                  });
                                                },
                                              );
                                      }),
                                    ),
                                  ),
                          ),
                        ),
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
                      : const SizedBox()
                ],
              ),
            ),
          ),
        ),
      ),
    );
    // );
  }
}
