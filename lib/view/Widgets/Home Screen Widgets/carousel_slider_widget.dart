import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Models/home_page_model.dart';
import '../../screens/dynamic_navigation_screen.dart';
import '../../screens/dynamic_product_list_screen.dart';
import '../../screens/product_detail_screen.dart';
import '../../screens/vouchers_screen.dart';

class CarouselSliderWidget extends StatefulWidget {
  final double height;

  final CmsBlock cmsBlock;

  const CarouselSliderWidget({
    super.key,
    this.height = 50,
    required this.cmsBlock,
  });

  @override
  State<CarouselSliderWidget> createState() => _CarouselSliderWidgetState();
}

class _CarouselSliderWidgetState extends State<CarouselSliderWidget> {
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
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 5.w,
      ),
      child: CarouselSlider(
        options: CarouselOptions(
            height: 18.h,
            autoPlayInterval: const Duration(seconds: 15),
            animateToClosest: false,
            enableInfiniteScroll: false,
            scrollPhysics: widget.cmsBlock.list!.length > 1
                ? const AlwaysScrollableScrollPhysics()
                : const NeverScrollableScrollPhysics(),
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 1,
            enlargeFactor: 0.5,
            padEnds: false
            // aspectRatio: 0.5,
            ),
        items: [
          for (int i = 0; i < widget.cmsBlock.list!.length; i++)
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: InkWell(
                onTap: () {
                  navigationFuntion(
                      widget.cmsBlock.list![i].targetUrl.toString());
                },
                child: CachedNetworkImage(
                  httpHeaders: ApiHeaders.apiHeaders,
                  imageUrl: widget.cmsBlock.list![i].imageUrl.toString(),
                  fit: BoxFit.fill,
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      Center(
                    child: CircularProgressIndicator(
                        value: downloadProgress.progress),
                  ),
                  errorWidget: (context, url, error) => Icon(
                    Icons.error,
                    size: 10.sp,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
