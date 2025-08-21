/*
 * File: deals_chip_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Models/home_page_model.dart';
import '../../screens/dynamic_navigation_screen.dart';
import '../../screens/dynamic_product_list_screen.dart';
import '../../screens/product_detail_screen.dart';
import '../../screens/vouchers_screen.dart';

class DealsChipWidget extends StatefulWidget {
  final CmsBlock? tags;

  const DealsChipWidget({
    super.key,
    required this.tags,
  });

  @override
  State<DealsChipWidget> createState() => _DealsChipWidgetState();
}

class _DealsChipWidgetState extends State<DealsChipWidget> {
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
    return SizedBox(
        height: 5.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: widget.tags!.list!.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: index + 1 == widget.tags!.list!.length
                  ? EdgeInsets.only(left: 3.w, right: 3.w)
                  : EdgeInsets.only(left: 3.w),
              child: InkWell(
                onTap: () {
                  navigationFuntion(
                      widget.tags!.list![index].targetUrl.toString());
                },
                child: Chip(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 3.w, 1),
                  label: Text(
                    widget.tags!.list![index].title.toString(),
                    style: TextStyle(
                        color: AppColors.kgrey77,
                        fontFamily: "Calibri",
                        fontWeight: FontWeight.w600,
                        fontSize: 12.sp),
                  ),
                  shape: const StadiumBorder(
                    side: BorderSide.none,
                  ),
                  backgroundColor: AppColors.klightgrey,
                  side: const BorderSide(color: Colors.transparent),
                ),
              ),
            );
          },
        ));
  }
}
