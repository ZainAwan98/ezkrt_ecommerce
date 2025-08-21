/*
 * File: dynamic_navigation_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Bloc/Home%20Screen%20Bloc/home_screen_bloc_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Home Page Sections/home_page_product_section.dart';
import '../Widgets/Home Screen Widgets/brands_widget.dart';
import '../Widgets/Home Screen Widgets/carousel_slider_widget.dart';
import '../Widgets/Home Screen Widgets/category_name_row_widget.dart';
import '../Widgets/Home Screen Widgets/catogories_list_widget.dart';
import '../Widgets/Home Screen Widgets/deals_chip_widget.dart';
import '../Widgets/Home Screen Widgets/top_bar_widget.dart';
import '../Widgets/Home Screen Widgets/vouchers_home_widget.dart';
import 'dynamic_product_list_screen.dart';
import 'vouchers_screen.dart';

class DynamicLayoutScreen extends StatefulWidget {
  final String layOut;
  const DynamicLayoutScreen({required this.layOut, super.key});

  @override
  State<DynamicLayoutScreen> createState() => _DynamicLayoutScreenState();
}

class _DynamicLayoutScreenState extends State<DynamicLayoutScreen> {
  HomeScreenBloc homeScreenBloc = HomeScreenBloc();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  final double _firstChunkHeight = 110.h;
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
          screen: DynamicProductListScreen(
            fromHome: true,
            method: url,
            page: 1,
            idcategory: '',
          ));
    } else if (url.contains(navigationPages[1])) {
      pushScreen(context,
          screen: DynamicLayoutScreen(
            layOut: url,
          ));
    } else if (url.contains(navigationPages[2])) {
      pushScreen(context, screen: VouchersScreen());
    }
  }

  @override
  void initState() {
    _showScrollToTopButton = false;
    homeScreenBloc.add(HomeScreenFetchDataEvent(widget.layOut));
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
          homeScreenBloc.add(HomeScreenFetchDataEvent(widget.layOut));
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
          body: LayoutBuilder(
              builder: (BuildContext ctx, BoxConstraints constraints) {
            return SafeArea(
              child: BlocConsumer<HomeScreenBloc, HomeScreenState>(
                listener: (context, state) {},
                buildWhen: (previous, current) {
                  return previous != current ? true : false;
                },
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
                                size1,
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
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: state.homePageModel.data!.length,
                                    itemBuilder: (context, index) {
                                      if (!state.homePageModel.data![index]
                                          .isActive!) {
                                        return const SizedBox();
                                      } else if (state
                                          .homePageModel.data![index].isCms) {
                                        if (state.homePageModel.data![index]
                                            .isCarousel) {
                                          if (state.homePageModel.data![index]
                                                  .cmsBlock!.cmsType ==
                                              "text") {
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                                    height: SizerUtil
                                                                .deviceType ==
                                                            DeviceType.mobile
                                                        ? 15.h
                                                        : 22.h,
                                                    child: GridView.builder(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    5.w),
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        gridDelegate:
                                                            SliverGridDelegateWithFixedCrossAxisCount(
                                                                crossAxisCount:
                                                                    1,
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
                                                                    .circular(
                                                                        20),
                                                            child: InkWell(
                                                              onTap: () {
                                                                navigationFuntion(state
                                                                    .homePageModel
                                                                    .data![
                                                                        index]
                                                                    .cmsBlock!
                                                                    .list![
                                                                        nindex]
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
                                                                    .data![
                                                                        index]
                                                                    .cmsBlock!
                                                                    .list![
                                                                        nindex]
                                                                    .imageUrl!,
                                                                fit: BoxFit
                                                                    .cover,
                                                                errorWidget: (context,
                                                                        url,
                                                                        error) =>
                                                                    Image.asset(
                                                                  "assets/icons/no_photo_available.jpeg",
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                                voucher: state.homePageModel
                                                    .data![index]);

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
                                                    cmsBlock: state
                                                        .homePageModel
                                                        .data![index]
                                                        .cmsBlock!),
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
                                // const SocialScreenWidget()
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
                  return const Center(child: CircularProgressIndicator());
                },
                // log(state.toString Function() );
              ),
            );
          }),
          floatingActionButton: _showScrollToTopButton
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
              : null,
        ),
      ),
    );
  }
}

_launchUrl(String url) async {
  if (!await launchUrl(
    Uri.parse(url),
    webViewConfiguration: WebViewConfiguration(
      headers: ApiHeaders.apiHeaders,
    ),
  )) {
    throw Exception('Could not launch $url');
  }
}
