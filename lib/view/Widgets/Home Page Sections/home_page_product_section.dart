import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../Bloc/Best Seller Bloc/best_seller_bloc.dart';
import '../../../Utils/app_images.dart';
import '../../../Utils/sized_boxes.dart';
import '../../screens/product_detail_screen.dart';
import '../Home Screen Widgets/product_widget.dart';

class HomePageProductSection extends StatefulWidget {
  final String apiUrlSlug;
  const HomePageProductSection({
    super.key,
    required this.apiUrlSlug,
  });

  @override
  State<HomePageProductSection> createState() => _HomePageProductSectionState();
}

class _HomePageProductSectionState extends State<HomePageProductSection> {
  BestSellerBloc bestSellerBloc = BestSellerBloc();

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 1), () {
      widget.apiUrlSlug == ""
          ? const SizedBox()
          : bestSellerBloc.add(BestSellerFetchDataEvent(widget.apiUrlSlug));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return widget.apiUrlSlug == ""
        ? const SizedBox()
        : BlocBuilder<BestSellerBloc, BestSellerState>(
            bloc: bestSellerBloc,
            buildWhen: (previous, current) {
              return current is BestSellerSuccess ? true : false;
            },
            builder: (context, bestSellerState) {
              if (bestSellerState is BestSellerLoading ||
                  bestSellerState is BestSellerInitial) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (int i = 0; i < 3; i++)
                      SizedBox(
                          child: Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Column(
                          children: [
                            Container(
                              color: AppColors.klightgrey,
                              height: 12.h,
                              width: 30.w,
                            ),
                            size1,
                            Container(
                              color: AppColors.klightgrey,
                              height: 2.h,
                              width: 30.w,
                            ),
                            size1,
                            Container(
                              color: AppColors.klightgrey,
                              height: 2.h,
                              width: 30.w,
                            ),
                            size1,
                            Container(
                              color: AppColors.klightgrey,
                              height: 2.h,
                              width: 30.w,
                            ),
                          ],
                        ),
                      )),
                  ],
                );
              } else if (bestSellerState is BestSellerSuccess) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      children: [
                        for (int i = 0;
                            i <
                                bestSellerState.bestSellerResponseModel.data!
                                    .searchResult!.length;
                            i++)
                          ProductWidget(
                            omaDiscount: bestSellerState.bestSellerResponseModel
                                .data!.searchResult![i].omaDiscount!,
                            carouselSlider: SizedBox(
                              width: 35.w,
                              child: CarouselSlider(
                                options: CarouselOptions(
                                  viewportFraction: 0.9,
                                  autoPlay: false,
                                  aspectRatio: 1.0,
                                  enableInfiniteScroll: false,
                                  enlargeCenterPage: true,
                                  onPageChanged: (index, reason) {
                                    setState(() {
                                      bestSellerState
                                          .bestSellerResponseModel
                                          .data!
                                          .searchResult![i]
                                          .imageIndex = index % 4;
                                    });
                                  },
                                ),
                                items: [
                                  for (int imageIndex = 0;
                                      imageIndex <
                                          bestSellerState
                                              .bestSellerResponseModel
                                              .data!
                                              .searchResult![i]
                                              .allImageUrls!
                                              .length;
                                      imageIndex++)
                                    Image.network(
                                      bestSellerState
                                          .bestSellerResponseModel
                                          .data!
                                          .searchResult![i]
                                          .allImageUrls![imageIndex]
                                          .toString(),
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.asset(
                                          Appimages.no_image,
                                          width: 25.w,
                                        );
                                      },
                                    )
                                ],
                              ),
                            ),
                            dotsIndicator: bestSellerState
                                        .bestSellerResponseModel
                                        .data!
                                        .searchResult![i]
                                        .allImageUrls!
                                        .length <
                                    2
                                ? SizedBox(
                                    height: 1.h,
                                  )
                                : Center(
                                    child: DotsIndicator(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        axis: Axis.horizontal,
                                        decorator: DotsDecorator(
                                          size: const Size.square(5),
                                          activeSize: const Size.square(5),
                                          spacing: const EdgeInsets.all(3.0),
                                          activeColor: AppColors.kblue,
                                          color: AppColors.kgrey77
                                              .withOpacity(0.3),
                                        ),
                                        dotsCount: bestSellerState
                                                    .bestSellerResponseModel
                                                    .data!
                                                    .searchResult![i]
                                                    .allImageUrls!
                                                    .length <
                                                4
                                            ? bestSellerState
                                                .bestSellerResponseModel
                                                .data!
                                                .searchResult![i]
                                                .allImageUrls!
                                                .length
                                            : 4,
                                        position: bestSellerState
                                            .bestSellerResponseModel
                                            .data!
                                            .searchResult![i]
                                            .imageIndex),
                                  ),
                            ontap: () {
                              pushScreen(
                                context,
                                screen: ProductDetailScreen(
                                    productID: bestSellerState
                                        .bestSellerResponseModel
                                        .data!
                                        .searchResult![i]
                                        .productId
                                        .toString(),
                                    body: {
                                      'id_product': bestSellerState
                                          .bestSellerResponseModel
                                          .data!
                                          .searchResult![i]
                                          .productId
                                          .toString(),
                                      'id_customization': "0",
                                    }),
                                settings: const RouteSettings(
                                    name: "ProductDetailScreen"),

                                withNavBar:
                                    true, // OPTIONAL VALUE. True by default.
                              );
                            },
                            imageString: bestSellerState.bestSellerResponseModel
                                .data!.searchResult![i].coverImageUrl
                                .toString(),
                            title: bestSellerState.bestSellerResponseModel.data!
                                .searchResult![i].name
                                .toString(),
                            hasDiscount: bestSellerState.bestSellerResponseModel
                                .data!.searchResult![i].hasDiscount!,
                            discountPrice: bestSellerState
                                .bestSellerResponseModel
                                .data!
                                .searchResult![i]
                                .discountedPrice
                                .toString(),
                            discount:
                                "${bestSellerState.bestSellerResponseModel.data!.searchResult![i].specificPrices!.reduction}",
                            price: bestSellerState.bestSellerResponseModel.data!
                                .searchResult![i].price
                                .toString(),
                            dileveryMessage: bestSellerState
                                .bestSellerResponseModel
                                .data!
                                .searchResult![i]
                                .deliveryMessage
                                .toString(),
                            discountType: bestSellerState
                                .bestSellerResponseModel
                                .data!
                                .searchResult![i]
                                .specificPrices!
                                .reductionType
                                .toString(),
                          )
                      ],
                    ),
                  ),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          );
  }
}
