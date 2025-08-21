/*
 * File: home_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/product_listing_api.dart';
import 'package:ezkrt/Bloc/Daily%20Deals/daily_deals_bloc.dart';
import 'package:ezkrt/Bloc/Home%20Screen%20Bloc/home_screen_bloc_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/dynamic_navigation_screen.dart';
import 'package:ezkrt/view/screens/vouchers_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/api_urls.dart';
import '../../Test Filesssss/search.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/controller_singelton.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Home Page Sections/home_page_product_section.dart';
import '../Widgets/Home Screen Widgets/brands_widget.dart';
import '../Widgets/Home Screen Widgets/carousel_slider_widget.dart';
import '../Widgets/Home Screen Widgets/category_name_row_widget.dart';
import '../Widgets/Home Screen Widgets/catogories_list_widget.dart';
import '../Widgets/Home Screen Widgets/deals_chip_widget.dart';
import '../Widgets/Home Screen Widgets/social_screen_widget.dart';
import '../Widgets/Home Screen Widgets/top_bar_widget.dart';
import '../Widgets/Home Screen Widgets/vouchers_home_widget.dart';
import 'dynamic_product_list_screen.dart';
import 'product_detail_screen.dart';
import 'select_delivery_location_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = persistentTabControllerSingleton.controller;
  HomeScreenBloc homeScreenBloc = HomeScreenBloc();
  DailyDealsBloc dailyDealsBloc = DailyDealsBloc();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  ProductListingApi productListingApi = ProductListingApi();
  final double _firstChunkHeight = 150.h;
  bool _showScrollToTopButton = false;

  List navigationPages = [
    "product-list",
    "layout",
    "vouchers",
    "product-detail",
  ];

  navigationFuntion(String url) {
    if (url.contains(navigationPages[0])) {
      pushScreen(context,
          withNavBar: true,
          screen: DynamicProductListScreen(
            fromHome: true,
            method: url,
            page: 1,
            idcategory: '',
          ));
    } else if (url.contains(navigationPages[1])) {
      pushScreen(context,
          withNavBar: true,
          screen: DynamicLayoutScreen(
            layOut: url,
          ));
    } else if (url.contains(navigationPages[2])) {
      pushScreen(
        context,
        screen: VouchersScreen(),
        withNavBar: true,
      );
    } else if (url.contains(navigationPages[3])) {
      var a = url.split('&').last.split('=').last;
      pushScreen(
        context,
        screen: ProductDetailScreen(
          productID: a,
          body: const {},
        ),
        withNavBar: true,
      );
    }
  }

  @override
  void initState() {
    _showScrollToTopButton = false;
    homeScreenBloc
        .add(HomeScreenFetchDataEvent(dynamicHomePageEndpoint.toString()));
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _firstChunkHeight &&
          _showScrollToTopButton == false) {
        setState(() {
          _showScrollToTopButton = true;
        });
      } else if (_scrollController.position.pixels < _firstChunkHeight &&
          _showScrollToTopButton == true) {
        setState(() {
          _showScrollToTopButton = false;
        });
      }
      if (_scrollController.position.pixels >= _firstChunkHeight) {}
    });
    // final newVersion = NewVersionPlus(
    //   iOSId: '6477569040',
    //   androidId: 'com.ezkrt.ae.b2c',
    //   androidPlayStoreCountry: "es_ES",
    //   androidHtmlReleaseNotes: true, //support country code
    // );
    // NewVersionUpdateWidget().advancedStatusCheck(newVersion, context);

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        return Future.delayed(const Duration(seconds: 1), () {
          _showScrollToTopButton = false;
          homeScreenBloc.add(
              HomeScreenFetchDataEvent(dynamicHomePageEndpoint.toString()));
        });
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
            child: BlocBuilder<HomeScreenBloc, HomeScreenState>(
              // buildWhen: (previous, current) {
              //   // return current != previous ? true : false;
              //   return current is HomeScreenBlocSuccess ? true : false;
              // },
              bloc: homeScreenBloc,
              builder: (context, state) {
                if (state is HomeScreenBlocLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is HomeScreenBlocSuccess) {
                  return CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      SliverStickyHeader(
                        header: const Column(
                          children: [
                            HomePageTopbarWidget(),
                          ],
                        ),
                      ),
                      SliverStickyHeader(
                        header: Container(
                          width: 100,
                          color: AppColors.kwhite,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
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
                                    sharedPreferencesService
                                            .getString('emirateName')
                                            .isNotEmpty
                                        ? SizedBox(
                                            width: 50.w,
                                            child: Text.rich(
                                              TextSpan(
                                                text: AppStrings().deliveringTo,
                                                style: TextStyle(
                                                    fontSize: 10.sp,
                                                    color: AppColors.kgrey77),
                                                children: <InlineSpan>[
                                                  TextSpan(
                                                    text:
                                                        " ${sharedPreferencesService.getString("emirateName")} ",
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 10.sp,
                                                        color: AppColors.kblue),
                                                    recognizer:
                                                        TapGestureRecognizer()
                                                          ..onTap = () {},
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        : Text(
                                            AppStrings().selectDeliveryLocation,
                                            style: sans12light.copyWith(
                                                color: AppColors.kgrey77),
                                          ),
                                    const Spacer(),
                                    InkWell(
                                      onTap: () {
                                        pushScreen(context,
                                                screen:
                                                    const SelectDeliveryLocationScreen())
                                            .then((_) {
                                          homeScreenBloc.add(
                                              HomeScreenFetchDataEvent(
                                                  homeScreenEdpoint
                                                      .toString()));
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
                                          builder: (context) =>
                                              const SmartSearchProductWidget(),
                                          settings: const RouteSettings(
                                              name: "ProductDetailScreen"),
                                        ),
                                      );
                                    },
                                    cursorHeight: 3.h,
                                    scrollPadding: EdgeInsets.zero,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      contentPadding:
                                          EdgeInsets.only(top: 1.h, left: 5.w),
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
                                          color: AppColors.kgrey77
                                              .withOpacity(0.5)),
                                      fillColor: AppColors.klightgrey,
                                    ),
                                  ),
                                ),
                              ),
                              size2,
                            ],
                          ),
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            children: [
                              /* -------------------------------------------------------------------------- */
                              /*                                 Content Here                                 */
                              /* -------------------------------------------------------------------------- */

                              ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  addAutomaticKeepAlives: false,
                                  itemCount: state.homePageModel.data!.length,
                                  itemBuilder: (context, index) {
                                    if (!state
                                        .homePageModel.data![index].isActive!) {
                                      return const SizedBox();
                                    } else if (state
                                        .homePageModel.data![index].isCms) {
                                      if (state.homePageModel.data![index]
                                          .isCarousel) {
                                        if (state.homePageModel.data![index]
                                                .cmsBlock!.cmsType ==
                                            "text") {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            child: DealsChipWidget(
                                              tags: state.homePageModel
                                                  .data![index].cmsBlock,
                                            ),
                                          );
                                        } else if (state
                                                .homePageModel
                                                .data![index]
                                                .cmsBlock
                                                ?.isFullScreenContent ==
                                            true) {
                                          return Column(
                                            children: [
                                              CategoriesNameRow(
                                                viewAllontap: () {
                                                  navigationFuntion(
                                                    state.homePageModel
                                                        .data![index].viewAll
                                                        .toString(),
                                                  );
                                                },
                                                name: state.homePageModel
                                                    .data![index].title
                                                    .toString(),
                                                viewAll: state.homePageModel
                                                    .data![index].viewAll
                                                    .toString(),
                                              ),
                                              size1,
                                              CarouselSliderWidget(
                                                cmsBlock: state.homePageModel
                                                    .data![index].cmsBlock!,
                                                height: 25.h,
                                              ),
                                            ],
                                          );
                                        } else {
                                          if (state.homePageModel.data![index]
                                                  .viewAll ==
                                              "categories") {
                                            return CategoriesList(
                                              categories: state
                                                  .homePageModel.data![index],
                                            );
                                          } else {
                                            return Column(
                                              children: [
                                                CategoriesNameRow(
                                                  viewAllontap: () {
                                                    navigationFuntion(state
                                                        .homePageModel
                                                        .data![index]
                                                        .viewAll
                                                        .toString());
                                                  },
                                                  name: state.homePageModel
                                                      .data![index].title
                                                      .toString(),
                                                  viewAll: state.homePageModel
                                                      .data![index].viewAll
                                                      .toString(),
                                                ),
                                                size1,
                                                SizedBox(
                                                  height:
                                                      SizerUtil.deviceType ==
                                                              DeviceType.mobile
                                                          ? 15.h
                                                          : 22.h,
                                                  child: GridView.builder(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 5.w),
                                                      shrinkWrap: true,
                                                      scrollDirection: Axis
                                                          .horizontal,
                                                      gridDelegate:
                                                          SliverGridDelegateWithFixedCrossAxisCount(
                                                              crossAxisCount: 1,
                                                              childAspectRatio:
                                                                  1,
                                                              crossAxisSpacing:
                                                                  4.w,
                                                              mainAxisSpacing:
                                                                  1.h),
                                                      itemCount: state
                                                          .homePageModel
                                                          .data![index]
                                                          .cmsBlock!
                                                          .list!
                                                          .length,
                                                      itemBuilder:
                                                          (context, nindex) {
                                                        return ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                          child: InkWell(
                                                            onTap: () {
                                                              navigationFuntion(state
                                                                  .homePageModel
                                                                  .data![index]
                                                                  .cmsBlock!
                                                                  .list![nindex]
                                                                  .targetUrl
                                                                  .toString());
                                                            },
                                                            child:
                                                                CachedNetworkImage(
                                                              httpHeaders:
                                                                  ApiHeaders
                                                                      .apiHeaders,
                                                              imageUrl: state
                                                                  .homePageModel
                                                                  .data![index]
                                                                  .cmsBlock!
                                                                  .list![nindex]
                                                                  .imageUrl!,
                                                              fit: BoxFit.cover,
                                                              errorWidget: (context,
                                                                      url,
                                                                      error) =>
                                                                  Image.asset(
                                                                Appimages
                                                                    .no_image,
                                                                height: 9.h,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      }),
                                                ),
                                              ],
                                            );
                                          }
                                        }
                                      } else {
                                        if (state.homePageModel.data![index]
                                                .cmsBlock!.cmsType ==
                                            "text") {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            child: DealsChipWidget(
                                              tags: state.homePageModel
                                                  .data![index].cmsBlock,
                                            ),
                                          );
                                        } else if (state
                                                .homePageModel
                                                .data![index]
                                                .cmsBlock
                                                ?.isFullScreenContent ==
                                            true) {
                                          /* -------------------------------------------------------------------------- */
                                          /*                          Non scrolling categories                          */
                                          /* -------------------------------------------------------------------------- */
                                          return VouchersHomeWidget(
                                              voucher: state
                                                  .homePageModel.data![index]);

                                          /* -------------------------------------------------------------------------- */
                                          /*                          Non scrolling categories                          */
                                          /* -------------------------------------------------------------------------- */
                                        } else {
                                          return Column(
                                            children: [
                                              CategoriesNameRow(
                                                viewAllontap: () {
                                                  navigationFuntion(state
                                                      .homePageModel
                                                      .data![index]
                                                      .viewAll
                                                      .toString());
                                                },
                                                name: state.homePageModel
                                                    .data![index].title
                                                    .toString(),
                                                viewAll: state.homePageModel
                                                    .data![index].viewAll
                                                    .toString(),
                                              ),
                                              size1,
                                              BrandsWidget(
                                                  cmsBlock: state.homePageModel
                                                      .data![index].cmsBlock!),
                                            ],
                                          );
                                        }
                                      }
                                    } else {
                                      return Column(
                                        children: [
                                          CategoriesNameRow(
                                            viewAllontap: () {
                                              navigationFuntion(state
                                                  .homePageModel
                                                  .data![index]
                                                  .viewAll
                                                  .toString());
                                            },
                                            name: state.homePageModel
                                                .data![index].title
                                                .toString(),
                                            viewAll: state.homePageModel
                                                .data![index].viewAll
                                                .toString(),
                                          ),
                                          size1,
                                          HomePageProductSection(
                                            apiUrlSlug: state.homePageModel
                                                .data![index].apiUrlSlug!,
                                          ),
                                          size1,
                                        ],
                                      );
                                    }

                                    // return const SizedBox();
                                  }),
                              const SocialScreenWidget()
                            ],
                          ),
                        ),
                      )
                    ],
                  );
                } else if (state is HomeScreenBlocError) {
                  return Center(
                    child: Text(
                      "Something went wrong!. Please close \n the Application and try again ",
                      style: sans12light,
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                //TODO: This needs to be changed for release
                return const Center(child: CircularProgressIndicator()
                    //     Column(
                    //   children: [
                    //     Text(sharedPreferencesService
                    //         .getString('device_Id')
                    //         .toString()),
                    //     Text(sharedPreferencesService
                    //         .getString('installationId')
                    //         .toString())
                    //   ],
                    );
                // );
              },
            ),
          ),
          floatingActionButton: Platform.isAndroid
              ? _showScrollToTopButton
                  ? Padding(
                      padding: EdgeInsets.fromLTRB(10.w, 0, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          FloatingActionButton(
                            backgroundColor: AppColors.kprofileBackgroundColor,
                            onPressed: () {
                              _scrollController.animateTo(
                                0,
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut,
                              );
                            },
                            child: Icon(
                              Icons.arrow_upward,
                              color: AppColors.kblack,
                            ),
                          ),
                        ],
                      ),
                    )
                  : null
              : null,
        ),
      ),
    );
  }
}
