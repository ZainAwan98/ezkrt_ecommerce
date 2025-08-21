/*
 * File: brands_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Models/home_page_model.dart';
import '../../../Utils/sized_boxes.dart';
import '../../screens/dynamic_navigation_screen.dart';
import '../../screens/dynamic_product_list_screen.dart';
import '../../screens/product_detail_screen.dart';
import '../../screens/vouchers_screen.dart';

class BrandsWidget extends StatefulWidget {
  final CmsBlock cmsBlock;

  const BrandsWidget({
    super.key,
    required this.cmsBlock,
  });

  @override
  State<BrandsWidget> createState() => _BrandsWidgetState();
}

class _BrandsWidgetState extends State<BrandsWidget> {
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
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: StaggeredGrid.count(
        crossAxisCount: widget.cmsBlock.columnsCount!,
        crossAxisSpacing: 3.w,
        mainAxisSpacing: 1.h,
        children: [
          for (int index = 0; index < widget.cmsBlock.list!.length; index++)
            Column(
              children: [
                InkWell(
                  splashColor: AppColors.kTransparent,
                  onTap: () {
                    navigationFuntion(
                        widget.cmsBlock.list![index].targetUrl!.toString());
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      // fit: BoxFit.cover,
                      // maxHeightDiskCache: 100,
                      // maxWidthDiskCache: 100,
                      httpHeaders: ApiHeaders.apiHeaders,
                      imageUrl:
                          widget.cmsBlock.list![index].imageUrl.toString(),
                      errorWidget: (context, url, error) => Image.asset(
                        "assets/icons/no_photo_available.jpeg",
                        // fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                ),
                widget.cmsBlock.list![index].title!.isEmpty
                    ? const SizedBox()
                    : size1,
                widget.cmsBlock.list![index].title!.isEmpty
                    ? const SizedBox()
                    : Text(widget.cmsBlock.list![index].title.toString(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.kgrey77,
                          fontSize: 12.sp,
                          fontFamily: 'Calibri',
                        )),
              ],
            ),
        ],
      ),
    );
  }
}
