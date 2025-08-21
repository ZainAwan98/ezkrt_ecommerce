/*
 * File: search.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:30/09/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Bloc/Product%20Smart%20Search/product_smart_search_bloc.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/product_detail_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../Api Services/Api Header/api_header.dart';
import '../Utils/app_colors.dart';
import '../Utils/navigation_funtions.dart';
import '../view/screens/search_product_screen.dart';
import '../view/screens/select_delivery_location_screen.dart';

class SmartSearchProductWidget extends StatefulWidget {
  const SmartSearchProductWidget({super.key});

  @override
  State<SmartSearchProductWidget> createState() =>
      _SmartSearchProductWidgetState();
}

class _SmartSearchProductWidgetState extends State<SmartSearchProductWidget> {
  ProductSmartSearchBloc searchBloc = ProductSmartSearchBloc();
  TextEditingController searchController = TextEditingController();
  String selectedValue = 'Item 1';
  final List<String> kOptions = <String>[];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(children: [
            size2,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 15.sp,
                  ),
                  SizedBox(
                    width: 55.w,
                    child: Text.rich(
                      TextSpan(
                          text: sharedPreferencesService
                                  .getString('emirateName')
                                  .isNotEmpty
                              ? 'Delivering to '
                              : "Select Delivery Location ",
                          style: TextStyle(
                              fontSize: 10.sp,
                              fontFamily: 'Calibri',
                              color: AppColors.kgrey77),
                          children: <InlineSpan>[
                            TextSpan(
                              text:
                                  "${sharedPreferencesService.getString("emirateName")} ",
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: AppColors.kblue,
                                fontFamily: 'Calibri',
                                fontWeight: FontWeight.bold,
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
                  Padding(
                    padding: EdgeInsets.fromLTRB(15.w, 0, 0, 0),
                    child: InkWell(
                      onTap: () {
                        pushScreen(context,
                                withNavBar: false,
                                screen: const SelectDeliveryLocationScreen())
                            .then((_) {
                          setState(() {});
                        });
                      },
                      child: sharedPreferencesService
                              .getString('emirateName')
                              .isNotEmpty
                          ? Text(
                              AppStrings().changeAddress,
                              style: sans10.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.kblue,
                              ),
                            )
                          : Text(
                              'Select',
                              style: sans10.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.blueAccent),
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
                  style: sans12light,
                  controller: searchController,
                  onChanged: (s) {
                    if (s.length > 2) {
                      setState(() {
                        searchBloc.add(ProductSearchEvent(
                            s: searchController.text,
                            id_lang: "1",
                            id_category: "4",
                            resultsPerPage: "10"));
                      });
                    }
                  },
                  onSubmitted: (s) {
                    if (searchController.text.length < 3) {
                    } else {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SearchProductScreen(
                                
                                  keyword: searchController.text),
                              settings: const RouteSettings(
                                  name: "SearchProductScreen")));
                    }
                  },
                  cursorHeight: 3.h,
                  scrollPadding: EdgeInsets.zero,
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
                    suffixIcon: InkWell(
                      onTap: () {
                        if (searchController.text.length < 3) {
                        } else {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SearchProductScreen(
                                   
                                      keyword: searchController.text),
                                  settings: const RouteSettings(
                                      name: "SearchProductScreen")));
                        }
                      },
                      child: Icon(
                        Icons.search,
                        size: 20.sp,
                      ),
                    ),
                    hintText: AppStrings().searchFindShop,
                    hintStyle: sans10light.copyWith(
                        color: AppColors.kgrey.withOpacity(0.5)),
                    fillColor: AppColors.klightgrey,
                  ),
                ),
              ),
            ),
            BlocBuilder<ProductSmartSearchBloc, ProductSmartSearchState>(
              bloc: searchBloc,
              builder: (context, state) {
                if (state is ProductSmartSearchInitial) {
                  return const Text("");
                } else if (state is ProductSmartSearchLoading) {
                  return Text(
                    "Loading",
                    style: sans12light,
                  );
                } else if (state is ProductSmartSearchSuccess) {
                  return Column(
                    children: [
                      for (int i = 0;
                          i <
                              state.productSmartSearchModel.data!.searchResult!
                                  .length;
                          i++)
                        ListTile(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailScreen(
                                  
                                    productID: state.productSmartSearchModel
                                        .data!.searchResult![i].idProduct
                                        .toString(),
                                    body: {
                                      'id_product': state
                                          .productSmartSearchModel
                                          .data!
                                          .searchResult![i]
                                          .idProduct
                                          .toString(),
                                      'id_customization': "0",
                                    }),
                                settings: const RouteSettings(name: ""),
                              ),
                            );
                          },
                          leading: Image.network(
                              state.productSmartSearchModel.data!
                                  .searchResult![i].coverImageUrl
                                  .toString(),
                              width: 10.w,
                              headers: ApiHeaders.apiHeaders, errorBuilder:
                                  (BuildContext context, Object exception,
                                      StackTrace? stackTrace) {
                            return Image.asset(
                              "assets/icons/no_photo_available.jpeg",
                              height: 10.h,
                            );
                          }),
                          title: Text(
                            state.productSmartSearchModel.data!.searchResult![i]
                                .name
                                .toString(),
                            maxLines: 2,
                            style:
                                sans12bold.copyWith(color: AppColors.kgrey77),
                          ),
                          subtitle: Text(
                            state.productSmartSearchModel.data!.searchResult![i]
                                .price
                                .toString(),
                            style: sans12light,
                          ),
                        )
                    ],
                  );
                } else if (state is ProductSmartSearchError) {
                  return Text(
                    "Error",
                    style: sans12light,
                  );
                }
                return Text(
                  "Defualt Condition",
                  style: sans12light,
                );
              },
            ),
          ]),
        ),
      ),
    );
  }
}
