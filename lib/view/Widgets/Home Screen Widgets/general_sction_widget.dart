/*
 * File: general_sction_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../../Models/home_page_model.dart';
import '../../../Utils/navigation_funtions.dart';
import '../../../Utils/sized_boxes.dart';
import '../../screens/dynamic_product_list_screen.dart';
import '../Home Page Sections/home_page_product_section.dart';
import 'category_name_row_widget.dart';

class GeneralSectionWidget extends StatefulWidget {
  final String sectionTitle;
  final String viewAll;
  final String api_url_slug;

  final List<ListElement>? cardImages;
  List<ListElement> bannerImageLink;
  GeneralSectionWidget({
    super.key,
    required this.sectionTitle,
    required this.bannerImageLink,
    required this.cardImages,
    required this.viewAll,
    required this.api_url_slug,
  });

  @override
  State<GeneralSectionWidget> createState() => _GeneralSectionWidgetState();
}

class _GeneralSectionWidgetState extends State<GeneralSectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int n = 0; n < widget.bannerImageLink.length; n++)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: SizedBox(
              height: 18.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: InkWell(
                  splashColor: AppColors.kTransparent,
                  onTap: () {
                    widget.bannerImageLink[n].targetUrl!.toString() == ""
                        ? null
                        : nextScreen(
                            context,
                            DynamicProductListScreen(
                                fromHome: true,
                                page: 1,
                                idcategory: '',
                                method: widget.bannerImageLink[n].targetUrl!
                                    .toString()),
                          );
                  },
                  child: CachedNetworkImage(
                    //   maxHeightDiskCache: 100,
                    //   maxWidthDiskCache: 100,
                    fit: BoxFit.fill,
                    httpHeaders: ApiHeaders.apiHeaders,
                    imageUrl: widget.bannerImageLink[n].imageUrl!,
                    width: 100.w,
                    errorWidget: (context, url, error) => Image.asset(
                      "assets/icons/no_photo_available.jpeg",
                      height: 9.h,
                    ),
                  ),
                ),
              ),
            ),
          ),
        CategoriesNameRow(
          name: widget.sectionTitle,
          viewAll: widget.viewAll,
          viewAllontap: () {
            widget.viewAll == ""
                ? null
                : pushScreen(
                    context,
                    screen: DynamicProductListScreen(
                      fromHome: true,
                      page: 1,
                      idcategory: '',
                      method: widget.viewAll.toString(),
                    ),
                  );
          },
        ),
        SizedBox(
          height: SizerUtil.deviceType == DeviceType.mobile ? 15.h : 22.h,
          child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              // physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              // scrollDirection: Axis.horizontal,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  childAspectRatio: 1,
                  crossAxisSpacing: 4.w,
                  mainAxisSpacing: 1.h),
              itemCount: widget.cardImages!.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: () {
                      nextScreen(
                          context,
                          DynamicProductListScreen(
                            fromHome: true,
                            page: 1,
                            idcategory: '',
                            method: widget.cardImages![index].targetUrl!
                                    .toString()
                                    .isEmpty
                                ? "product-list"
                                : widget.cardImages![index].targetUrl
                                    .toString(),
                          ));
                    },
                    child: CachedNetworkImage(
                      // maxHeightDiskCache: 100,
                      // maxWidthDiskCache: 100,
                      httpHeaders: ApiHeaders.apiHeaders,
                      imageUrl: widget.cardImages![index].imageUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Image.asset(
                        "assets/icons/no_photo_available.jpeg",
                        height: 9.h,
                      ),
                    ),
                  ),
                );
              }),
        ),
        size2,

        /// TODO: Add Product Section here
        HomePageProductSection(
          apiUrlSlug: widget.api_url_slug,
        )
      ],
    );
  }
}
