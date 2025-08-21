/* -------------------------------------------------------------------------- */
/* ---------------------- Create By Mubashir: March 2023 -------------------- */
/* -------------------- Last Modified By: Mubashir Nawaz -------------------- */
/* ----------------------------- Date: 07/05/2024 --------------------------- */
/* -------------------------------------------------------------------------- */
import 'dart:developer';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Bloc/Product%20Detail%20Bloc/product_detail_bloc.dart';
import 'package:ezkrt/Bloc/Wishlist%20Bloc/wishlish_bloc.dart';
import 'package:ezkrt/Models/get_wishlist_model.dart';
import 'package:ezkrt/Models/product_detail_model.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/Home%20Screen%20Widgets/product_widget.dart';
import 'package:ezkrt/view/Widgets/Registration/blue_rectangle_button2.dart';
import 'package:ezkrt/view/screens/seller_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:lottie/lottie.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Base/wishlist_api.dart';
import '../../Api Services/Api Header/api_header.dart';
import '../../Bloc/Cart Bloc/cart_bloc.dart';
import '../../Bloc/Order Bloc/order_bloc.dart';
import '../../Test Filesssss/search.dart';
import '../../Utils/app_images.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Product Detail Screen/product_detail_bottom_widget.dart';
import '../welcome_screen.dart';
import 'dynamic_product_list_screen.dart';
import 'photo_view.dart';
import 'select_delivery_location_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  static String screenName = 'ProductDetailScreen';

  ProductDetailScreen({
    super.key,
    required this.productID,
    required this.body,
    this.isBack = true,
  });
  final String productID;
  bool isBack;
  final Map<String, String> body;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  final controller = persistentTabControllerSingleton.controller;
  GetWishlistModel getWishlistModel = GetWishlistModel();
  bool _isExpanded = false;
  TextEditingController createWishlistController = TextEditingController();
  ProductDetailBloc productDetailBloc = ProductDetailBloc();
  CartBloc _cartBloc = CartBloc();
  // CartBloc refreshBloc = CartBloc();
  WishlishtBloc wishlishtBloc = WishlishtBloc();
  final ScrollController _scrollController = ScrollController();
  WishlistApi wishlistApi = WishlistApi();
  TabController? _tabController;
  int imageIndex = 0;
  bool isloading = false;
  String wishlistId = "0";
  String? selectedValue;
  bool _isCreatingWishlist = false;
  bool isLoading = false;
  final OrderBloc _orderBloc = OrderBloc();
  final FocusNode _focusNode = FocusNode();
  List<WishList> allWishlists = [];

  final int totalLength = 0;

  final int thresholdLength = 100;

  final bool shouldShowViewMore = false;

  Future<void> fetchWishlist() async {
    try {
      getWishlistModel = await wishlistApi.getWishList();
      for (int i = 0; i < getWishlistModel.data!.wishList!.length; i++) {
        allWishlists.add(getWishlistModel.data!.wishList![i]);
        // selectedValue = getWishlistModel.data!.wishList![0].name;
      }
    } catch (e) {
      log("error:$e");
    }
  }

  @override
  void initState() {
    _cartBloc = BlocProvider.of<CartBloc>(context);
    _tabController = TabController(length: 2, vsync: this);
    productDetailBloc.add(
      GetProductDetail(widget.productID, widget.body),
    );
    _cartBloc.add(
      GetCartEvent(sharedPreferencesService.getString('cart_Id'), context),
    );
    // refreshBloc.add(RefreshCartEvent());
    qtyController.text = '1';
    if (sharedPreferencesService.getString('loginToken').isNotEmpty) {
      fetchWishlist();
    }

    _focusNode.addListener(_onFocusChange);
    _scrollController.addListener(() {});
    super.initState();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && qtyController.text.isEmpty) {
      // Set the value to '1' when the field loses focus and is empty
      setState(() {
        qtyController.text = '1';
      });
    }
  }

  @override
  void dispose() {
    qtyController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  int currentIndex = 0;
  TextEditingController qtyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
      child: RefreshIndicator(
        displacement: 20.0,
        triggerMode: RefreshIndicatorTriggerMode.onEdge,
        // key: refreshIndicatorKey,
        onRefresh: () {
          return Future.delayed(const Duration(seconds: 1), () {
            // _tabController = TabController(length: 2, vsync: this);
            productDetailBloc.add(
              GetProductDetail(widget.productID, widget.body),
            );
            _cartBloc.add(
              GetCartEvent(
                  sharedPreferencesService.getString('cart_Id'), context),
            );
            // refreshBloc.add(RefreshCartEvent());
            qtyController.text = '1';
            if (sharedPreferencesService.getString('loginToken').isNotEmpty) {
              allWishlists.clear();
              fetchWishlist();
            }

            _focusNode.addListener(_onFocusChange);
          });
        },
        child: Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                BlocConsumer<ProductDetailBloc, ProductDetailState>(
                  listener: (context, productDetailState) {
                    if (productDetailState is ProductDetailLoading) {
                      setState(() {
                        isLoading = true;
                      });
                    } else if (productDetailState is ProductDetailSuccess ||
                        productDetailState is ProductDetailError ||
                        productDetailState is ProductDetailNotFound) {
                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                  buildWhen: (previous, current) {
                    if (current is ProductDetailSuccess ||
                        current is ProductDetailNotFound) {
                      currentIndex = 0;
                      return true;
                    } else {
                      return false;
                    }
                  },
                  bloc: productDetailBloc,
                  builder: (context, state) {
                    if (state is ProductDetailLoading ||
                        state is ProductDetailError) {
                      return const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Center(child: CircularProgressIndicator()),
                        ],
                      );
                    } else if (state is ProductDetailNotFound) {
                      return SizedBox(
                        height: 85.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                                child: Lottie.asset(
                                    'assets/iconsuo/productNotFound.json')),
                            SizedBox(
                              height: 4.h,
                            ),
                            Center(
                                child: Text(
                              "Product Not Found",
                              style: TextStyle(fontSize: 15.sp),
                            )),
                          ],
                        ),
                      );
                    } else if (state is ProductDetailSuccess) {
                      return Stack(
                        children: [
                          SingleChildScrollView(
                            controller: _scrollController,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    size3,

                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          size: 10.sp,
                                        ),
                                        SizedBox(
                                          width:
                                              Platform.isAndroid ? 55.w : 50.w,
                                          child: Text.rich(
                                            TextSpan(
                                                text: sharedPreferencesService
                                                        .getString(
                                                            'emirateName')
                                                        .isNotEmpty
                                                    ? 'Delivering to '
                                                    : "Select Delivery Location ",
                                                style: TextStyle(
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    fontFamily: 'Calibri',
                                                    fontSize: 10.sp,
                                                    color: AppColors.kgrey77),
                                                children: <InlineSpan>[
                                                  TextSpan(
                                                    text:
                                                        "${sharedPreferencesService.getString("emirateName")} ",
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color: AppColors.kblue,
                                                      fontFamily: 'Calibri',
                                                    ),
                                                    recognizer:
                                                        TapGestureRecognizer()
                                                          ..onTap = () {
                                                            nextScreen(context,
                                                                const SelectDeliveryLocationScreen());
                                                          },
                                                  ),
                                                ]),
                                          ),
                                        ),
                                        const Spacer(),
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const SelectDeliveryLocationScreen(),
                                              ),
                                            ).then((_) {
                                              productDetailBloc.add(
                                                  GetProductDetail(
                                                      widget.productID,
                                                      widget.body));
                                            });
                                            // nextScreen(
                                            //     context,
                                            //     SelectDeliveryLocationScreen(
                                            //         persistentController));
                                          },
                                          child: SizedBox(
                                            child: Text(
                                              sharedPreferencesService
                                                      .getString('emirateName')
                                                      .isNotEmpty
                                                  ? AppStrings().changeAddress
                                                  : 'Select',
                                              style: TextStyle(
                                                  fontFamily: 'Calibri',
                                                  fontSize: 10.sp,
                                                  color: AppColors.kblue,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    size1,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        widget.isBack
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
                                          width: widget.isBack ? 78.w : 90.w,
                                          height: 6.h,
                                          child: TextField(
                                            readOnly: true,
                                            controller: TextEditingController(),
                                            onTap: () {
                                              replaceScreen(
                                                context,
                                                const SmartSearchProductWidget(),
                                              );
                                            },
                                            // enabled: false,x
                                            scrollPadding: EdgeInsets.zero,
                                            cursorHeight: 3.h,

                                            focusNode: FocusNode(),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.only(
                                                  top: 1.h, left: 5.w),
                                              isDense: true,
                                              filled: true,
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide.none,
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(50.h),
                                                ),
                                              ),
                                              suffixIcon: Icon(
                                                Icons.search,
                                                size: 20.sp,
                                              ),
                                              hintText:
                                                  AppStrings().searchFindShop,
                                              hintStyle: sans10light,
                                              fillColor: AppColors.klightgrey,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    size2,
                                    state.productDetailModel.data!.product!
                                                .brandInfo!.name !=
                                            null
                                        ? InkWell(
                                            onTap: () {
                                              state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .brandInfo!
                                                          .apiUrl !=
                                                      null
                                                  ? pushScreen(context,
                                                      withNavBar: true,
                                                      screen:
                                                          DynamicProductListScreen(
                                                        fromHome: true,
                                                        page: 1,
                                                        idcategory: '',
                                                        method: state
                                                            .productDetailModel
                                                            .data!
                                                            .product!
                                                            .brandInfo!
                                                            .apiUrl
                                                            .toString(),
                                                      ),
                                                      settings: const RouteSettings(
                                                          name:
                                                              "DynamicProductListScreen"))
                                                  : null;
                                            },
                                            child: Text(
                                              "${state.productDetailModel.data!.product!.brandInfo!.name}",
                                              maxLines: 2,
                                              style: sans11.copyWith(
                                                  color: AppColors.kblue,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        : Container(),

                                    size1,
                                    Text(
                                      "${state.productDetailModel.data!.product!.name}",
                                      maxLines: 2,
                                      style: sans11,
                                    ),
                                    size2,
                                    Stack(
                                      children: [
                                        Row(
                                          key: const Key('sl'),
                                          children: [
                                            Flexible(
                                              child: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                    15.w, 0, 2.w, 0),
                                                child: SizedBox(
                                                  width: 60.w,
                                                  height: 30.h,
                                                  child: state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .images!
                                                          .isNotEmpty
                                                      ? CarouselSlider(
                                                          options:
                                                              CarouselOptions(
                                                            viewportFraction:
                                                                0.9,
                                                            autoPlay: false,
                                                            aspectRatio: 1.0,
                                                            enableInfiniteScroll:
                                                                true,
                                                            enlargeCenterPage:
                                                                true,
                                                            onPageChanged:
                                                                (index,
                                                                    reason) {
                                                              setState(() {
                                                                currentIndex =
                                                                    index % 4;
                                                              });
                                                            },
                                                          ),
                                                          items: [
                                                            for (int i = 0;
                                                                i <
                                                                    state
                                                                        .productDetailModel
                                                                        .data!
                                                                        .product!
                                                                        .images!
                                                                        .length;
                                                                i++)
                                                              InkWell(
                                                                onTap: () {
                                                                  pushScreen(
                                                                    context,
                                                                    withNavBar:
                                                                        false,
                                                                    screen:
                                                                        DetailPhotoView(
                                                                      images: state
                                                                          .productDetailModel
                                                                          .data!
                                                                          .product!
                                                                          .images!,
                                                                      currentIndex:
                                                                          currentIndex,
                                                                    ),
                                                                  );
                                                                  // pushScreen(
                                                                  //   context,
                                                                  //   withNavBar: false,
                                                                  //   screen:
                                                                  //       PhotoViewMessage(
                                                                  //     url: state
                                                                  //         .productDetailModel
                                                                  //         .data!
                                                                  //         .product!
                                                                  //         .images![i]
                                                                  //         .toString(),
                                                                  //   ),
                                                                  // );
                                                                },
                                                                child: Image
                                                                    .network(
                                                                  state
                                                                      .productDetailModel
                                                                      .data!
                                                                      .product!
                                                                      .images![
                                                                          i]
                                                                      .toString(),
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  width: 100.w,
                                                                  headers:
                                                                      ApiHeaders
                                                                          .apiHeaders,
                                                                  errorBuilder: (BuildContext
                                                                          context,
                                                                      Object
                                                                          exception,
                                                                      StackTrace?
                                                                          stackTrace) {
                                                                    return Image
                                                                        .asset(
                                                                      "assets/icons/no_photo_available.jpeg",
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                          ],
                                                        )
                                                      : Image.asset(
                                                          "assets/icons/no_photo_available.jpeg",
                                                        ),
                                                ),
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: AppColors.white,
                                                  ),
                                                  child: state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .isWishlist!
                                                      ? InkWell(
                                                          onTap: () {
                                                            if (kDebugMode) {
                                                              log("Favourite tap");
                                                            }
                                                            if (sharedPreferencesService
                                                                .getString(
                                                                    'loginToken')
                                                                .isNotEmpty) {
                                                              wishlishtBloc.add(
                                                                  GetWishList(
                                                                      productId:
                                                                          '${state.productDetailModel.data!.product!.id!}'));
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
                                                                        padding: EdgeInsets.fromLTRB(
                                                                            9.5.w,
                                                                            0,
                                                                            0,
                                                                            0),
                                                                        child:
                                                                            Text(
                                                                          AppStrings()
                                                                              .wishListDialogTitle,
                                                                          style:
                                                                              sans15.copyWith(color: AppColors.kgrey77),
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
                                                                              ((context, wishliststate) {
                                                                            if (wishliststate
                                                                                is GetWishlistSuccess) {
                                                                              return SizedBox(
                                                                                // height: 15.h,
                                                                                height: 20.h,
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

                                                                                                // wishlishBloc.add(CreateWishlist(controller.text));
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
                                                                                        // : const Text("data"),s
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
                                                                                                  isLoading = false;
                                                                                                });
                                                                                              },
                                                                                              child: const WishlistSaveButton(),
                                                                                            ),
                                                                                          )
                                                                                        : BlueRectangleButton2(
                                                                                            color: AppColors.kgreen,
                                                                                            title: 'Select',
                                                                                            ontap: () {
                                                                                              // wishlishtBloc.add(DeleteProductFromWishList({
                                                                                              //   'id_product': state.productDetailModel.data!.product!.id.toString(),
                                                                                              //   'id_product_attribute': state.productDetailModel.data!.product!.idProductAttribute.toString(),
                                                                                              //   'id_wishlist': wishliststate.getWishlistModel.data!.wishList![0].idWishlist.toString(),
                                                                                              // }));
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
                                                                                                                'id_product': state.productDetailModel.data!.product!.id.toString(),
                                                                                                                'id_product_attribute': state.productDetailModel.data!.product!.idProductAttribute.toString(),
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
                                                                                                              productDetailBloc.add(
                                                                                                                GetProductDetail(widget.productID, widget.body),
                                                                                                              );
                                                                                                              _cartBloc.add(
                                                                                                                GetCartEvent(sharedPreferencesService.getString('cart_Id'), context),
                                                                                                              );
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
                                                                              child: const Center(child: CircularProgressIndicator()),
                                                                            );
                                                                          }),
                                                                        );
                                                                      }),
                                                                    );
                                                                  });
                                                            }
                                                          },
                                                          child: Icon(
                                                            Icons.favorite,
                                                            color:
                                                                AppColors.kred,
                                                            size: 4.h,
                                                            fill: 1,
                                                            weight: 1,
                                                          ),
                                                        )
                                                      : InkWell(
                                                          onTap: () {
                                                            if (sharedPreferencesService
                                                                .getString(
                                                                    'loginToken')
                                                                .isNotEmpty) {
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
                                                                        padding: EdgeInsets.fromLTRB(
                                                                            9.5.w,
                                                                            0,
                                                                            0,
                                                                            0),
                                                                        child:
                                                                            Text(
                                                                          AppStrings()
                                                                              .wishListDialogTitle,
                                                                          style:
                                                                              sans15.copyWith(color: AppColors.kgrey77),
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
                                                                              ((context, wishliststate) {
                                                                            if (wishliststate
                                                                                is GetWishlistSuccess) {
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
                                                                                              onSubmitted: (value) {
                                                                                                FocusScope.of(context).requestFocus(FocusNode());

                                                                                                // wishlishBloc.add(CreateWishlist(controller.text));
                                                                                              },
                                                                                              onChanged: (value) {
                                                                                                setState(() {});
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
                                                                                            value: selectedValue != null && allWishlists.any((element) => element.name == selectedValue) ? selectedValue : allWishlists[0].name,
                                                                                            onChanged: (newValue) {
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
                                                                                                  createWishlistController.clear();
                                                                                                  setState(() {
                                                                                                    isLoading = false;
                                                                                                  });
                                                                                                }
                                                                                              },
                                                                                              child: const WishlistSaveButton(),
                                                                                            ),
                                                                                          )
                                                                                        : BlueRectangleButton2(
                                                                                            color: AppColors.kred,
                                                                                            title: 'Save',
                                                                                            ontap: () {
                                                                                              setState(() {
                                                                                                isLoading = false;
                                                                                              });
                                                                                              if (wishlistId == "0") {
                                                                                                wishlistId = allWishlists[0].idWishlist!;
                                                                                              }

                                                                                              Map<String, String> map = {
                                                                                                'id_wishlist': wishlistId.toString(),
                                                                                                'id_product': state.productDetailModel.data!.product!.id.toString(),
                                                                                                'id_customization': state.productDetailModel.data!.product!.idProductAttribute.toString(),
                                                                                                'quantity': '1'
                                                                                              };

                                                                                              for (int j = 0; j < state.productDetailModel.data!.product!.attributeKeys!.group!.entries.length; j++) {
                                                                                                map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] = state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).value.toString();
                                                                                              }

                                                                                              log(map.toString());

                                                                                              wishlishtBloc.add(AddToWishList(map));

                                                                                              Navigator.of(context).pop();
                                                                                            },
                                                                                          ),
                                                                                  ],
                                                                                ),
                                                                              );
                                                                            }

                                                                            return SizedBox(
                                                                              height: 15.h,
                                                                              child: const Center(child: CircularProgressIndicator()),
                                                                            );
                                                                          }),
                                                                        );
                                                                      }),
                                                                    );
                                                                  });
                                                            } else {
                                                              pushScreen(
                                                                  context,
                                                                  screen:
                                                                      const LoginHomeScreen(),
                                                                  withNavBar:
                                                                      false);
                                                              // setState(() {
                                                              // widget.controller
                                                              //     .jumpToTab(4);
                                                              // _cartBloc.add(GetCartEvent(
                                                              //     sharedPreferencesService
                                                              //         .getString(
                                                              //             'cart_Id'),
                                                              //     widget.controller,
                                                              //     context));
                                                              // });
                                                            }
                                                            log("This all wishlist$allWishlists");
                                                          },
                                                          child: Icon(
                                                            Icons
                                                                .favorite_outline_rounded,
                                                            size: 3.8.h,
                                                            weight: 1,
                                                            color: AppColors
                                                                .kgrey77,
                                                          ),
                                                        ),
                                                ),
                                                size1,
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      bottom: 15.h),
                                                  child: InkWell(
                                                    onTap: () {
                                                      Share.share(
                                                          '${state.productDetailModel.data!.product!.productUrl}',
                                                          subject: state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .name);
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        color: AppColors.white,
                                                      ),
                                                      child: Icon(
                                                        Icons.share_outlined,
                                                        size: 3.8.h,
                                                        weight: 1,
                                                        color:
                                                            AppColors.kgrey77,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        state.productDetailModel.data!.product!
                                                .onSale!
                                            ? Positioned(
                                                top: 3.h,
                                                child: Image.asset(
                                                  "assets/iconsuo/sale_tag.png",
                                                  height: 2.5.h,
                                                ),
                                              )
                                            : const SizedBox(),
                                      ],
                                    ),
                                    // : Image.asset(
                                    //     "assets/icons/no_photo_available.jpeg",
                                    //   ),
                                    size1,
                                    state.productDetailModel.data!.product!
                                            .images!.isNotEmpty
                                        ? Center(
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: DotsIndicator(
                                                  decorator: DotsDecorator(
                                                    activeColor:
                                                        AppColors.kblue,
                                                    color: AppColors.kgrey77
                                                        .withOpacity(0.3),
                                                  ),
                                                  axis: Axis.horizontal,
                                                  dotsCount: state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .images!
                                                              .length ==
                                                          1
                                                      ? 1
                                                      : state
                                                                  .productDetailModel
                                                                  .data!
                                                                  .product!
                                                                  .images!
                                                                  .length ==
                                                              2
                                                          ? 2
                                                          : state
                                                                      .productDetailModel
                                                                      .data!
                                                                      .product!
                                                                      .images!
                                                                      .length ==
                                                                  3
                                                              ? 3
                                                              : 4,
                                                  position: currentIndex),
                                            ),
                                          )
                                        : const SizedBox(),
                                    size1,
                                    state.productDetailModel.data!.product!
                                                .omaDiscount.productPrice !=
                                            null
                                        ? Column(
                                            // crossAxisAlignment:
                                            //     CrossAxisAlignment.start,
                                            // mainAxisAlignment:
                                            //     MainAxisAlignment.start,
                                            children: [
                                              Row(
                                                // crossAxisAlignment:
                                                //     CrossAxisAlignment.end,
                                                // mainAxisAlignment:
                                                //     MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    state
                                                        .productDetailModel
                                                        .data!
                                                        .product!
                                                        .omaDiscount
                                                        .productPrice
                                                        .toString(),
                                                    style: TextStyle(
                                                        fontSize:
                                                            Platform.isAndroid
                                                                ? 10.sp
                                                                : 8.sp,
                                                        color:
                                                            AppColors.kgrey77,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily: 'Calibri',
                                                        decoration:
                                                            TextDecoration
                                                                .lineThrough),
                                                    textHeightBehavior:
                                                        const TextHeightBehavior(
                                                            applyHeightToFirstAscent:
                                                                false,
                                                            applyHeightToLastDescent:
                                                                false),
                                                  ),
                                                  SizedBox(
                                                    width: 3.w,
                                                  ),
                                                  Text(
                                                    state
                                                        .productDetailModel
                                                        .data!
                                                        .product!
                                                        .omaDiscount
                                                        .discountPrice
                                                        .toString(),
                                                    style: TextStyle(
                                                      fontSize:
                                                          Platform.isAndroid
                                                              ? 12.sp
                                                              : 10.sp,
                                                      color: AppColors.kgrey77,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontFamily: 'Calibri',
                                                    ),
                                                    textHeightBehavior:
                                                        const TextHeightBehavior(
                                                            applyHeightToFirstAscent:
                                                                false,
                                                            applyHeightToLastDescent:
                                                                false),
                                                  ),
                                                  const Spacer(),
                                                  state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .deliveryInformation ==
                                                          ""
                                                      ? const SizedBox()
                                                      : Image.asset(
                                                          height: 2.h,
                                                          width: 4.w,
                                                          'assets/iconsuo/thunder_icon.png'),
                                                  SizedBox(
                                                    width: 1.w,
                                                  ),
                                                  state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .deliveryInformation ==
                                                          ""
                                                      ? const SizedBox()
                                                      : Text(
                                                          state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .deliveryInformation
                                                              .toString(),
                                                          style: Platform
                                                                  .isAndroid
                                                              ? sans10.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: AppColors
                                                                      .kyellow)
                                                              : sans8.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color: AppColors
                                                                      .kyellow),
                                                        ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text(
                                                    "${state.productDetailModel.data!.product!.omaDiscount.couponValue} OFF",
                                                    style: TextStyle(
                                                      fontSize:
                                                          Platform.isAndroid
                                                              ? 11.sp
                                                              : 10.sp,
                                                      color: AppColors.kgrey77,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontFamily: 'Calibri',
                                                    ),
                                                  ),
                                                  Text(
                                                    ' | ',
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color: AppColors.kgrey77,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontFamily: 'Calibri',
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 4,
                                                        vertical:
                                                            2), // Adjust padding as needed
                                                    decoration: BoxDecoration(
                                                      color: Color(
                                                        AppColors.getColorFromHex(
                                                            state
                                                                .productDetailModel
                                                                .data!
                                                                .product!
                                                                .omaDiscount
                                                                .bgColorCode
                                                                .toString()),
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              5), // Adjust the radius for roundness
                                                    ),
                                                    child: Text(
                                                      'Code: ${state.productDetailModel.data!.product!.omaDiscount.couponCode.toString()}',
                                                      style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: Color(
                                                          AppColors.getColorFromHex(
                                                              state
                                                                  .productDetailModel
                                                                  .data!
                                                                  .product!
                                                                  .omaDiscount
                                                                  .textColorCode
                                                                  .toString()),
                                                        ),
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily: 'Calibri',
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ],
                                          )
                                        : Row(
                                            children: [
                                              Container(
                                                child: Text(
                                                  state.productDetailModel.data!
                                                      .product!.price
                                                      .toString(),
                                                  style: sans11.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ),
                                              const Spacer(),
                                              state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .deliveryInformation ==
                                                      ""
                                                  ? const SizedBox()
                                                  : Image.asset(
                                                      height: 2.h,
                                                      width: 4.w,
                                                      'assets/iconsuo/thunder_icon.png'),
                                              SizedBox(
                                                width: 1.w,
                                              ),
                                              state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .deliveryInformation ==
                                                      ""
                                                  ? const SizedBox()
                                                  : Text(
                                                      state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .deliveryInformation
                                                          .toString(),
                                                      style: sans10.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: AppColors
                                                              .kyellow),
                                                    ),
                                            ],
                                          ),
                                    size1,

                                    Row(
                                      children: [
                                        !state.productDetailModel.data!.product!
                                                .hasDiscount!
                                            ? const SizedBox()
                                            : Text(
                                                state
                                                    .productDetailModel
                                                    .data!
                                                    .product!
                                                    .priceWithoutReduction
                                                    .toString(),
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors.kgrey77,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Calibri',
                                                    decoration: TextDecoration
                                                        .lineThrough),
                                              ),
                                        !state.productDetailModel.data!.product!
                                                .hasDiscount!
                                            ? const SizedBox()
                                            : const Spacer(),
                                        !state.productDetailModel.data!.product!
                                                .hasDiscount!
                                            ? const SizedBox()
                                            : Text(
                                                state
                                                            .productDetailModel
                                                            .data!
                                                            .product!
                                                            .specificPrices!
                                                            .reductionType
                                                            .toString() ==
                                                        "amount"
                                                    ? "AED ${state.productDetailModel.data!.product!.specificPrices!.reduction} OFF"
                                                    : "${state.productDetailModel.data!.product!.specificPrices!.reduction}% OFF",
                                                style: sans12light.copyWith(
                                                    color: AppColors.kred,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                        // const Spacer(),
                                      ],
                                    ),
                                    size1,
                                    state.productDetailModel.data!.product!
                                                .showAvailability ??
                                            false
                                        ? Container(
                                            child: Text(
                                              state.productDetailModel.data!
                                                  .product!.availabilityMessage
                                                  .toString(),
                                              style: sans11.copyWith(
                                                  color: int.parse(state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .quantity
                                                              .toString()) <
                                                          3
                                                      ? AppColors.kred
                                                      : AppColors.kgreen,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        : const SizedBox(),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        for (int i = 0;
                                            i <
                                                state
                                                    .productDetailModel
                                                    .data!
                                                    .product!
                                                    .attributes!
                                                    .length;
                                            i++)
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              size1,
                                              state
                                                      .productDetailModel
                                                      .data!
                                                      .product!
                                                      .attributes!
                                                      .isEmpty
                                                  ? const SizedBox()
                                                  : Text(
                                                      state
                                                          .productDetailModel
                                                          .data!
                                                          .product!
                                                          .attributes!
                                                          .cast()
                                                          .entries
                                                          .elementAt(i)
                                                          .key,
                                                      style: sans12.copyWith(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                              size1,
                                              Wrap(
                                                spacing: 2.w,
                                                runSpacing: 1.h,
                                                children: [
                                                  for (int j = 0;
                                                      j <
                                                          state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .attributes!
                                                              .entries
                                                              .elementAt(i)
                                                              .value
                                                              .length;
                                                      j++)
                                                    InkWell(
                                                      splashColor: AppColors
                                                          .kTransparent,
                                                      focusColor: AppColors
                                                          .kTransparent,
                                                      hoverColor: AppColors
                                                          .kTransparent,
                                                      onTap: () {
                                                        Map<String, String>
                                                            map = {
                                                          'id_product':
                                                              widget.productID,
                                                          'id_customization':
                                                              "0",
                                                        };
                                                        log("group[${state.productDetailModel.data!.product!.attributes!.entries.elementAt(i).value[j].entries.elementAt(1).value.toString()}]:${state.productDetailModel.data!.product!.attributes!.entries.elementAt(i).value[j].entries.elementAt(0).value.toString()}");

                                                        for (int j = 0;
                                                            j <
                                                                state
                                                                    .productDetailModel
                                                                    .data!
                                                                    .product!
                                                                    .attributeKeys!
                                                                    .group!
                                                                    .entries
                                                                    .length;
                                                            j++) {
                                                          map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] =
                                                              state
                                                                  .productDetailModel
                                                                  .data!
                                                                  .product!
                                                                  .attributeKeys!
                                                                  .group!
                                                                  .entries
                                                                  .elementAt(j)
                                                                  .value
                                                                  .toString();
                                                        }
                                                        log(map.toString());
                                                        map.update(
                                                          "group[${state.productDetailModel.data!.product!.attributes!.entries.elementAt(i).value[j].entries.elementAt(1).value.toString()}]",
                                                          (value) => state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .attributes!
                                                              .entries
                                                              .elementAt(i)
                                                              .value[j]
                                                              .entries
                                                              .elementAt(0)
                                                              .value
                                                              .toString(),
                                                        );
                                                        log(map.toString());

                                                        productDetailBloc.add(
                                                          GetProductDetail(
                                                              widget.productID,
                                                              map),
                                                        );
                                                      },
                                                      child: Chip(
                                                        side: BorderSide(
                                                          color: AppColors
                                                              .klightgrey,
                                                        ),
                                                        label: Text(
                                                          state
                                                              .productDetailModel
                                                              .data!
                                                              .product!
                                                              .attributes!
                                                              .entries
                                                              .elementAt(i)
                                                              .value[j]
                                                              .entries
                                                              .elementAt(2)
                                                              .value
                                                              .toString(),
                                                          style: sans12light,
                                                        ),
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        backgroundColor: state
                                                                .productDetailModel
                                                                .data!
                                                                .product!
                                                                .attributes!
                                                                .entries
                                                                .elementAt(i)
                                                                .value[j]
                                                                .entries
                                                                .elementAt(4)
                                                                .value
                                                            ? AppColors
                                                                .klightgrey
                                                            : AppColors.kwhite,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                    size1,
                                    HtmlWidget(
                                      '''
        ${state.productDetailModel.data!.reassuranceBlock.toString()}
        ''',

                                      onErrorBuilder:
                                          (context, element, error) => Text(
                                        '$element error: $error',
                                        style: sans12light,
                                      ),
                                      onLoadingBuilder: (context, element,
                                              loadingProgress) =>
                                          const Center(
                                              child:
                                                  CircularProgressIndicator()),

                                      renderMode: RenderMode.column,

                                      // set thegio default styling for text
                                      textStyle: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Calibri',
                                      ),
                                    ),
                                    size2,
                                    Text(
                                      AppStrings().enjoyExclusiveEzkrtBenefit,
                                      style: sans12.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.justify,
                                    ),
                                    size2,
                                    Material(
                                      shadowColor: AppColors.klightgrey,
                                      surfaceTintColor: AppColors.kTransparent,
                                      elevation: 2,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.klightgrey
                                              .withOpacity(0.7),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          children: [
                                            ListTile(
                                              leading: Image.asset(
                                                  "assets/icons/24.png",
                                                  height: 4.h, errorBuilder:
                                                      (BuildContext context,
                                                          Object exception,
                                                          StackTrace?
                                                              stackTrace) {
                                                return Image.asset(
                                                  "assets/icons/no_photo_available.jpeg",
                                                  height: 10.h,
                                                );
                                              }),
                                              title: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                    4.w, 0, 0, 0),
                                                child: Text(
                                                  "Free Delivery ",
                                                  style: sans12bold.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ),
                                              trailing: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                size: 12.sp,
                                              ),
                                            ),
                                            const Divider(),
                                            ListTile(
                                              leading: Image.asset(
                                                  "assets/icons/25.png",
                                                  height: 4.h, errorBuilder:
                                                      (BuildContext context,
                                                          Object exception,
                                                          StackTrace?
                                                              stackTrace) {
                                                return Image.asset(
                                                  "assets/icons/no_photo_available.jpeg",
                                                  height: 10.h,
                                                );
                                              }),
                                              title: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                    4.w, 0, 0, 0),
                                                child: Text(
                                                  "Cash on Delivery (COD)",
                                                  style: sans12bold.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ),
                                              trailing: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                size: 12.sp,
                                              ),
                                            ),
                                            const Divider(),
                                            ListTile(
                                              leading: Image.asset(
                                                  "assets/icons/26.png",
                                                  height: 4.h, errorBuilder:
                                                      (BuildContext context,
                                                          Object exception,
                                                          StackTrace?
                                                              stackTrace) {
                                                return Image.asset(
                                                  "assets/icons/no_photo_available.jpeg",
                                                  height: 10.h,
                                                );
                                              }),
                                              title: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                    4.w, 0, 0, 0),
                                                child: Text(
                                                  "Verified Products ",
                                                  style: sans12bold.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                              ),
                                              trailing: Icon(
                                                Icons.arrow_forward_ios,
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                size: 12.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    size2,
                                    Material(
                                      shadowColor: AppColors.klightgrey,
                                      surfaceTintColor: AppColors.kTransparent,
                                      elevation: 2,
                                      borderRadius: BorderRadius.circular(10),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.klightgrey
                                              .withOpacity(0.7),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: ListTile(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    SellerScreen(state
                                                        .productDetailModel
                                                        .data!
                                                        .product!
                                                        .sellerInfo!
                                                        .idSeller!),
                                              ),
                                            );
                                          },
                                          leading: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(5.h),

                                            child: Image.network(
                                              "${state.productDetailModel.data!.product!.sellerInfo!.shopImage}",
                                              height: 5.h,
                                              headers: ApiHeaders.apiHeaders,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return Image.asset(
                                                    height: 5.h,
                                                    Appimages.no_image);
                                              },
                                            ),

                                            // backgroundImage: NetworkImage(
                                            //   "${state.productDetailModel.data!.product!.sellerInfo!.shopImage}",

                                            // ),
                                          ),
                                          title: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Sold by ",
                                                style: sans12light,
                                              ),
                                              Flexible(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 1),
                                                  child: Text(
                                                    "${state.productDetailModel.data!.product!.sellerInfo!.shopName} ",
                                                    style: sans12bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    size2,
                                    TabBar(
                                      unselectedLabelColor: AppColors.kgrey77,
                                      labelColor: AppColors.kblue,
                                      labelStyle: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.bold),
                                      indicatorColor: AppColors.kblue,
                                      tabs: const [
                                        Tab(
                                          text: "OVERVIEW",
                                          // icon: Icon(Icons.people),
                                        ),
                                        Tab(
                                          text: "SPECIFICATIONS",
                                        ),
                                      ],
                                      controller: _tabController,
                                      indicatorSize: TabBarIndicatorSize.tab,
                                    ),
                                    size3,
                                    SizedBox(
                                      height: _isExpanded ? 30.h : 20.h,
                                      child: TabBarView(
                                        controller: _tabController,
                                        children: [
                                          SingleChildScrollView(
                                            physics: _isExpanded
                                                ? const AlwaysScrollableScrollPhysics()
                                                : const NeverScrollableScrollPhysics(),
                                            child: Column(
                                              children: [
                                                HtmlWidget('''

                                                    ${state.productDetailModel.data!.product!.description.toString()}
                                                     ''',
                                                    onErrorBuilder: (context,
                                                            element, error) =>
                                                        Text(
                                                          '$element error: $error',
                                                          style: sans12light,
                                                        ),
                                                    onLoadingBuilder: (context,
                                                            element,
                                                            loadingProgress) =>
                                                        const Center(
                                                            child:
                                                                CircularProgressIndicator()),
                                                    renderMode:
                                                        RenderMode.column,
                                                    textStyle: sans12light),
                                              ],
                                            ),
                                          ),
                                          SingleChildScrollView(
                                            physics: _isExpanded
                                                ? const AlwaysScrollableScrollPhysics()
                                                : const NeverScrollableScrollPhysics(),
                                            child: Column(
                                              children: [
                                                for (int i = 0;
                                                    i <
                                                        state
                                                            .productDetailModel
                                                            .data!
                                                            .product!
                                                            .features!
                                                            .length;
                                                    i++)
                                                  Table(
                                                    defaultVerticalAlignment:
                                                        TableCellVerticalAlignment
                                                            .middle,
                                                    children: [
                                                      TableRow(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: i.isEven
                                                              ? AppColors.kwhite
                                                              : AppColors
                                                                  .kprofileBackgroundColor,
                                                        ),
                                                        children: [
                                                          Container(
                                                            height: 5.h,
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                              state
                                                                  .productDetailModel
                                                                  .data!
                                                                  .product!
                                                                  .features![i]
                                                                  .name
                                                                  .toString(),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: sans11,
                                                            ),
                                                          ),
                                                          Text(
                                                            state
                                                                .productDetailModel
                                                                .data!
                                                                .product!
                                                                .features![i]
                                                                .value
                                                                .toString(),
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: sans11,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    size4,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: 90.w,
                                          child: Container(
                                            color: AppColors.klightgrey,
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                surfaceTintColor:
                                                    Colors.transparent,

                                                backgroundColor: Colors
                                                    .transparent, // Set background color to transparent
                                                elevation: 0, // No elevation
                                                shadowColor: Colors.transparent,
                                                // No shadow color
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(0),
                                                  // No border radius
                                                ),
                                              ),
                                              onPressed: (() {
                                                setState(() {
                                                  _isExpanded = !_isExpanded;
                                                });
                                              }),
                                              child: Text(
                                                _isExpanded
                                                    ? 'View Less'
                                                    : 'View More',
                                                style: sans12light.copyWith(
                                                  color: const Color.fromARGB(
                                                      255, 72, 135, 229),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    size3,
                                    state.productDetailModel.data!.product!
                                                .returnPolicy!.description ==
                                            null
                                        ? const SizedBox()
                                        : Text(
                                            "RETURN POLICY",
                                            style: sans12bold.copyWith(
                                                color: AppColors.kgrey77),
                                          ),
                                    state.productDetailModel.data!.product!
                                                .returnPolicy!.description ==
                                            null
                                        ? const SizedBox()
                                        : size2,
                                    state.productDetailModel.data!.product!
                                                .returnPolicy!.description ==
                                            null
                                        ? const SizedBox()
                                        : HtmlWidget(
                                            '''
        ${state.productDetailModel.data!.product!.returnPolicy!.description.toString()}
        ''',

                                            onErrorBuilder:
                                                (context, element, error) =>
                                                    Text(
                                              '$element error: $error',
                                              style: sans12light,
                                            ),
                                            onLoadingBuilder: (context, element,
                                                    loadingProgress) =>
                                                const CircularProgressIndicator(),

                                            renderMode: RenderMode.column,

                                            // set thegio default styling for text
                                            textStyle: TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'Calibri',
                                              color: AppColors.kgrey77,
                                            ),
                                          ),
                                    state.productDetailModel.data!.product!
                                                .returnPolicy!.description ==
                                            null
                                        ? const SizedBox()
                                        : size3,
                                    RelatedProductWidget(
                                      controller: controller,
                                      relatedProducts: state.productDetailModel
                                              .data!.relatedProducts!.isNotEmpty
                                          ? state.productDetailModel.data!
                                              .relatedProducts!
                                          : [],
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                  ]),
                            ),
                          ),
                          Positioned(
                              bottom: 0.01,
                              child: MultiBlocListener(
                                listeners: [
                                  BlocListener(
                                      key: const Key('a'),
                                      bloc: _cartBloc,
                                      listenWhen: (previous, current) {
                                        if (current != previous) {
                                          return true;
                                        } else {
                                          return false;
                                        }
                                      },
                                      listener: (context, cartState) {
                                        if (cartState is CartLoading) {
                                          setState(() {
                                            isLoading = true;
                                          });
                                        } else if (cartState
                                            is GetCartSuccess) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                        } else if (cartState
                                                is AddToCartSuccess &&
                                            ModalRoute.of(context)!.isCurrent) {
                                          if (cartState
                                                  .addToCartModel.message ==
                                              "Carrier updated successfully") {
                                            return;
                                          }
                                          setState(() {
                                            isLoading = false;
                                          });
                                          _cartBloc.add(GetCartEvent(
                                              sharedPreferencesService
                                                  .getString(''),
                                              context));
                                          showModalBottomSheet<void>(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return Container(
                                                    decoration: BoxDecoration(
                                                      color: AppColors.kwhite,
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(
                                                                5.h),
                                                        topRight:
                                                            Radius.circular(
                                                                5.h),
                                                      ),
                                                    ),
                                                    height: 37.h,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5.w),
                                                      child: Column(
                                                        children: [
                                                          size2,
                                                          ListTile(
                                                            leading:
                                                                CircleAvatar(
                                                                    backgroundColor:
                                                                        AppColors
                                                                            .kred,
                                                                    child: Icon(
                                                                      size: 3.h,
                                                                      Icons
                                                                          .done,
                                                                      color: AppColors
                                                                          .kwhite,
                                                                    )),
                                                            title: Text(
                                                              state.productDetailModel
                                                                          .data ==
                                                                      null
                                                                  ? " "
                                                                  : state
                                                                      .productDetailModel
                                                                      .data!
                                                                      .product!
                                                                      .name
                                                                      .toString(),
                                                              style:
                                                                  sans12light,
                                                              maxLines: 2,
                                                            ),
                                                            subtitle: Text(
                                                              "Added to cart",
                                                              style: sans12bold
                                                                  .copyWith(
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
                                                                      padding: EdgeInsets.only(
                                                                          left:
                                                                              5.w),
                                                                      child:
                                                                          Text(
                                                                        "Cart Total",
                                                                        style:
                                                                            sans12light,
                                                                      ),
                                                                    ),
                                                                    const Spacer(),
                                                                    Padding(
                                                                      padding: EdgeInsets.only(
                                                                          right:
                                                                              5.w),
                                                                      child:
                                                                          Text(
                                                                        cartState.addToCartModel.data ==
                                                                                null
                                                                            ? " "
                                                                            : "${cartState.addToCartModel.data!.cartDetails!.totalPrice}",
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
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                              },
                                                              child: Container(
                                                                height: 5.h,
                                                                width: 100.w,
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            5),
                                                                    border: Border.all(
                                                                        color: AppColors
                                                                            .kgrey77)),
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Text(
                                                                  "Continue Shopping",
                                                                  style:
                                                                      sans12light,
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
                                                                _cartBloc.add(GetCartEvent(
                                                                    sharedPreferencesService
                                                                        .getString(
                                                                            'cart_Id'),
                                                                    context));
                                                                setState(() {
                                                                  controller
                                                                      .jumpToTab(
                                                                          3);
                                                                });
                                                              },
                                                              child: Container(
                                                                height: 5.h,
                                                                width: 100.w,
                                                                decoration: BoxDecoration(
                                                                    color: AppColors
                                                                        .kEmailButtonBlue,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            5),
                                                                    border: Border.all(
                                                                        color: AppColors
                                                                            .kgrey77)),
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Text(
                                                                  "VIEW CART",
                                                                  style: sans12bold
                                                                      .copyWith(
                                                                          color:
                                                                              AppColors.kwhite),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          size1,
                                                        ],
                                                      ),
                                                    ));
                                              });
                                        }
                                        if (cartState is CartError) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                          if (cartState.error ==
                                              "The product is no longer available in this quantity.") {
                                            ShowSnackBar.showSnackBar(
                                                context, cartState.error);
                                          }
                                        } else if (cartState
                                                is UpdateCartSuccess &&
                                            ModalRoute.of(context)!.isCurrent) {
                                          if (cartState
                                                  .updateCartModel.message ==
                                              "Carrier updated successfully") {
                                            return;
                                          }

                                          setState(() {
                                            isLoading = false;
                                          });

                                          _cartBloc.add(GetCartEvent(
                                              sharedPreferencesService
                                                  .getString('cart_Id')
                                                  .toString(),
                                              context));
                                          // refreshBloc.add(RefreshCartEvent());

                                          showModalBottomSheet(
                                              useSafeArea: true,
                                              context: context,
                                              builder: (BuildContext context) {
                                                return Container(
                                                    decoration: BoxDecoration(
                                                      color: AppColors.kwhite,
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(
                                                                5.h),
                                                        topRight:
                                                            Radius.circular(
                                                                5.h),
                                                      ),
                                                    ),
                                                    height: Platform.isAndroid
                                                        ? 37.h
                                                        : 40.h,
                                                    child: Column(
                                                      children: [
                                                        size2,
                                                        Padding(
                                                          padding: padding5,
                                                          child: ListTile(
                                                            leading:
                                                                CircleAvatar(
                                                                    backgroundColor:
                                                                        AppColors
                                                                            .kred,
                                                                    child: Icon(
                                                                      size: 3.h,
                                                                      Icons
                                                                          .done,
                                                                      color: AppColors
                                                                          .kwhite,
                                                                    )),
                                                            title: Text(
                                                              state.productDetailModel
                                                                          .data ==
                                                                      null
                                                                  ? " "
                                                                  : state
                                                                      .productDetailModel
                                                                      .data!
                                                                      .product!
                                                                      .name
                                                                      .toString(),
                                                              style:
                                                                  sans12light,
                                                              maxLines: 2,
                                                            ),
                                                            subtitle: Text(
                                                              "Added to cart",
                                                              style: sans12bold
                                                                  .copyWith(
                                                                      color: AppColors
                                                                          .kred),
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
                                                                    padding: EdgeInsets.only(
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
                                                                    padding: EdgeInsets.only(
                                                                        right: 5
                                                                            .w),
                                                                    child: Text(
                                                                      cartState.updateCartModel.data!.cartDetails ==
                                                                              null
                                                                          ? " "
                                                                          : "${cartState.updateCartModel.data!.cartDetails!.totalPrice}",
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
                                                              Navigator.of(
                                                                      context)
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
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: AppColors
                                                                            .kgrey77
                                                                            .withOpacity(0.5),
                                                                      )),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Text(
                                                                  "Continue Shopping",
                                                                  style: sans12bold
                                                                      .copyWith(
                                                                          color:
                                                                              AppColors.kgrey77)),
                                                            ),
                                                          ),
                                                        ),
                                                        size1,
                                                        Padding(
                                                          padding: padding5,
                                                          child: InkWell(
                                                            onTap: () {
                                                              log("View Cart Pressed 1");
                                                              Navigator.of(
                                                                      context)
                                                                  .pop();
                                                              setState(() {
                                                                _cartBloc.add(GetCartEvent(
                                                                    sharedPreferencesService
                                                                        .getString(
                                                                            'cart_Id'),
                                                                    context));
                                                                controller
                                                                    .jumpToTab(
                                                                        3);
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
                                                                          .kEmailButtonBlue)),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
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
                                                    ));
                                              });
                                        } else if (cartState
                                            is UpdateCartError) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                          ShowSnackBar.showSnackBar(context,
                                              cartState.error.toString(),
                                              error: true);
                                        }
                                      }),
                                  BlocListener(
                                      bloc: wishlishtBloc,
                                      listener: (context, wishListstate) {
                                        if (wishListstate
                                            is AddToWishlistSuccess) {
                                          ShowSnackBar.showSnackBar(context,
                                              "Item Successfully added to Wishlist");
                                          setState(() {
                                            _isCreatingWishlist = false;
                                            isLoading = false;
                                          });
                                          productDetailBloc.add(
                                            GetProductDetail(
                                                widget.productID, widget.body),
                                          );
                                        } else if (wishListstate
                                            is WishlistLoading) {
                                          setState(() {
                                            _isCreatingWishlist = true;

                                            isLoading = true;
                                          });
                                        } else if (wishListstate
                                            is CreateWishlistSuccess) {
                                          ScaffoldMessenger.of(context)
                                              .clearSnackBars();
                                          ShowSnackBar.showSnackBar(context,
                                              'Successfully created a wishlist');
                                          setState(() {
                                            isLoading = true;
                                          });
                                          replaceScreen(
                                              context,
                                              ProductDetailScreen(
                                                productID: widget.productID,
                                                body: widget.body,
                                              ));
                                        } else {
                                          setState(() {
                                            _isCreatingWishlist = false;
                                            isLoading = false;
                                          });
                                        }
                                      })
                                ],
                                child: ProductDetailBottomWidget(
                                  focusNode: _focusNode,
                                  qtyController: qtyController,
                                  buyNowontap: () {
                                    var map = {
                                      'id_product': state
                                          .productDetailModel.data!.product!.id
                                          .toString(),
                                      'qty': qtyController.text,
                                      'id_cart': sharedPreferencesService
                                              .getString('cart_Id')
                                              .isEmpty
                                          ? ''
                                          : sharedPreferencesService
                                              .getString('cart_Id'),
                                    };
                                    for (int j = 0;
                                        j <
                                            state
                                                .productDetailModel
                                                .data!
                                                .product!
                                                .attributeKeys!
                                                .group!
                                                .entries
                                                .length;
                                        j++) {
                                      map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] =
                                          state
                                              .productDetailModel
                                              .data!
                                              .product!
                                              .attributeKeys!
                                              .group!
                                              .entries
                                              .elementAt(j)
                                              .value
                                              .toString();
                                    }
                                    log(map.toString());
                                    _orderBloc.add(BuyNowEvent(map));
                                  },
                                  addToCartontap: () {
                                    FocusScope.of(context).unfocus();

                                    if (isLoading == false) {
                                      setState(() {
                                        isLoading = true;
                                      });

                                      var map = {
                                        'id_product': state.productDetailModel
                                            .data!.product!.id
                                            .toString(),
                                        'id_customization': '0',
                                        'qty': qtyController.text,
                                        'add': '1',
                                      };

                                      if (sharedPreferencesService
                                          .getString("cart_Id")
                                          .isEmpty) {
                                        for (int j = 0;
                                            j <
                                                state
                                                    .productDetailModel
                                                    .data!
                                                    .product!
                                                    .attributeKeys!
                                                    .group!
                                                    .entries
                                                    .length;
                                            j++) {
                                          map["group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] =
                                              state
                                                  .productDetailModel
                                                  .data!
                                                  .product!
                                                  .attributeKeys!
                                                  .group!
                                                  .entries
                                                  .elementAt(j)
                                                  .value
                                                  .toString();
                                        }
                                        log(map.toString());
                                        _cartBloc.add(AddToCartEvent(map));
                                        setState(() {
                                          isLoading = false;
                                        });
                                      } else {
                                        var updateMap = {
                                          'id_product':
                                              '${state.productDetailModel.data!.product!.id}',
                                          'qty': qtyController.text,
                                          'update': '1',
                                          'id_cart': sharedPreferencesService
                                              .getString("cart_Id"),
                                          'id_customization': "0"
                                        };

                                        for (int j = 0;
                                            j <
                                                state
                                                    .productDetailModel
                                                    .data!
                                                    .product!
                                                    .attributeKeys!
                                                    .group!
                                                    .entries
                                                    .length;
                                            j++) {
                                          updateMap[
                                                  "group[${state.productDetailModel.data!.product!.attributeKeys!.group!.entries.elementAt(j).key.toString()}]"] =
                                              state
                                                  .productDetailModel
                                                  .data!
                                                  .product!
                                                  .attributeKeys!
                                                  .group!
                                                  .entries
                                                  .elementAt(j)
                                                  .value
                                                  .toString();
                                        }

                                        _cartBloc
                                            .add(UpdateCartEvent(updateMap));
                                      }
                                    }
                                  },
                                ),
                              )),
                        ],
                      );
                    }
                    return const Text("No State");
                  },
                ),
                BlocConsumer(
                    bloc: _orderBloc,
                    builder: ((context, state) {
                      return const Text('');
                    }),
                    listener: ((context, state) {
                      if (state is BuyNowLoading) {
                        setState(() {
                          isLoading = true;
                        });
                      } else if (state is BuyNowSuccess) {
                        setState(() {
                          isLoading = false;
                          Navigator.pop(context);
                          controller.jumpToTab(3);
                          _cartBloc.add(GetCartEvent(
                              state.buyNowModel.data!.cartDetails!.idCart
                                  .toString(),
                              context));
                        });
                      } else if (state is BuyNowFailure) {
                        ShowSnackBar.showSnackBar(
                            context, state.buyNowModel.message.toString(),
                            error: true);
                        setState(() {
                          isLoading = false;
                        });
                      }
                    })),
                isLoading
                    ? SizedBox(
                        height: 100.h,
                        width: 100.w,
                        child: const BlurryContainer(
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

  double _calculateTextHeight(textString) {
    final text = textString;
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: sans12light,
      ),
      maxLines: 5,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: MediaQuery.of(context).size.width);

    return textPainter.height;
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}

class WishlistSaveButton extends StatelessWidget {
  const WishlistSaveButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 5.h,
      width: 100.w,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(1.h), color: AppColors.kred),
      child: Text(
        "SAVE",
        style: TextStyle(
            color: AppColors.kwhite,
            fontFamily: 'Calibri',
            fontSize: SizerUtil.deviceType == DeviceType.mobile ? 15.sp : 12.sp,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}

class RelatedProductWidget extends StatefulWidget {
  final PersistentTabController controller;
  final List<RelatedProduct> relatedProducts;
  const RelatedProductWidget(
      {super.key, required this.relatedProducts, required this.controller});

  @override
  State<RelatedProductWidget> createState() => _RelatedProductWidgetState();
}

class _RelatedProductWidgetState extends State<RelatedProductWidget> {
  @override
  Widget build(BuildContext context) {
    return widget.relatedProducts.isNotEmpty
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              "YOU MAY ALSO LIKE THESE",
              style: sans12.copyWith(fontWeight: FontWeight.bold),
            ),
            size2,
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                for (int i = 0; i < widget.relatedProducts.length; i++)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 1.w),
                    child: ProductWidget(
                        omaDiscount: widget.relatedProducts[i].omaDiscount,
                        carouselSlider: SizedBox(
                          width: 35.w,
                          child: CarouselSlider(
                            options: CarouselOptions(
                              viewportFraction: 0.9,
                              autoPlay: false,
                              aspectRatio: 1.0,
                              enableInfiniteScroll: false,
                              enlargeCenterPage: true,
                              onPageChanged: (imgIndex, reason) {
                                setState(() {
                                  widget.relatedProducts[i].imageIndex =
                                      imgIndex % 4;
                                });
                              },
                            ),
                            items: [
                              for (int index = 0;
                                  index <
                                      widget.relatedProducts[i].images!.length;
                                  index++)
                                widget.relatedProducts[i].images!.isEmpty
                                    ? Image.asset(
                                        Appimages.no_image,
                                        width: 35.w,
                                      )
                                    : Image.network(
                                        widget.relatedProducts[i].images![index]
                                            .toString(),
                                        height: 17.h,
                                        width: 35.w,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Image.asset(
                                              Appimages.no_image);
                                        },
                                        // fit: BoxFit.contain,
                                        // height: 3.5.h,
                                        // width: 60.w,
                                      )
                            ],
                          ),
                        ),
                        dotsIndicator:
                            widget.relatedProducts[i].images!.length < 2
                                ? SizedBox(height: 1.2.h)
                                : Row(
                                    // crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      DotsIndicator(
                                          decorator: DotsDecorator(
                                            size: const Size.square(5),
                                            activeSize: const Size.square(5),
                                            spacing: const EdgeInsets.all(3.0),
                                            activeColor: AppColors.kblue,
                                            color: AppColors.kgrey77
                                                .withOpacity(0.3),
                                          ),
                                          dotsCount: widget.relatedProducts[i]
                                                      .images!.length <
                                                  4
                                              ? widget.relatedProducts[i]
                                                  .images!.length
                                              : 4,
                                          position: widget
                                              .relatedProducts[i].imageIndex),
                                    ],
                                  ),
                        ontap: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ProductDetailScreen(
                                        productID: widget
                                            .relatedProducts[i].idProduct
                                            .toString(),
                                        body: {
                                          'id_product': widget
                                              .relatedProducts[i].idProduct
                                              .toString(),
                                          'id_customization': "0",
                                        },
                                      ),
                                  settings: const RouteSettings(
                                      name: "ProductDetailScreen")));
                        },
                        title: widget.relatedProducts[i].name.toString(),
                        price: widget.relatedProducts[i].price.toString(),
                        discountType: "amount",
                        imageString: widget
                                .relatedProducts[i].images!.isNotEmpty
                            ? widget.relatedProducts[i].images![0].toString()
                            : "km",
                        discountPrice:
                            widget.relatedProducts[i].images!.isNotEmpty
                                ? widget.relatedProducts[i].price
                                : "",
                        hasDiscount: false,
                        dileveryMessage: widget
                            .relatedProducts[i].deliveryMessage
                            .toString(),
                        discount: ""),
                  )
              ]),
            )
          ])
        : const SizedBox();
  }
}
