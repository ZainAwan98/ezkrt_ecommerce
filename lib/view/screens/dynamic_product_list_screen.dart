/*
 * File: dynamic_product_list_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:26/04/2024.
 */

// Your Dart code goes here
import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/wishlist_api.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Listing/product_listing_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Smart%20Search/product_smart_search_bloc.dart';
import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Models/get_wishlist_model.dart';
import 'package:ezkrt/Models/product_listing_model.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/filters_main_screen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:ezkrt/view/welcome_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../Package Files/blurry_container.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/padding.dart';
import '../../Utils/snackbar.dart';
import '../Widgets/Product Detail Screen/search_bar_widget.dart';
import '../Widgets/Product discovery Widgets/search_product_grid_widget.dart';
import '../Widgets/Product discovery Widgets/search_product_list_widget.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class DynamicProductListScreen extends StatefulWidget {
  static String screenName = 'SearchProductScreen';

  final String idcategory;
  final int page;
  final bool fromHome;
  bool? isDeepLink;
  DynamicProductListScreen({
    super.key,
    required this.method,
    required this.idcategory,
    required this.fromHome,
    required this.page,
    this.isDeepLink,
  });
  final String method;

  @override
  State<DynamicProductListScreen> createState() =>
      __DynamicProductListScreenState();
}

class __DynamicProductListScreenState extends State<DynamicProductListScreen> {
  final controller = persistentTabControllerSingleton.controller;
  ProductListingBloc productListingBloc = ProductListingBloc();
  TextEditingController searchController = TextEditingController();
  bool listview = false;
  String? selectedValue;
  List<WishList> allWishlists = [];
  TextEditingController createWishlistController = TextEditingController();
  CartBloc _cartBloc = CartBloc();
  WishlishtBloc wishlishtBloc = WishlishtBloc();
  ProductSmartSearchBloc searchBloc = ProductSmartSearchBloc();
  bool isloading = false;
  int pageNumber = 1;
  int currentIndex = 0;
  String? newMethod;
  String wishlistId = "0";
  String sortOrder = '';
  final ScrollController _scrollController = ScrollController();
  final List<SearchResult> _productsList = [];
  int totalPages = 1;
  final bool _isAtBottom = false;
  bool _isLoading = false;
  GetWishlistModel getWishlistModel = GetWishlistModel();
  WishlistApi wishlistApi = WishlistApi();
  Map<String, String> _filtersBody = {};
  bool _isOnSameScreen = true;
  String _currentProductName = '';
  int? indexOfWishlistedItem;

