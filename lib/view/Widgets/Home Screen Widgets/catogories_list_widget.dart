/*
 * File: catogories_list_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Models/home_page_model.dart';
import '../../../Utils/app_colors.dart';
import '../../../Utils/navigation_funtions.dart';
import '../../screens/dynamic_navigation_screen.dart';
import '../../screens/dynamic_product_list_screen.dart';
import '../../screens/vouchers_screen.dart';
import 'category_name_row_widget.dart';

class CategoriesList extends StatefulWidget {
  final Datum? categories;
  final Function()? categoriesOntap;

  const CategoriesList({
    super.key,
    this.categories,
    this.categoriesOntap,
  });

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  final controller = persistentTabControllerSingleton.controller;
  int _currentPage = 0;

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
  Widget build(BuildContext context) {
    return Column(
      children: [
        size1,
        CategoriesNameRow(
          viewAllontap: () {
            controller.jumpToTab(1);
          },
          name: widget.categories!.title.toString(),
          viewAll: widget.categories!.viewAll.toString(),
        ),
        sizeMinor,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: CarouselSlider.builder(
            options: CarouselOptions(
              height: widget.categories!.sectionRow! * 15.h,
              // height: SizerUtil.deviceType == DeviceType.mobile &&
              //         widget.categories!.cmsBlock!.list!.length > 8
              //     ? 30.h
              //     : 20.h,
              enableInfiniteScroll: false,
              autoPlay: false,
              viewportFraction: 1,

              aspectRatio: widget.categories!.cmsBlock!.list!.length / 10,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentPage = index;
                });
              },
            ),
            itemCount: (widget.categories!.cmsBlock!.list!.length / 8).ceil(),
            itemBuilder: (context, index, realIndex) {
              return Wrap(
                alignment: WrapAlignment.start,
                runSpacing: 1.h,
                spacing: 3.w,
                children: [
                  for (int i = index * 8;
                      i < (index + 1) * 8 &&
                          i < widget.categories!.cmsBlock!.list!.length;
                      i++)
                    InkWell(
                      onTap: () {
                        nextScreen(
                          context,
                          DynamicProductListScreen(
                            fromHome: true,
                            page: 1,
                            idcategory: '',
                            method: widget
                                .categories!.cmsBlock!.list![i].targetUrl
                                .toString(),
                          ),
                        );
                      },
                      child: SizedBox(
                        width: 20.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.kTransparent,
                              radius: 4.h,
                              child: Image.network(
                                widget.categories!.cmsBlock!.list![i].imageUrl
                                    .toString(),
                                height: 10.h,
                                fit: BoxFit.contain,
                                headers: ApiHeaders.apiHeaders,
                                errorBuilder: (BuildContext context,
                                    Object exception, StackTrace? stackTrace) {
                                  return Image.asset(
                                    "assets/icons/no_photo_available.jpeg",
                                    height: 5.h,
                                    width: 20.h,
                                  );
                                },
                              ),
                            ),
                            size1,
                            Text(
                              widget.categories!.cmsBlock!.list![i].title
                                  .toString(),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Calibri',
                                fontSize: 10.sp,
                                color: AppColors.kgrey77,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        widget.categories!.cmsBlock!.list!.length > 8
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DotsIndicator(
                    decorator: DotsDecorator(
                      size: const Size(7, 7),
                      activeSize: const Size(7, 7),
                      activeColor: AppColors.kblue,
                      color: AppColors.kgrey.withOpacity(0.3),
                    ),
                    dotsCount:
                        (widget.categories!.cmsBlock!.list!.length / 8).ceil(),
                    position: _currentPage,
                  ),
                ],
              )
            : Container(),
      ],
    );
  }

  double calculateContainerHeight(
      String text, double fontSize, double containerWidth) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(fontSize: fontSize),
      ),
      maxLines: 2,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: containerWidth);

    return textPainter.height;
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
}
