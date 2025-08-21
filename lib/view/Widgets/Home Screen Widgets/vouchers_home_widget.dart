/*
 * File: vouchers_home_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/view/Widgets/categories_row_2.dart';
import 'package:ezkrt/view/screens/dynamic_product_list_screen.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Models/home_page_model.dart';
import '../../../Utils/sized_boxes.dart';
import '../../screens/dynamic_navigation_screen.dart';
import '../../screens/vouchers_screen.dart';

class VouchersHomeWidget extends StatefulWidget {
  final Datum? voucher;

  const VouchersHomeWidget({
    super.key,
    @required this.voucher,
  });

  @override
  State<VouchersHomeWidget> createState() => _VouchersHomeWidgetState();
}

class _VouchersHomeWidgetState extends State<VouchersHomeWidget> {
  List navigationPages = [
    "product-list",
    "layout",
    "vouchers",
    "product-detail",
  ];

  navigationFuntion(
    String url,
  ) {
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
    return Column(
      children: [
        size1,
        widget.voucher!.title!.isEmpty
            ? const SizedBox()
            : CategoriesNameRow2(
                name: widget.voucher!.title.toString(),
                viewAll: widget.voucher!.viewAll!,
              ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: SizedBox(
            // height: 8.h,
            child: StaggeredGrid.count(
                crossAxisCount: widget.voucher!.cmsBlock!.columnsCount!,
                crossAxisSpacing: 3.w,
                mainAxisSpacing: 1.h,
                children: [
                  for (int index = 0;
                      index < widget.voucher!.cmsBlock!.list!.length;
                      index++)
                    SizedBox(
                      child: InkWell(
                        onTap: () {
                          navigationFuntion(
                            widget.voucher!.cmsBlock!.list![index].targetUrl
                                .toString(),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            // maxHeightDiskCache: 100,
                            // maxWidthDiskCache: 100,
                            httpHeaders: ApiHeaders.apiHeaders,
                            imageUrl: widget
                                .voucher!.cmsBlock!.list![index].imageUrl!,
                            // fit: BoxFit.fitWidth,
                            errorWidget: (context, url, error) => Image.asset(
                              "assets/icons/no_photo_available.jpeg",
                            ),
                          ),
                        ),
                      ),
                    ),
                ]),
          ),
        ),
      ],
    );
  }
}
