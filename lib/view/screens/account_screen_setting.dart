/*
 * File: account_screen_setting.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/08/2023.
 */

// Your Dart code goes here
import 'dart:developer' as developer;
import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Base/google_sign_in_api.dart';
import 'package:ezkrt/Bloc/CustomerProfile%20Bloc/customer_profile_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/view/screens/profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Base/login_api.dart';
import '../../Package Files/blurry_container.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_images.dart';
import '../../Utils/internet_connection_manager.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../presistent Bottom Nav/nav_bar.dart';
import 'account_closure_main_screen.dart';

class SettingAccountScreen extends StatefulWidget {
  String? cartId;

  SettingAccountScreen({
    super.key,
    this.cartId = '',
  });

  @override
  State<SettingAccountScreen> createState() => _SettingAccountScreenState();
}

class _SettingAccountScreenState extends State<SettingAccountScreen> {
  final navController = persistentTabControllerSingleton.controller;
  CustomerProfileBloc customerProfileBloc = CustomerProfileBloc();
  bool _isLoading = false;
  @override
  void initState() {
    customerProfileBloc.add(GetCustomerProfile(context));

    super.initState();
  }

  void restartApp() {
    developer.postEvent('restart_app', {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          BlocBuilder<CustomerProfileBloc, CustomerProfileState>(
            bloc: customerProfileBloc,
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                          Appimages.ezkrt_logo,
                          height: 6.h,
                        )
                      ],
                    ),
                  ),
                  size2,
                  CustomNameBar(
                    title: AppStrings().accountSetting.toUpperCase(),
                  ),
                  size3,
                  // if(state is CustomerProfileSuccess)
                  Padding(
                    padding: padding5,
                    child: Text(
                      state is CustomerProfileSuccess
                          ? "${state.customerProfileModel.data!.firstname} ${state.customerProfileModel.data!.lastname}"
                          : "Dear User",
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                          color: AppColors.kgrey77),
                    ),
                  ),
                  Padding(
                    padding: padding5,
                    child: Text(
                      state is CustomerProfileSuccess
                          ? "${state.customerProfileModel.data!.email} "
                          : "",
                      style: TextStyle(
                        fontFamily: 'Calibri',
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                  size2,
                  Padding(
                      padding: padding5,
                      child: InkWell(
                        onTap: () {
                          nextScreen(
                              context,
                              ProfileScreen(
                                navController: navController,
                              ));
                        },
                        child: Text(
                          AppStrings().editInfo,
                          style: TextStyle(
                            color: AppColors.kblue,
                            fontSize: 12.sp,
                            fontFamily: 'Calibri',
                          ),
                        ),
                      )),
                  size2,
                  Container(
                    color: AppColors.kprofileBackgroundColor,
                    width: 100.w,
                    height: 2.h,
                  ),
                  size2,
                  Padding(
                      padding: padding5,
                      child: Text(
                        AppStrings().securityInformation,
                        style: TextStyle(
                            fontFamily: 'Calibri',
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                            color: AppColors.kgrey77),
                      )),
                  Padding(padding: padding5, child: const Divider()),
                  size1,
                  Padding(
                    padding: padding5,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings().phoneNumber,
                          style: sans12light,
                        ),
                        Text(
                          state is CustomerProfileSuccess
                              ? "+971 ${state.customerProfileModel.data!.phoneMobile} "
                              : "",
                          style: sans12light,
                        ),
                      ],
                    ),
                  ),
                  size2,
                  Padding(
                    padding: padding5,
                    child: Text(
                      "This phone number is your default phone number and is unique across eZkrt.",
                      style: TextStyle(
                        color: AppColors.grey200,
                        fontSize: 10.sp,
                        fontFamily: 'Calibri',
                      ),
                    ),
                  ),
                  size2,
                  Padding(
                      padding: padding5,
                      child: InkWell(
                        onTap: () {
                          nextScreen(context,
                              ProfileScreen(navController: navController));
                        },
                        child: Text(
                          "Change Phone Number",
                          style: sans12light.copyWith(color: AppColors.kblue),
                        ),
                      )),
                  size3,
                  Container(
                    color: AppColors.kprofileBackgroundColor,
                    width: 100.w,
                    height: 2.h,
                  ),
                  ListTile(
                    onTap: () {
                      nextScreen(context, AccountClosureScreen());
                    },
                    title: Text(
                      "Account Closure",
                      style: sans12bold,
                    ),
                    leading: Icon(
                      CupertinoIcons.delete,
                      size: 18.sp,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                  Padding(
                    padding: padding5,
                    child: const Divider(),
                  ),
                  ListTile(
                    onTap: () {
                      showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              shadowColor: Platform.isIOS
                                  ? AppColors.blackLight.withOpacity(0.5)
                                  : null,
                              surfaceTintColor: AppColors.kwhite,
                              backgroundColor: AppColors.kwhite,
                              title: Center(
                                child: Text(
                                  'Confirm Sign Out',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kgrey77,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              content: Text(
                                'Please confirm would you like to sign out?',
                                style: sans12light,
                                textAlign: TextAlign.center,
                              ),
                              actions: <Widget>[
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      _isLoading = true;
                                    });
                                    GoogleLogin().handleSignOut();

                                    LoginApi().logOut(context).then((_) {
                                      setState(() {
                                        _isLoading = false;
                                      });
                                      // navController.jumpToTab(0);
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ConnectivityManager(
                                            child: BootomNaviBar(
                                              cameFromSplash: true,
                                            ),
                                          ),
                                        ),
                                        (route) => false,
                                      );
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 5.h,
                                    width: 30.w,
                                    decoration: BoxDecoration(
                                        color: AppColors.greenDrak,
                                        borderRadius:
                                            BorderRadius.circular(1.h)),
                                    child: Text(
                                      "Yes",
                                      style: TextStyle(
                                          fontFamily: 'Calibri',
                                          color: AppColors.white,
                                          fontSize: 14.sp),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(right: 2.w),
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 5.h,
                                      width: 30.w,
                                      decoration: BoxDecoration(
                                          color: AppColors.kred,
                                          borderRadius:
                                              BorderRadius.circular(1.h)),
                                      child: Text(
                                        "No",
                                        style: TextStyle(
                                            fontFamily: 'Calibri',
                                            color: AppColors.white,
                                            fontSize: 14.sp),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          });
                    },
                    title: Text(
                      "Sign Out",
                      style: sans12bold,
                    ),
                    leading: Icon(
                      Icons.power_settings_new,
                      size: 18.sp,
                    ),
                  ),
                ],
              );
            },
          ),
          _isLoading
              ? const Positioned.fill(
                  child: BlurryContainer(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                      ],
                    ),
                  ),
                )
              : const Text(''),
        ],
      )),
    );
  }
}
