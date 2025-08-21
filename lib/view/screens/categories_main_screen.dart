// ignore_for_file: must_be_immutable

/*
 * File: categories_main_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Bloc/Categories%20Bloc/categories_bloc.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/view/screens/dynamic_product_list_screen.dart';
import 'package:ezkrt/view/screens/select_delivery_location_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Test Filesssss/search.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/text_styles.dart';

class CategoriesMainScreen extends StatefulWidget {
  const CategoriesMainScreen({super.key});

  @override
  State<CategoriesMainScreen> createState() => _CategoriesMainScreenState();
}

class _CategoriesMainScreenState extends State<CategoriesMainScreen> {
  CategoriesBloc categoriesBloc = CategoriesBloc();
  int _selectedIndex = 0;
  NavigationRailLabelType labelType = NavigationRailLabelType.all;
  bool showLeading = false;
  bool showTrailing = false;
  double groupAlignment = -1.3;

  @override
  void initState() {
    categoriesBloc.add(GetCategories());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, BoxConstraints constraints) {
        return Column(
          children: [
            size5,
            // NameAddressBar(widget.controller),
            Padding(
              padding: padding5,
              child: Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 15.sp,
                  ),
                  SizedBox(
                    width: Platform.isAndroid ? 55.w : 50.w,
                    child: Text.rich(
                      TextSpan(
                          text: sharedPreferencesService
                                  .getString('emirateName')
                                  .isNotEmpty
                              ? 'Delivering to '
                              : "Select Delivery Location ",
                          style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontFamily: 'Calibri',
                            fontSize: 10.sp,
                            color: AppColors.kgrey,
                          ),
                          children: <InlineSpan>[
                            TextSpan(
                              text:
                                  "${sharedPreferencesService.getString("emirateName")} ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 10.sp,
                                color: AppColors.kblue,
                                fontFamily: 'Calibri',
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  nextScreen(context,
                                      const SelectDeliveryLocationScreen());
                                },
                            ),
                          ]),
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      pushScreen(context,
                              screen: const SelectDeliveryLocationScreen(),
                              withNavBar: false)
                          .then((_) {
                        setState(() {});
                      });
                    },
                    child: SizedBox(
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
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 1.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: SizedBox(
                width: 99.w,
                height: 6.h,
                child: TextField(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const SmartSearchProductWidget()));
                  },
                  // enabled: false,x
                  scrollPadding: EdgeInsets.zero,
                  focusNode: FocusNode(),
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
                        color: AppColors.kgrey.withOpacity(0.5)),
                    fillColor: AppColors.klightgrey,
                  ),
                ),
              ),
            ),
            size1,
            BlocBuilder<CategoriesBloc, CategoriesState>(
              bloc: categoriesBloc,
              builder: (context, state) {
                if (state is CategoriesLoading) {
                } else if (state is CategoriesSuccess) {
                  return Expanded(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: MediaQuery.of(context).size.height,
                          ),
                          child: IntrinsicHeight(
                            child: NavigationRail(
                              backgroundColor: Colors.grey[200],
                              minWidth: 25.w,
                              selectedIndex: _selectedIndex,
                              useIndicator: false,
                              groupAlignment: groupAlignment,
                              onDestinationSelected: (int index) {
                                setState(() {
                                  _selectedIndex = index;
                                });
                              },
                              labelType: NavigationRailLabelType.none,
                              destinations: <NavigationRailDestination>[
                                for (int i = 0;
                                    i <
                                        state.categoriesModel.data!
                                            .topLevelCategories!.length;
                                    i++)
                                  NavigationRailDestination(
                                    icon: Container(
                                      alignment: Alignment.center,
                                      width: 30.w,
                                      height: SizerUtil.deviceType ==
                                              DeviceType.mobile
                                          ? 5.h
                                          : 10.h,
                                      child: Text(
                                        state.categoriesModel.data!
                                            .topLevelCategories![i].name
                                            .toString(),
                                        style: SizerUtil.deviceType ==
                                                DeviceType.mobile
                                            ? sans9
                                            : sans7,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    label: const Text(''),
                                    indicatorColor: Colors.transparent,
                                    selectedIcon: Container(
                                        alignment: Alignment.center,
                                        width: 30.w,
                                        height: 6.h,
                                        color: Colors.white,
                                        child: Text(
                                          state.categoriesModel.data!
                                              .topLevelCategories![i].name
                                              .toString(),
                                          textAlign: TextAlign.center,
                                          style: SizerUtil.deviceType ==
                                                  DeviceType.mobile
                                              ? sans9
                                              : sans7,
                                        )),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const VerticalDivider(thickness: 1, width: 1),
                      // This is the main content.
                      SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: padding5,
                              child: SizedBox(
                                width: 60.w,
                                child: HtmlWidget(
                                  '''
                              ${state.categoriesModel.data!.topLevelCategories![_selectedIndex].description.toString()}
                              ''',

                                  onErrorBuilder: (context, element, error) =>
                                      Text(
                                    '$element error: $error',
                                    style: sans12light,
                                  ),
                                  onLoadingBuilder:
                                      (context, element, loadingProgress) =>
                                          const CircularProgressIndicator(),

                                  renderMode: RenderMode.column,

                                  // set the default styling for text
                                  textStyle: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Calibri',
                                  ),
                                ),
                              ),
                            ),
                            for (int j = 0;
                                j <
                                    state
                                        .categoriesModel
                                        .data!
                                        .topLevelCategories![_selectedIndex]
                                        .midLevelCategories!
                                        .length;
                                j++)
                              SizedBox(
                                width: 70.w,
                                child: ExpansionTile(
                                  expandedCrossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  initiallyExpanded: true,
                                  shape: const Border.fromBorderSide(
                                      BorderSide.none),
                                  collapsedShape: const Border.fromBorderSide(
                                      BorderSide.none),
                                  backgroundColor: Colors.transparent,
                                  title: Text(
                                    state
                                        .categoriesModel
                                        .data!
                                        .topLevelCategories![_selectedIndex]
                                        .name
                                        .toString(),
                                    style: sans12light,
                                  ),
                                  children: [
                                    Wrap(
                                        runSpacing: 1.h,
                                        spacing: 2.w,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.start,
                                        alignment: WrapAlignment.start,
                                        children: [
                                          for (int k = 0;
                                              k <
                                                  state
                                                      .categoriesModel
                                                      .data!
                                                      .topLevelCategories![
                                                          _selectedIndex]
                                                      .midLevelCategories![j]
                                                      .lastLevelCategories!
                                                      .length;
                                              k++)
                                            InkWell(
                                              onTap: () {
                                                pushScreen(context,
                                                    withNavBar: true,
                                                    screen:
                                                        DynamicProductListScreen(
                                                      fromHome: false,
                                                      page: 1,
                                                      method:
                                                          "product-list&resultsPerPage=2",
                                                      idcategory: state
                                                          .categoriesModel
                                                          .data!
                                                          .topLevelCategories![
                                                              _selectedIndex]
                                                          .midLevelCategories![
                                                              j]
                                                          .lastLevelCategories![
                                                              k]
                                                          .idCategory
                                                          .toString(),
                                                    ),
                                                    settings: const RouteSettings(
                                                        name:
                                                            "DynamicProductListScreen"));
                                              },
                                              child: SizedBox(
                                                width: 20.w,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Center(
                                                      child: CircleAvatar(
                                                        backgroundColor:
                                                            AppColors
                                                                .kTransparent,
                                                        radius: 4.h,
                                                        child: Image.network(
                                                            state
                                                                .categoriesModel
                                                                .data!
                                                                .topLevelCategories![
                                                                    _selectedIndex]
                                                                .midLevelCategories![
                                                                    j]
                                                                .lastLevelCategories![
                                                                    k]
                                                                .thumbImageUrl
                                                                .toString(),
                                                            headers: ApiHeaders
                                                                .apiHeaders,
                                                            errorBuilder:
                                                                (BuildContext
                                                                        context,
                                                                    Object
                                                                        exception,
                                                                    StackTrace?
                                                                        stackTrace) {
                                                          return Image.asset(
                                                            "assets/icons/no_photo_available.jpeg",
                                                            height: 6.h,
                                                          );
                                                        }),
                                                      ),
                                                    ),
                                                    Center(
                                                      child: Text(
                                                        // categoryNames[i],
                                                        state
                                                            .categoriesModel
                                                            .data!
                                                            .topLevelCategories![
                                                                _selectedIndex]
                                                            .midLevelCategories![
                                                                j]
                                                            .lastLevelCategories![
                                                                k]
                                                            .name
                                                            .toString(),
                                                        maxLines: 3,
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color:
                                                              AppColors.kgrey77,
                                                          fontFamily: 'Calibri',
                                                          fontSize: 9.sp,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                        ]),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ));
                }
                return const CircularProgressIndicator();
              },
            ),
          ],
        );
      }),
    );
  }
}

class NameAddressBar extends StatelessWidget {
  const NameAddressBar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Row(
        children: [
          Icon(
            Icons.location_on_sharp,
            size: 2.h,
          ),
          SizedBox(
            width: width * .50,
            child: Text.rich(TextSpan(
                text:
                    sharedPreferencesService.getString('emirateName').isNotEmpty
                        ? 'Delivering to '
                        : "Select Delivery Location ",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontSize: 11.sp,
                    color: AppColors.kgrey77),
                children: <InlineSpan>[
                  TextSpan(
                    text:
                        "${sharedPreferencesService.getString("emirateName")} ",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.kblue,
                      fontFamily: 'Calibri',
                    ),
                  )
                ])),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              nextScreen(context, const SelectDeliveryLocationScreen());
            },
            child: SizedBox(
              child: Text(
                sharedPreferencesService.getString('emirateName').isNotEmpty
                    ? AppStrings().changeAddress
                    : "Select",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontSize: 10.sp,
                    color: AppColors.kblue,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
