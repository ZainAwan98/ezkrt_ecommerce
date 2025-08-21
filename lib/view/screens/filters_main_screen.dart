/*
 * File: filters_main_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Bloc/Categories%20Bloc/categories_bloc.dart';
import 'package:ezkrt/Bloc/Product%20Listing/product_listing_bloc.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Models/product_listing_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class FiltersMainScreen extends StatefulWidget {
  final FilterBy filters;
  final String method;

  const FiltersMainScreen({
    super.key,
    required this.filters,
    required this.method,
  });

  @override
  State<FiltersMainScreen> createState() => _FiltersMainScreenState();
}

class _FiltersMainScreenState extends State<FiltersMainScreen> {
  CategoriesBloc categoriesBloc = CategoriesBloc();
  ProductListingBloc productListingBloc = ProductListingBloc();
  int _selectedIndex = 0;
  NavigationRailLabelType labelType = NavigationRailLabelType.all;
  bool showLeading = false;
  bool showTrailing = false;
  double groupAlignment = -1.3;
  bool pointsCheck = false;
  Map<String, String> abc = {};
  RangeValues? currentRangeValues;

  Map<String, List<Map<String, dynamic>>> filters = {};
  @override
  void initState() {
    // log("method widget is ${widget.method}");
    for (int i = 0; i < widget.filters.filterOptions!.length - 1; i++) {
      for (int j = 0;
          j < widget.filters.filterOptions![i].criterions!.length;
          j++) {
        if (widget.filters.filterOptions![i].criterions![j].isSelected ==
            true) {
          abc.addAll({
            "filter[${widget.filters.filterOptions![i].criterions![j].idCriterionGroup.toString()}][$j]":
                widget.filters.filterOptions![i].criterions![j].idCriterion
                    .toString()
          });
        }
      }
      if (widget.filters.filterOptions![i].name == "Price") {
        currentRangeValues = RangeValues(
            widget.filters.filterOptions![i].criterions![0].minPrice!
                .toDouble(),
            widget.filters.filterOptions![i].criterions![0].maxPrice!
                .toDouble());
      }
    }
    log(abc.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.kwhite,
        shadowColor: AppColors.kwhite,
        surfaceTintColor: AppColors.kwhite,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back)),
        title: Text(
          "Filters",
          style: sans12light,
        ),
        actions: [
          InkWell(
            onTap: () {
              for (int i = 0;
                  i <= widget.filters.filterOptions!.length - 1;
                  i++) {
                for (int j = 0;
                    j <=
                        widget.filters.filterOptions![i].criterions!.length - 1;
                    j++) {
                  widget.filters.filterOptions![i].criterions![j].isSelected =
                      false;
                }
                if (widget.filters.filterOptions![i].name == "Price") {
                  currentRangeValues = RangeValues(
                      widget.filters.filterOptions![i].criterions![0].minPrice!
                          .toDouble(),
                      widget.filters.filterOptions![i].criterions![0].maxPrice!
                          .toDouble());
                }
                abc.clear();
                setState(() {});
              }
            },
            child: Text("Clear Filters", style: sans12light),
          ),
          SizedBox(
            width: 5.w,
          ),
        ],
      ),
      backgroundColor: AppColors.kwhite,
      body: LayoutBuilder(builder: (context, BoxConstraints constraints) {
        return Column(
          children: [
            Expanded(
              child: widget.filters.filterGroupKeys!.isEmpty
                  ? const Center(
                      child: Text("No Filters Present"),
                    )
                  : Row(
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
                                backgroundColor: Colors.grey[100],
                                minWidth: 25.w,
                                selectedIndex: _selectedIndex,
                                useIndicator: true,
                                // groupAlignment: groupAlignment,
                                onDestinationSelected: (int index) {
                                  setState(() {
                                    _selectedIndex = index;
                                  });
                                },
                                labelType: NavigationRailLabelType.none,
                                destinations: <NavigationRailDestination>[
                                  for (int i = 0;
                                      i < widget.filters.filterOptions!.length;
                                      i++)
                                    NavigationRailDestination(
                                      icon: Container(
                                        alignment: Alignment.center,
                                        width: 30.w,
                                        height: SizerUtil.deviceType ==
                                                DeviceType.mobile
                                            ? 6.h
                                            : 10.h,
                                        child: Text(
                                          widget.filters.filterOptions![i].name
                                              .toString(),
                                          style: SizerUtil.deviceType ==
                                                  DeviceType.mobile
                                              ? sans9
                                              : sans7,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      label: const Text(''),
                                      selectedIcon: Container(
                                          alignment: Alignment.center,
                                          width: 30.w,
                                          height: 6.h,
                                          color: Colors.white,
                                          child: Text(
                                            widget
                                                .filters.filterOptions![i].name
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
                                padding: EdgeInsets.only(left: 20.w),
                                child: SizedBox(
                                  width: 45.w,
                                  child: Text(
                                    "Filter by ${widget.filters.filterOptions![_selectedIndex].name}",
                                    style: TextStyle(
                                        fontSize: 15.sp,
                                        fontFamily: 'Calibri',
                                        color: AppColors.kgrey77),
                                    //
                                  ),
                                ),
                              ),
                              for (int c = 0;
                                  c <
                                      widget
                                          .filters
                                          .filterOptions![_selectedIndex]
                                          .criterions!
                                          .length;
                                  c++)
                                widget.filters.filterOptions![_selectedIndex]
                                            .name ==
                                        "Price"
                                    ? Padding(
                                        padding: EdgeInsets.only(top: 6.h),
                                        child: SizedBox(
                                          width: 70.w,
                                          child: RangeSlider(
                                            overlayColor:
                                                WidgetStateProperty.all(
                                                    AppColors.kgrey),
                                            activeColor: AppColors.kblue,
                                            values: currentRangeValues!,
                                            max: widget
                                                .filters
                                                .filterOptions![_selectedIndex]
                                                .criterions![0]
                                                .maxPrice!
                                                .toDouble(),
                                            min: widget
                                                .filters
                                                .filterOptions![_selectedIndex]
                                                .criterions![0]
                                                .minPrice!
                                                .toDouble(),
                                            divisions: 100,
                                            labels: RangeLabels(
                                              currentRangeValues!.start
                                                  .toStringAsFixed(2),
                                              currentRangeValues!.end
                                                  .toStringAsFixed(2),
                                            ),
                                            onChanged: (RangeValues values) {
                                              setState(() {
                                                currentRangeValues = values;
                                                log("${values.start}~${values.end}");
                                                abc.addAll({
                                                  "filter[${widget.filters.filterOptions![_selectedIndex].criterions![c].idCriterionGroup.toString()}][$c]":
                                                      "${values.start}~${values.end}"
                                                });
                                              });
                                            },
                                          ),
                                        ),
                                      )
                                    : SizedBox(
                                        width: 70.w,
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              widget
                                                      .filters
                                                      .filterOptions![
                                                          _selectedIndex]
                                                      .criterions![c]
                                                      .isSelected =
                                                  !widget
                                                      .filters
                                                      .filterOptions![
                                                          _selectedIndex]
                                                      .criterions![c]
                                                      .isSelected!;
                                            });
                                            if (widget
                                                    .filters
                                                    .filterOptions![
                                                        _selectedIndex]
                                                    .criterions![c]
                                                    .isSelected ==
                                                true) {
                                              abc.addAll({
                                                "filter[${widget.filters.filterOptions![_selectedIndex].criterions![c].idCriterionGroup.toString()}][$c]":
                                                    widget
                                                        .filters
                                                        .filterOptions![
                                                            _selectedIndex]
                                                        .criterions![c]
                                                        .idCriterion
                                                        .toString()
                                              });
                                            } else {
                                              if (abc.containsValue(widget
                                                  .filters
                                                  .filterOptions![
                                                      _selectedIndex]
                                                  .criterions![c]
                                                  .idCriterion
                                                  .toString())) {
                                                abc.removeWhere((key, value) =>
                                                    value ==
                                                    widget
                                                        .filters
                                                        .filterOptions![
                                                            _selectedIndex]
                                                        .criterions![c]
                                                        .idCriterion
                                                        .toString());
                                              }
                                            }

                                            log(abc.toString());
                                          },
                                          child: Row(
                                            children: [
                                              Checkbox(
                                                  overlayColor:
                                                      WidgetStateProperty.all(
                                                          AppColors.kgrey),
                                                  activeColor: AppColors.kblue,
                                                  value: widget
                                                          .filters
                                                          .filterOptions![
                                                              _selectedIndex]
                                                          .criterions![c]
                                                          .isSelected ??
                                                      false,
                                                  onChanged: (s) {
                                                    setState(() {
                                                      widget
                                                              .filters
                                                              .filterOptions![
                                                                  _selectedIndex]
                                                              .criterions![c]
                                                              .isSelected =
                                                          !widget
                                                              .filters
                                                              .filterOptions![
                                                                  _selectedIndex]
                                                              .criterions![c]
                                                              .isSelected!;
                                                    });
                                                    if (widget
                                                            .filters
                                                            .filterOptions![
                                                                _selectedIndex]
                                                            .criterions![c]
                                                            .isSelected ==
                                                        true) {
                                                      abc.addAll({
                                                        "filter[${widget.filters.filterOptions![_selectedIndex].criterions![c].idCriterionGroup.toString()}][$c]":
                                                            widget
                                                                .filters
                                                                .filterOptions![
                                                                    _selectedIndex]
                                                                .criterions![c]
                                                                .idCriterion
                                                                .toString()
                                                      });
                                                    } else {
                                                      if (abc.containsValue(
                                                          widget
                                                              .filters
                                                              .filterOptions![
                                                                  _selectedIndex]
                                                              .criterions![c]
                                                              .idCriterion
                                                              .toString())) {
                                                        abc.removeWhere((key,
                                                                value) =>
                                                            value ==
                                                            widget
                                                                .filters
                                                                .filterOptions![
                                                                    _selectedIndex]
                                                                .criterions![c]
                                                                .idCriterion
                                                                .toString());
                                                      }
                                                    }

                                                    log(abc.toString());
                                                  }),
                                              SizedBox(
                                                width: 50.w,
                                                child: Text(
                                                  widget
                                                      .filters
                                                      .filterOptions![
                                                          _selectedIndex]
                                                      .criterions![c]
                                                      .value
                                                      .toString(),
                                                  style: sans12light.copyWith(
                                                      color: AppColors.kgrey77),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                              size1,
                              widget.filters.filterOptions![_selectedIndex]
                                          .name ==
                                      "Price"
                                  ? Padding(
                                      padding: EdgeInsets.only(left: 19.w),
                                      child: Text(
                                        'AED ${currentRangeValues!.start.floor()} - AED ${currentRangeValues!.end.floor()}',
                                        style: sans10light,
                                      ),
                                    )
                                  : Container(),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
            size1,
            BlueRectangleButton2(
                ontap: () {
                  log(abc.toString());

                  Navigator.pop(context, abc);
                },
                title: "APPLY",
                color: AppColors.greenColor),
            size1,
          ],
        );
      }),
    );
  }

  void addFilter(String filterName, Map<String, dynamic> element) {
    if (filters.containsKey(filterName)) {
      filters[filterName]!.add(element);
    } else {
      filters[filterName] = [element];
    }
  }
}
