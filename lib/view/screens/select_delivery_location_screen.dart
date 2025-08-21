/*
 * File: select_delivery_location_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here

import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Base/regisration_countries_info_api.dart';
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Models/emirates_response_model.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Models/regions_resonse_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_logs.dart';
import '../../Utils/sized_boxes.dart';

class SelectDeliveryLocationScreen extends StatefulWidget {
  const SelectDeliveryLocationScreen({super.key});

  @override
  State<SelectDeliveryLocationScreen> createState() =>
      _SelectDeliveryLocationScreenState();
}

class _SelectDeliveryLocationScreenState
    extends State<SelectDeliveryLocationScreen> {
  String selectedEmirate = "2";
  String emirateId = "2";

  EmiratesResponseModel emiratesResponseModel = EmiratesResponseModel();
  RegistrationCountries registrationCountries = RegistrationCountries();

  RegionsResponseModel regionsResponseModel = RegionsResponseModel();
  List<Emirate> emiratesList = [];
  List<Region> regionsList = [];
  String selectedRegions = "2";

  List<Region> removeDuplicateNames(List<Region> inputList) {
    // Use a Set to keep track of unique names
    Set<String> uniqueNames = <String>{};

    // Create a filtered list
    List<Region> filteredList = [];

    for (Region region in inputList) {
      // Check if the name is not already in the Set
      if (!uniqueNames.contains(region.name)) {
        // Add the name to the Set and the region to the filtered list
        uniqueNames.add(region.name!);
        filteredList.add(region);
      }
    }

    return filteredList;
  }

  Future<void> fetchEmirate() async {
    try {
      emiratesResponseModel = await registrationCountries.getEmirates();

      for (int i = 0; i < emiratesResponseModel.data!.emirates!.length; i++) {
        emiratesList.add(emiratesResponseModel.data!.emirates![i]);
      }

      setState(() {
        selectedEmirate =
            emiratesList.firstWhere((element) => element.id == "2").name ??
                "Sharjah";
      });
      fetchRegion();
      // }
    } catch (e) {
      AppLogs.applog("", "error:$e");
    }
  }

  Future<void> fetchRegion() async {
    regionsList.clear();

    try {
      regionsResponseModel = await registrationCountries.getRegions(emirateId);

      for (int i = 0; i < regionsResponseModel.data!.regions!.length; i++) {
        regionsList.add(regionsResponseModel.data!.regions![i]);
      }
      regionsList = removeDuplicateNames(regionsList);

      setState(() {
        selectedRegions = regionsList[0].name.toString();
      });
    } catch (e) {
      AppLogs.applog("", "error:$e");
    }
  }

  @override
  void initState() {
    fetchEmirate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(children: [
          SizedBox(
            height: 1.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back,
                    size: 5.h,
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Image.asset(
                  "assets/icons/ezkrt_logo.png",
                  height: 6.h,
                )
              ],
            ),
          ),
          size2,
          CustomNameBar(title: "SELECT DELIVERY LOCATION"),
          size2,
          regionsList.isEmpty
              ? const CircularProgressIndicator()
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          height: 5.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0.8.h),
                            color: AppColors.kblue,
                          ),
                          width: 30.w,
                          child: Text(
                            "Select Emirate",
                            style: TextStyle(
                                fontFamily: 'Calibri',
                                color: AppColors.kwhite,
                                fontWeight: FontWeight.w700,
                                fontSize: Platform.isIOS ? 10.sp : 11.sp),
                          ),
                        ),
                        size2,
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0.8.h),
                            color: AppColors.kgrey.withOpacity(0.1),
                          ),
                          child: DropdownButton<String>(
                            underline: const Text(''),
                            value: selectedEmirate,
                            onChanged: (newValue) {
                              setState(() {
                                selectedEmirate = newValue!;
                                emirateId = emiratesList
                                        .firstWhere((element) =>
                                            element.name == newValue)
                                        .id ??
                                    "2";
                              });
                              fetchRegion();
                            },
                            items:
                                emiratesList.map<DropdownMenuItem<String>>((s) {
                              return DropdownMenuItem<String>(
                                value: s.name,
                                child: SizedBox(
                                  width: 50.w,
                                  child: Padding(
                                    padding: EdgeInsets.fromLTRB(2.w, 0, 0, 0),
                                    child: Text(
                                      s.name.toString(),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                    size4,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          height: 5.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0.8.h),
                            color: AppColors.korange,
                          ),
                          width: 30.w,
                          child: Text(
                            'Enter Region',
                            style: TextStyle(
                                fontFamily: 'Calibri',
                                color: AppColors.kwhite,
                                fontWeight: FontWeight.w700,
                                fontSize: Platform.isIOS ? 10.sp : 11.sp),
                          ),
                        ),
                        size2,
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0.8.h),
                            color: AppColors.kgrey.withOpacity(0.1),
                          ),
                          child: DropdownButton<String>(
                            underline: const Text(''),
                            value: selectedRegions,
                            onChanged: (newValue) {
                              setState(() {
                                selectedRegions = newValue!;
                              });
                            },
                            items:
                                regionsList.map<DropdownMenuItem<String>>((s) {
                              return DropdownMenuItem<String>(
                                value: s.name,
                                child: SizedBox(
                                    width: 50.w,
                                    child: Padding(
                                      padding:
                                          EdgeInsets.fromLTRB(2.w, 0, 0, 0),
                                      child: Text(s.name.toString()),
                                    )),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
          size5,
          Padding(
            padding: padding5,
            child: InkWell(
              onTap: () {
                if (selectedEmirate == "2" || selectedRegions == "2") {
                  ShowSnackBar.showSnackBar(
                      context, "Please select Emirate and Region again");
                } else {
                  sharedPreferencesService.setString(
                      "emirateName", selectedEmirate);
                  sharedPreferencesService.setString(
                      "regionName", selectedRegions);
                  ShowSnackBar.showSnackBar(
                      context, "Delivery Location Changed");

                  Navigator.pop(context);
                }
              },
              child: Container(
                alignment: Alignment.center,
                height: 6.h,
                width: 100.w,
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.kgreen),
                    borderRadius: BorderRadius.circular(1.h),
                    color: AppColors.kgreen),
                child: Text(
                  "SAVE",
                  style: TextStyle(
                      fontSize: SizerUtil.deviceType == DeviceType.mobile
                          ? 15.sp
                          : 12.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.kwhite),
                ),
              ),
            ),
          )
        ]),
      ),
    );
  }
}