  @override
  void dispose() {
    _scrollController.dispose();
    // cartBloc.close();
    super.dispose();
  }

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
    _scrollController.addListener(_scrollListener);
    if (sharedPreferencesService.getString('loginToken').isNotEmpty) {
      fetchWishlist();
    }
    widget.fromHome
        ? productListingBloc.add(GetRandomListing(
            '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
            const {}))
        : productListingBloc.add(
            GetRandomListing(
                "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                const {}),
          );
    // log("<><><>$baseUrl${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20");
    super.initState();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      pageNumber++;
      if (pageNumber <= totalPages) {
        widget.fromHome
            ? productListingBloc.add(
                GetPaginationData(
                    '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
                    _filtersBody),
              )
            : productListingBloc.add(GetPaginationData(
                "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                _filtersBody));
      }
    }
    //    else {
    //     setState(() {
    //       _isAtBottom = false;
    //     });
    //   }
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
                        child:
                            BlocConsumer<ProductListingBloc,
                                    ProductListingState>(
                                listener: (context, state) {
                                  if (state is ProductListingLoading) {
                                    setState(() {
                                      _isLoading = true;
                                    });
                                  } else if (state is RandomListingSuccess) {
                                    setState(() {
                                      _isLoading = false;
                                    });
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
                                        _productsList.add(state
                                            .productListingModel
                                            .data!
                                            .searchResult![i]);
                                      }
                                    } else {}
                                  } else if (state is ProductListingError) {
                                    setState(() {
                                      _isLoading = false;
                                    });
                                  }
                                },
                                bloc: productListingBloc,
                                buildWhen: (previous, current) {
                                  return current is RandomListingSuccess;
                                },
                                builder: (context, state) {
                                  if (state is RandomListingSuccess) {
                                    totalPages = state.productListingModel.data!
                                        .paginationParams!.pagesCount!;
                                  }

                                  return SingleChildScrollView(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    child: Flex(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        direction: Axis.vertical,
                                        children: [
                                          SearchBarWidget(
                                            controller: searchController,
                                          ),
                                          size1,
                                          if (state is RandomListingSuccess)
                                            Row(
                                              children: [
                                                Text(
                                                  "There are ${state.productListingModel.data!.paginationParams!.totalItems} Products",
                                                  style: Platform.isIOS
                                                      ? sans8.copyWith(
                                                          color:
                                                              AppColors.kgrey77,
                                                        )
                                                      : sans9.copyWith(
                                                          color:
                                                              AppColors.kgrey77,
                                                        ),
                                                ),
                                                const Spacer(),
                                                InkWell(
                                                  onTap: () {
                                                    showModalBottomSheet(
                                                        backgroundColor:
                                                            AppColors
                                                                .klightgrey,
                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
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
                                                                    child:
                                                                        ListTile(
                                                                      title:
                                                                          Text(
                                                                        "Sort",
                                                                        style: sans12bold.copyWith(
                                                                            fontSize:
                                                                                18.sp),
                                                                      ),
                                                                      trailing:
                                                                          InkWell(
                                                                        onTap:
                                                                            () {
                                                                          Navigator.of(context)
                                                                              .pop();
                                                                        },
                                                                        child:
                                                                            Icon(
                                                                          size:
                                                                              3.h,
                                                                          Icons
                                                                              .close,
                                                                          color:
                                                                              AppColors.kgrey77,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  const Divider(),
                                                                  for (int i =
                                                                          0;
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
                                                                            setState(() {
                                                                              pageNumber = 1;
                                                                              _productsList.clear();
                                                                              sortOrder = state.productListingModel.data!.sortings![i].urlParameter.toString();
                                                                            });
                                                                            widget.fromHome
                                                                                ? productListingBloc.add(GetRandomListing('${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20', _filtersBody))
                                                                                : productListingBloc.add(GetRandomListing("product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder", _filtersBody));

                                                                            Navigator.pop(context);
                                                                          }),
                                                                      onTap:
                                                                          () {
                                                                        setState(
                                                                            () {
                                                                          _productsList
                                                                              .clear();
                                                                          pageNumber =
                                                                              1;
                                                                          sortOrder = state
                                                                              .productListingModel
                                                                              .data!
                                                                              .sortings![i]
                                                                              .urlParameter
                                                                              .toString();
                                                                        });
                                                                        _productsList
                                                                            .clear();
                                                                        productListingBloc.add(GetRandomListing(
                                                                            widget.fromHome
                                                                                ? "${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20"
                                                                                : "product-list&page=${widget.page}&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                                                                            _filtersBody));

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
                                                            color: AppColors
                                                                .kgrey77),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                size1,
                                                Padding(
                                                  padding: Platform.isIOS
                                                      ? EdgeInsets.symmetric(
                                                          horizontal: 1.w)
                                                      : const EdgeInsets.all(0),
                                                  child: InkWell(
                                                    onTap: () {
                                                      pushScreen(
                                                        context,
                                                        withNavBar: false,
                                                        screen:
                                                            FiltersMainScreen(
                                                          method: widget
                                                                  .fromHome
                                                              ? "${widget.method}&page=1&order=$sortOrder&resultsPerPage=20"
                                                              : "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                                                          filters: state
                                                              .productListingModel
                                                              .data!
                                                              .filterBy!,
                                                        ),
                                                      ).then((val) {
                                                        if (val == null) {
                                                        } else {
                                                          _filtersBody = val
                                                              as Map<String,
                                                                  String>;
                                                          pageNumber = 1;
                                                          _productsList.clear();
                                                          //                                                widget.fromHome
                                                          // ?
                                                          //                                               productListingBloc.add(
                                                          //                                                   GetRandomListing(
                                                          //                                                       '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
                                                          //                                                       val));

                                                          widget.fromHome
                                                              ? productListingBloc.add(
                                                                  GetRandomListing(
                                                                      '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
                                                                      val))
                                                              : productListingBloc
                                                                  .add(
                                                                  GetRandomListing(
                                                                      "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                                                                      val),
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
                                                              color: AppColors
                                                                  .kgrey77),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Platform.isIOS
                                                    ? const SizedBox()
                                                    : size1,
                                                Padding(
                                                  padding: Platform.isIOS
                                                      ? EdgeInsets.symmetric(
                                                          horizontal: 1.w)
                                                      : const EdgeInsets.all(
                                                          0.0),
                                                  child: InkWell(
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
                                                                color: AppColors
                                                                    .kgrey77,
                                                                size: 3.h,
                                                              ),
                                                        size1,
                                                        Text(
                                                          "View",
                                                          style: sans10.copyWith(
                                                              color: AppColors
                                                                  .kgrey77),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          size1,
                                        ]),
                                  );
                                }),
                      ),
                      size2,

                      /* -------------------------------------------------------------------------- */
                      /*                               ///Products Here                               */
                      /* -------------------------------------------------------------------------- */
                      Expanded(
                        child: NotificationListener<ScrollNotification>(
                          onNotification: (scrollNotification) {
                            if (scrollNotification is ScrollEndNotification
                                //  &&
                                //     _isAtBottom
                                ) {}
                            return true;
                          },
                          child: MultiBlocListener(
                            listeners: [
                              BlocListener<CartBloc, CartState>(
                                bloc: _cartBloc,
                                listenWhen: (previous, current) {
                                  if (current != previous &&
                                      _isOnSameScreen &&
                                      controller.index != 3) {
                                    return true;
                                  } else {
                                    return false;
                                  }
                                },
                                listener: (context, addState) {
                                  if (addState is AddToCartSuccess &&
                                      ModalRoute.of(context)!.isCurrent &&
                                      _isOnSameScreen) {
                                    setState(() {
                                      _isLoading = false;
                                    });

                                    showModalBottomSheet(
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
                                              height: Platform.isAndroid
                                                  ? 37.h
                                                  : 40.h,
                                              child: Column(
                                                children: [
                                                  size2,
                                                  ListTile(
                                                    leading: CircleAvatar(
                                                        backgroundColor:
                                                            AppColors.kred,
                                                        child: Icon(
                                                          size: 3.h,
                                                          Icons.done,
                                                          color:
                                                              AppColors.kwhite,
                                                        )),
                                                    title: Text(
                                                      _currentProductName == ''
                                                          ? " "
                                                          : _currentProductName,
                                                      style: sans12light,
                                                      maxLines: 2,
                                                    ),
                                                    subtitle: Text(
                                                      "Added to cart",
                                                      style:
                                                          sans12bold.copyWith(
                                                              color: AppColors
                                                                  .kred),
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
                                                        Navigator.pop(context);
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
                                                                border:
                                                                    Border.all(
                                                                  color: AppColors
                                                                      .kgrey77,
                                                                )),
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
                                                          Navigator.pop(
                                                              context);
                                                          _cartBloc.add(GetCartEvent(
                                                              sharedPreferencesService
                                                                  .getString(
                                                                      'cart_Id'),
                                                      
                                                              context));
                                                          controller
                                                              .jumpToTab(3);
                                                        });
                                                      },
                                                      child: Container(
                                                        height: 6.h,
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
                                  } else if (addState is CartError) {
                                    setState(() {
                                      _isLoading = false;
                                    });
                                    if (addState.error ==
                                        "The product is no longer available in this quantity.") {
                                      ShowSnackBar.showSnackBar(
                                          context, addState.error);
                                    }
                                  } else if (addState is UpdateCartSuccess &&
                                      ModalRoute.of(context)!.isCurrent &&
                                      sharedPreferencesService
                                              .getString('canTrigger') ==
                                          'true') {
                                    setState(() {
                                      _isLoading = false;
                                      sharedPreferencesService.setString(
                                          'canTrigger', 'false');
                                    });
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
                                                topRight: Radius.circular(5.h),
                                              ),
                                            ),
                                            height: Platform.isAndroid
                                                ? 37.h
                                                : 40.h,
                                            child: Column(
                                              children: [
                                                size2,
                                                ListTile(
                                                  leading: CircleAvatar(
                                                      backgroundColor:
                                                          AppColors.kred,
                                                      child: Icon(
                                                        size: 3.h,
                                                        Icons.done,
                                                        color: AppColors.kwhite,
                                                      )),
                                                  title: Text(
                                                    _currentProductName == ''
                                                        ? " "
                                                        : _currentProductName,
                                                    style: sans12light,
                                                    maxLines: 2,
                                                  ),
                                                  subtitle: Text(
                                                    "Added to cart",
                                                    style: sans12bold.copyWith(
                                                        color: AppColors.kred),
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
                                                            padding:
                                                                EdgeInsets.only(
                                                                    left: 5.w),
                                                            child: Text(
                                                              "Cart Total",
                                                              style:
                                                                  sans12light,
                                                            ),
                                                          ),
                                                          const Spacer(),
                                                          Padding(
                                                            padding:
                                                                EdgeInsets.only(
                                                                    right: 5.w),
                                                            child: Text(
                                                              addState
                                                                          .updateCartModel
                                                                          .data!
                                                                          .cartDetails ==
                                                                      null
                                                                  ? "0"
                                                                  : "${addState.updateCartModel.data!.cartDetails!.totalPrice}",
                                                              style: sans12bold,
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
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      height: 5.h,
                                                      width: 100.w,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                            5,
                                                          ),
                                                          border: Border.all(
                                                            color: AppColors
                                                                .kgrey77,
                                                          )),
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
                                                        Navigator.pop(context);
                                                        _cartBloc.add(
                                                          GetCartEvent(
                                                              sharedPreferencesService
                                                                  .getString(
                                                                      'cart_Id'),
                                                  
                                                              context),
                                                        );
                                                        controller.jumpToTab(3);
                                                      });
                                                    },
                                                    child: Container(
                                                      height: 6.h,
                                                      width: 100.w,
                                                      decoration: BoxDecoration(
                                                          color: AppColors
                                                              .kEmailButtonBlue,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .kgrey77)),
                                                      alignment:
                                                          Alignment.center,
                                                      child: Text(
                                                        "VIEW CART",
                                                        style:
                                                            sans12bold.copyWith(
                                                                color: AppColors
                                                                    .kwhite),
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        });
                                  }
                                },
                              ),
                              BlocListener(
                                bloc: wishlishtBloc,
                                listener: (context, wishListstate) {
                                  if (wishListstate is AddToWishlistSuccess) {
                                    ShowSnackBar.showSnackBar(context,
                                        "Item successfully added to wishlist");
                                    setState(() {
                                      _productsList.clear();
                                      widget.fromHome
                                          ? productListingBloc.add(GetRandomListing(
                                              '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
                                              const {}))
                                          : productListingBloc.add(
                                              GetRandomListing(
                                                  "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                                                  const {}),
                                            );
                                    });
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
                                    wishlishtBloc.add(GetWishList());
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
                            child: RefreshIndicator(
                              displacement: 2.0,
                              triggerMode: RefreshIndicatorTriggerMode.onEdge,
                              onRefresh: () {
                                if (kDebugMode) {
                                  log("this is refresh message");
                                }
                                return Future.delayed(
                                    const Duration(milliseconds: 1), () {
                                  if (sharedPreferencesService
                                      .getString('loginToken')
                                      .isNotEmpty) {
                                    allWishlists.clear();
                                    fetchWishlist();
                                  }
                                  pageNumber = 1;
                                  widget.fromHome
                                      ? productListingBloc.add(GetRandomListing(
                                          '${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20',
                                          const {}))
                                      : productListingBloc.add(
                                          GetRandomListing(
                                              "product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder",
                                              const {}),
                                        );
                                  _productsList.clear();
                                });
                              },
                              child: GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: listview ? 1 : 2,
                                    childAspectRatio: listview ? 2.2 : 0.62,
                                    mainAxisSpacing: 0,
                                  ),
                                  controller: _scrollController,
                                  shrinkWrap: true,
                                  itemCount: _productsList.length,
                                  itemBuilder: ((context, index) {
                                    return listview
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Stack(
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
                                                                  (imgindex,
                                                                      reason) {
                                                                setState(() {
                                                                  _productsList[
                                                                              index]
                                                                          .imageIndex =
                                                                      imgindex %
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
                                                                  // fit: BoxFit
                                                                  //     .contain,
                                                                  // height: 3.5.h,
                                                                  // width: 15.w,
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
                                                                      builder: (context) =>
                                                                          ProductDetailScreen(
                                                                            
                                                                              productID: _productsList[index]
                                                                                  .productId
                                                                                  .toString(),
                                                                              body: {
                                                                                'id_product': _productsList[index].productId.toString(),
                                                                                'id_customization': "0",
                                                                              }),
                                                                      settings:
                                                                          const RouteSettings(
                                                                              name: "ProductDetailScreen")))
                                                              .then((_) {
                                                            setState(() {
                                                              _isOnSameScreen =
                                                                  true;
                                                            });
                                                          });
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
                                                        discountprice:
                                                            _productsList[index]
                                                                .discountedPrice
                                                                .toString(),
                                                        deliveryMessage:
                                                            _productsList[index]
                                                                .deliveryMessage!
                                                                .toString(),
                                                        hasdiscount:
                                                            _productsList[index]
                                                                    .hasDiscount ??
                                                                false,
                                                        addToCartOnTap: () {
                                                          if (_isLoading ==
                                                              false) {
                                                            setState(() {
                                                              _isLoading = true;
                                                            });
                                                            _currentProductName =
                                                                _productsList[
                                                                        index]
                                                                    .name
                                                                    .toString();
                                                            sharedPreferencesService
                                                                .setString(
                                                                    'canTrigger',
                                                                    'true');
                                                            if (sharedPreferencesService
                                                                .getString(
                                                                    "cart_Id")
                                                                .isEmpty) {
                                                              _cartBloc.add(
                                                                  AddToCartEvent(
                                                                {
                                                                  'id_product': _productsList[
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
                                                                  'id_product': _productsList[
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
                                                          }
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
                                                                                                            widget.fromHome
                                                                                                                ? productListingBloc.add(GetRandomListing('${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20', const {}))
                                                                                                                : productListingBloc.add(
                                                                                                                    GetRandomListing("product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder", const {}),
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
                                                        favoriteOnTap: () {
                                                          if (sharedPreferencesService
                                                              .getString(
                                                                  'loginToken')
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
                                                                        'Select Your Wishlist',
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
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                mainAxisAlignment: MainAxisAlignment.center,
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
                                                                                          listener: (context, state) {
                                                                                            // TODO: implement listener
                                                                                          },
                                                                                          child: BlueRectangleButton2(
                                                                                            ontap: () {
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
                                                                                            color: AppColors.kred,
                                                                                            title: 'Save',
                                                                                          ))
                                                                                      : Padding(
                                                                                          padding: EdgeInsets.only(left: 1.w),
                                                                                          child: BlueRectangleButton2(
                                                                                            title: 'Save',
                                                                                            ontap: () {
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

                                                                                              Navigator.of(context).pop();
                                                                                            },
                                                                                            color: AppColors.kred,
                                                                                          ),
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
                                              ),
                                              if (_productsList.isEmpty)
                                                SizedBox(
                                                  height: 50.h,
                                                  child: Center(
                                                    child: Text(
                                                        "Sorry No item Found ",
                                                        style: sans12light),
                                                  ),
                                                ),
                                            ],
                                          )
                                        : SearchProductGridWidget(
                                            omaDiscount: _productsList[index]
                                                .omaDiscount,
                                            onsale: _productsList[index].onSale,
                                            caroselSlider: Center(
                                              child: CarouselSlider(
                                                options: CarouselOptions(
                                                  viewportFraction: 1,
                                                  autoPlay: false,
                                                  aspectRatio: 1.4,
                                                  enableInfiniteScroll: false,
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
                                                          _productsList[index]
                                                              .allImageUrls!
                                                              .length;
                                                      k++)
                                                    Image.network(
                                                      _productsList[index]
                                                          .allImageUrls![k]
                                                          .toString(),
                                                      errorBuilder: (context,
                                                          error, stackTrace) {
                                                        return Image.asset(
                                                            Appimages.no_image);
                                                      },
                                                      fit: BoxFit.contain,
                                                    )
                                                ],
                                              ),
                                            ),
                                            dotsIndicator: _productsList[index]
                                                        .allImageUrls!
                                                        .length <
                                                    2
                                                ? const SizedBox()
                                                : DotsIndicator(
                                                    decorator: DotsDecorator(
                                                      size:
                                                          const Size.square(5),
                                                      activeSize:
                                                          const Size.square(5),
                                                      spacing:
                                                          const EdgeInsets.all(
                                                              3.0),
                                                      activeColor:
                                                          AppColors.kblue,
                                                      color: AppColors.kgrey77
                                                          .withOpacity(0.3),
                                                    ),
                                                    axis: Axis.horizontal,
                                                    dotsCount: _productsList[
                                                                    index]
                                                                .allImageUrls!
                                                                .length >
                                                            4
                                                        ? 4
                                                        : _productsList[index]
                                                            .allImageUrls!
                                                            .length,
                                                    position:
                                                        _productsList[index]
                                                            .imageIndex),
                                            isWishlist: _productsList[index]
                                                .isWishlist!,
                                            border: index % 2 == 0
                                                ? Border(
                                                    right: BorderSide(
                                                        width: 0.2,
                                                        color: AppColors.kgrey77
                                                            .withOpacity(
                                                                0.3)), // Left border
                                                    bottom: BorderSide(
                                                        width: 0.2,
                                                        color: AppColors.kgrey77
                                                            .withOpacity(
                                                                0.3)), // Bottom border
                                                  )
                                                : Border(
                                                    left: BorderSide(
                                                      width: 0.2,
                                                      color: AppColors.kgrey77
                                                          .withOpacity(0.3),
                                                    ), // Left border
                                                    bottom: BorderSide(
                                                      width: 0.2,
                                                      color: AppColors.kgrey77
                                                          .withOpacity(0.3),
                                                    ), // Bottom border
                                                  ),
                                            imageString: _productsList[index]
                                                .coverImageUrl
                                                .toString(),
                                            hasdiscount: _productsList[index]
                                                    .hasDiscount ??
                                                false,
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
                                            discount: _productsList[index]
                                                .discountedPrice
                                                .toString(),
                                            discountType: _productsList[index]
                                                    .specificPrices!
                                                    .reductionType ??
                                                "",
                                            deliveryMessage:
                                                _productsList[index]
                                                    .deliveryMessage
                                                    .toString(),
                                            shareOnTap: () {
                                              Share.share(_productsList[index]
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
                                                            AppColors.kwhite,
                                                        surfaceTintColor:
                                                            AppColors.kwhite,
                                                        title: Padding(
                                                          padding: EdgeInsets
                                                              .fromLTRB(9.5.w,
                                                                  0, 0, 0),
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
                                                            bloc: wishlishtBloc,
                                                            builder: ((context,
                                                                wishliststate) {
                                                              if (wishliststate
                                                                  is GetWishlistSuccess) {
                                                                return SizedBox(
                                                                  // height: 15.h,
                                                                  height: wishliststate
                                                                          .getWishlistModel
                                                                          .data!
                                                                          .wishList!
                                                                          .isEmpty
                                                                      ? 20.h
                                                                      : 15.h,

                                                                  child: Column(
                                                                    children: [
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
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
                                                                          : DropdownButton<
                                                                              String>(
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
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? BlocListener<
                                                                              WishlishtBloc,
                                                                              WishlistState>(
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
                                                                                                widget.fromHome
                                                                                                    ? productListingBloc.add(GetRandomListing('${widget.method}&page=$pageNumber&order=$sortOrder&resultsPerPage=20', const {}))
                                                                                                    : productListingBloc.add(
                                                                                                        GetRandomListing("product-list&page=$pageNumber&resultsPerPage=20&id_category=${widget.idcategory}&order=$sortOrder", const {}),
                                                                                                      );
                                                                                                // productDetailBloc.add(
                                                                                                //   GetProductDetail(widget.productID, widget.body),
                                                                                                // );
                                                                                                // _cartBloc.add(
                                                                                                //   GetCartEvent(sharedPreferencesService.getString('cart_Id'), widget.controller, context),
                                                                                                // );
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
                                                                height: 15.h,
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
                                                pushScreen(context,
                                                    screen:
                                                        const LoginHomeScreen(),
                                                    withNavBar: false);
                                                _cartBloc.add(GetCartEvent(
                                                    sharedPreferencesService
                                                        .getString('cart_Id'),
                                          
                                                    context));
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
                                                            AppColors.kwhite,
                                                        surfaceTintColor:
                                                            AppColors.kwhite,
                                                        title: Padding(
                                                          padding: EdgeInsets
                                                              .fromLTRB(9.5.w,
                                                                  0, 0, 0),
                                                          child: Text(
                                                            'Select Your Wishlist',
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
                                                            bloc: wishlishtBloc,
                                                            builder: ((context,
                                                                wishliststate) {
                                                              if (wishliststate
                                                                  is GetWishlistSuccess) {
                                                                allWishlists
                                                                    .clear();

                                                                for (int i = 0;
                                                                    i <
                                                                        wishliststate
                                                                            .getWishlistModel
                                                                            .data!
                                                                            .wishList!
                                                                            .length;
                                                                    i++) {
                                                                  allWishlists.add(
                                                                      wishliststate
                                                                          .getWishlistModel
                                                                          .data!
                                                                          .wishList![i]);

                                                                  selectedValue ??=
                                                                      wishliststate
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
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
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
                                                                          : DropdownButton<
                                                                              String>(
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
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? SizedBox(
                                                                              height: 1.h,
                                                                            )
                                                                          : const SizedBox(),
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? const Text(
                                                                              "Wishlist Name must be atleast 4 characters long",
                                                                            )
                                                                          : const SizedBox(),
                                                                      size2,
                                                                      wishliststate
                                                                              .getWishlistModel
                                                                              .data!
                                                                              .wishList!
                                                                              .isEmpty
                                                                          ? BlocListener<WishlishtBloc, WishlistState>(
                                                                              bloc: wishlishtBloc,
                                                                              listener: (context, state) {
                                                                                // TODO: implement listener
                                                                              },
                                                                              child: BlueRectangleButton2(
                                                                                ontap: () {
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
                                                                                color: AppColors.kred,
                                                                                title: 'Save',
                                                                              ))
                                                                          : Padding(
                                                                              padding: EdgeInsets.only(left: 1.w),
                                                                              child: BlueRectangleButton2(
                                                                                title: 'Save',
                                                                                ontap: () {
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

                                                                                  Navigator.of(context).pop();
                                                                                },
                                                                                color: AppColors.kred,
                                                                              ),
                                                                            ),
                                                                    ],
                                                                  ),
                                                                );
                                                              }

                                                              return SizedBox(
                                                                height: 15.h,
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
                                                            productID:
                                                                _productsList[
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
                                                    settings: const RouteSettings(
                                                        name:
                                                            "ProductDetailScreen")),
                                              ).then((_) {
                                                setState(() {
                                                  _isOnSameScreen = true;
                                                });
                                              });
                                            },
                                            addtoCartOntap: () {
                                              if (_isLoading == false) {
                                                setState(() {
                                                  _isLoading = true;
                                                  _currentProductName =
                                                      _productsList[index]
                                                          .name
                                                          .toString();
                                                  sharedPreferencesService
                                                      .setString(
                                                          'canTrigger', 'true');
                                                });
                                                if (sharedPreferencesService
                                                    .getString("cart_Id")
                                                    .isEmpty) {
                                                  _cartBloc.add(AddToCartEvent(
                                                    {
                                                      'id_product':
                                                          _productsList[index]
                                                              .productId
                                                              .toString(),
                                                      'qty': '1',
                                                      'add': '1',
                                                    },
                                                  ));
                                                } else {
                                                  //In case of token stored
                                                  _cartBloc.add(UpdateCartEvent(
                                                    {
                                                      'id_product':
                                                          _productsList[index]
                                                              .productId
                                                              .toString(),
                                                      'qty': '1',
                                                      'update': '1',
                                                      'id_cart':
                                                          sharedPreferencesService
                                                              .getString(
                                                                  "cart_Id"),
                                                      'id_customization': "0"
                                                    },
                                                  ));
                                                }
                                              }
                                            },
                                          );
                                  })),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_productsList.isEmpty && _isLoading == false)
                    widget.isDeepLink != null && widget.isDeepLink == true
                        ? const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(),
                                ],
                              ),
                            ],
                          )
                        : Positioned(
                            bottom: 37.h,
                            left: 27.w,
                            child: Text(
                              'No Products Found',
                              style: sans12light,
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
                      : const SizedBox(),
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
