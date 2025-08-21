/*
 * File: seller_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
*/

// Your Dart code goes here

import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/Api%20Response/home_page_call.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Bloc/Seller%20Bloc/seller_bloc.dart';
import 'package:ezkrt/Bloc/Seller%20Bloc/seller_event.dart';
import 'package:ezkrt/Bloc/Seller%20Bloc/seller_state.dart';
import 'package:ezkrt/Models/seller_product_list.dart';
import 'package:ezkrt/Test%20Filesssss/search.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/Home%20Screen%20Widgets/category_name_row_widget.dart';
import 'package:ezkrt/view/Widgets/Home%20Screen%20Widgets/product_widget.dart';
import 'package:ezkrt/view/Widgets/Home%20Screen%20Widgets/top_bar_widget.dart';
import 'package:ezkrt/view/screens/dynamic_product_list_screen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:ezkrt/view/screens/select_delivery_location_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/controller_singelton.dart';

class SellerScreen extends StatefulWidget {
  String idSeller;
  SellerScreen(this.idSeller, {super.key});

  @override
  State<SellerScreen> createState() => _SellerScreenState();
}

class _SellerScreenState extends State<SellerScreen> {
  final controller = persistentTabControllerSingleton.controller;
  SellerBloc sellerBloc = SellerBloc();
  SellerProductListModel _sellerProductListModel = SellerProductListModel();
  bool productsLoading = false;
  @override
  void initState() {
    super.initState();
    getSellerProductData(
        'seller-product-list', '&id_seller=${widget.idSeller}');
    sellerBloc.add(
      GetSellerEvent(idSeller: widget.idSeller, method: 'seller-profile'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // size5,
            const HomePageTopbarWidget(),
            size1,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on,
                    size: 15.sp,
                  ),
                  sharedPreferencesService.getString('emirateName').isNotEmpty
                      ? SizedBox(
                          width: 50.w,
                          child: Text.rich(
                            TextSpan(
                              text: 'Delivering to',
                              style: TextStyle(
                                  fontSize: 10.sp, color: AppColors.kgrey77),
                              children: <InlineSpan>[
                                TextSpan(
                                  text:
                                      " ${sharedPreferencesService.getString("emirateName")} ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10.sp,
                                      color: AppColors.kblue),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {},
                                ),
                              ],
                            ),
                          ),
                        )
                      : Text(
                          'Select Delivery Location',
                          style: sans12light.copyWith(color: AppColors.kgrey77),
                        ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      pushScreen(context,
                              screen: const SelectDeliveryLocationScreen())
                          .then((_) {
                        sellerBloc.add(
                          GetSellerEvent(
                              idSeller: '&id_seller=${widget.idSeller}',
                              method: '&seller-product-list'),
                        );
                      });
                    },
                    child: Text(
                      sharedPreferencesService
                              .getString('emirateName')
                              .isNotEmpty
                          ? AppStrings().changeAddress
                          : 'Select',
                      style: sans10.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.kblue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            size1,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: SizedBox(
                width: 99.w,
                height: 6.h,
                child: TextField(
                  style: sans12light,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SmartSearchProductWidget(),
                        settings:
                            const RouteSettings(name: "ProductDetailScreen"),
                      ),
                    );
                  },
                  cursorHeight: 3.h,
                  scrollPadding: EdgeInsets.zero,
                  readOnly: true,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(top: 1.h, left: 5.w),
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
                    hintText: AppStrings().searchFindShop,
                    hintStyle: sans10light.copyWith(
                        color: AppColors.kgrey77.withOpacity(0.5)),
                    fillColor: AppColors.klightgrey,
                  ),
                ),
              ),
            ),
            size2,
            BlocConsumer<SellerBloc, SellerState>(
              bloc: sellerBloc,
              listener: (context, state) {
                // TODO: implement listener
              },
              buildWhen: (previous, current) {
                return previous != current ? true : false;
                // previous != current ?
                // return false : ;
                // }
              },
              builder: (context, state) {
                if (state is SellerLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is SellerSuccess) {
                  return state.sellerModel.data != null
                      ? Column(
                          children: [
                            Padding(
                              padding: padding5,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: AppColors.kTransparent,
                                    radius: 25.sp,
                                    backgroundImage: state.sellerModel.data!
                                            .profileImage!.isNotEmpty
                                        ? NetworkImage(
                                            state.sellerModel.data!
                                                .profileImage!,
                                          ) as ImageProvider
                                        : const AssetImage(
                                            'assets/icons/no_photo_available.jpeg'),
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.sellerModel.data!.shopName!,
                                        style: sans12bold.copyWith(
                                            color: AppColors.lightBlue),
                                      ),
                                      size1,
                                      Row(
                                        children: [
                                          Text(
                                            AppStrings()
                                                .thisStoreHasBeenActiveSince,
                                            style: sans9.copyWith(
                                              color: AppColors.kgrey77,
                                            ),
                                          ),
                                          Text(
                                            DateFormat('dd-MM-yyyy').format(
                                              DateTime.parse(
                                                state.sellerModel.data!.dateAdd
                                                    .toString(),
                                              ),
                                            ),
                                            style: sans9.copyWith(
                                                color: AppColors.kgrey77,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                      size1,
                                      InkWell(
                                        onTap: () {
                                          Share.share(
                                              '${state.sellerModel.data!.shopLink}');
                                        },
                                        child: Icon(
                                          Icons.share_outlined,
                                          size: 15.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            size2,
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: SizedBox(
                                height: 18.h,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: InkWell(
                                    splashColor: AppColors.kTransparent,
                                    child: CachedNetworkImage(
                                      fit: BoxFit.fill,
                                      httpHeaders: ApiHeaders.apiHeaders,
                                      imageUrl: state
                                          .sellerModel.data!.profileBanner
                                          .toString(),
                                      width: 100.w,
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                        "assets/icons/no_photo_available.jpeg",
                                        height: 9.h,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            size1,
                            CategoriesNameRow(
                              name: "Products By Seller",
                              viewAll:
                                  state.sellerModel.data!.viewAll.toString(),
                              viewAllontap: () {
                                pushScreen(context,
                                    withNavBar: true,
                                    screen: DynamicProductListScreen(
                                        method: state.sellerModel.data!.viewAll
                                            .toString(),
                                        idcategory: '',
                                        fromHome: true,
                                        page: 1));
                              },
                            ),
                            _sellerProductListModel.data != null
                                ? SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 5.w),
                                      child: Row(
                                        children: [
                                          for (int i = 0;
                                              i <=
                                                  _sellerProductListModel
                                                          .data!
                                                          .searchResult!
                                                          .length -
                                                      1;
                                              i++)
                                            _sellerProductListModel
                                                        .data!
                                                        .searchResult![i]
                                                        .active ==
                                                    '1'
                                                ? ProductWidget(
                                                    omaDiscount:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .omaDiscount!,
                                                    carouselSlider: SizedBox(
                                                      height: 17.h,
                                                      child: CarouselSlider(
                                                        options:
                                                            CarouselOptions(
                                                          viewportFraction: 0.9,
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
                                                              _sellerProductListModel
                                                                      .data!
                                                                      .searchResult![
                                                                          i]
                                                                      .imageIndex =
                                                                  imgindex % 4;
                                                            });
                                                          },
                                                        ),
                                                        items: [
                                                          for (int k = 0;
                                                              k <
                                                                  _sellerProductListModel
                                                                      .data!
                                                                      .searchResult![
                                                                          i]
                                                                      .allImageUrls!
                                                                      .length;
                                                              k++)
                                                            Image.network(
                                                              _sellerProductListModel
                                                                  .data!
                                                                  .searchResult![
                                                                      i]
                                                                  .allImageUrls![
                                                                      k]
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
                                                    dotsIndicator:
                                                        _sellerProductListModel
                                                                    .data!
                                                                    .searchResult![
                                                                        i]
                                                                    .allImageUrls!
                                                                    .length <
                                                                2
                                                            ? const SizedBox()
                                                            : Row(
                                                                children: [
                                                                  SizedBox(
                                                                    width: 11.w,
                                                                  ),
                                                                  DotsIndicator(
                                                                      decorator:
                                                                          DotsDecorator(
                                                                        size: const Size
                                                                            .square(
                                                                            5),
                                                                        activeSize: const Size
                                                                            .square(
                                                                            5),
                                                                        spacing: const EdgeInsets
                                                                            .all(
                                                                            3.0),
                                                                        activeColor:
                                                                            AppColors.kblue,
                                                                        color: AppColors
                                                                            .kgrey77
                                                                            .withOpacity(0.3),
                                                                      ),
                                                                      axis: Axis
                                                                          .horizontal,
                                                                      dotsCount: _sellerProductListModel.data!.searchResult![i].allImageUrls!.length >
                                                                              4
                                                                          ? 4
                                                                          : _sellerProductListModel
                                                                              .data!
                                                                              .searchResult![
                                                                                  i]
                                                                              .allImageUrls!
                                                                              .length,
                                                                      position: _sellerProductListModel
                                                                          .data!
                                                                          .searchResult![
                                                                              i]
                                                                          .imageIndex),
                                                                ],
                                                              ),
                                                    discount:
                                                        _sellerProductListModel
                                                                .data!
                                                                .searchResult![
                                                                    i]
                                                                .specificPrices!
                                                                .reduction ??
                                                            "",
                                                    discountPrice:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .price,
                                                    imageString:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .coverImageUrl,
                                                    hasDiscount:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .hasDiscount!,
                                                    title:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .name,
                                                    price:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .discountedPrice,
                                                    discountType:
                                                        _sellerProductListModel
                                                                .data!
                                                                .searchResult![
                                                                    i]
                                                                .specificPrices!
                                                                .reductionType ??
                                                            "",
                                                    dileveryMessage:
                                                        _sellerProductListModel
                                                            .data!
                                                            .searchResult![i]
                                                            .deliveryMessage,
                                                    ontap: () {
                                                      pushScreen(
                                                        context,
                                                        screen: ProductDetailScreen(
                                                            productID:
                                                                _sellerProductListModel
                                                                    .data!
                                                                    .searchResult![
                                                                        i]
                                                                    .productId
                                                                    .toString(),
                                                            body: {
                                                              'id_product':
                                                                  _sellerProductListModel
                                                                      .data!
                                                                      .searchResult![
                                                                          i]
                                                                      .productId
                                                                      .toString(),
                                                              'id_customization':
                                                                  "0",
                                                            }),
                                                        withNavBar: true,
                                                      );
                                                    },
                                                  )
                                                : const SizedBox(),
                                        ],
                                      ),
                                    ),
                                  )
                                : !productsLoading
                                    ? Container(
                                        child:
                                            const CircularProgressIndicator(),
                                      )
                                    : const SizedBox(),
                          ],
                        )
                      : const Center(
                          child: Text('No Seller Data Found'),
                        );
                } else if (state is SellerError) {
                  return const Center(child: Text('Some error Occured!'));
                }
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            ),
          ],
        ),
      ),
    ));
  }

  Future<SellerProductListModel> getSellerProductData(
      String apiUrlSlug, String idSeller) async {
    try {
      productsLoading = false;
      var response = await http.post(
          Uri.parse(
              '$baseUrl$apiUrlSlug&page=1&resultsPerPage=20&order=product.position.desc$idSeller'),
          headers: {
            'Installation-Id':
                sharedPreferencesService.getString('installationId'),
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          });
      setState(() {
        _sellerProductListModel = SellerProductListModel.fromJson(
          returnResponseJson(response),
        );
        productsLoading = true;
      });
    } catch (e) {
      log("Seller Product list Error: $e");
      rethrow;
    }
    return _sellerProductListModel;
  }
}
