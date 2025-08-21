/*
 * File: deactivate_account.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Bloc/Deactivate/deactivate_account_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restart_app/restart_app.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import 'delete_account.dart';

class AccountDeactivateScreen extends StatefulWidget {
  String? cartId;

  AccountDeactivateScreen({super.key, this.cartId = ''});

  @override
  State<AccountDeactivateScreen> createState() =>
      _AccountDeactivateScreenState();
}

class _AccountDeactivateScreenState extends State<AccountDeactivateScreen> {
  final DeactivateAccountBloc _deactivateAccountBloc = DeactivateAccountBloc();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kwhite,
      body: SafeArea(
          child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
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
                        "assets/icons/ezkrt_logo.png",
                        height: 6.h,
                      )
                    ],
                  ),
                ),
                size2,
                CustomNameBar(title: "DEACTIVATE ACCOUNT"),
                size2,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Deactivating your account",
                    style: sans12bold,
                  ),
                ),
                size1,
                Padding(padding: padding5, child: const Divider()),
                size2,
                Padding(
                  padding: padding5,
                  child: Text(
                      "Account deactivation allows you to temporarily suspend your account. It's the right choice when you're not certain about permanently leaving our platform. Whether you need a break or have second thoughts, deactivation offers flexibility and quick re-entry to your account.",
                      style: sans10),
                ),
                size1,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Key Points",
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: AppColors.kgrey77,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp),
                  ),
                ),
                size2,
                Padding(
                  padding: padding5,
                  child: const UnorderedList([
                    "Account deactivation allows you to temporarily suspend your account.",
                    "Your data and information remain intact but are inaccessible to you.",
                    "To reactivate your account, simply contact our customer support team.",
                    "Deactivation is a suitable option if you'reconsidering a break from our services",
                  ]),
                ),
                size5,
                BlueRectangleButton2(
                    ontap: () {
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
                                  'Confirm Deactivation',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kgrey77,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              content: Text(
                                'Please confirm, would you like to deactivate your account?',
                                style: sans12light,
                                textAlign: TextAlign.center,
                              ),
                              actions: <Widget>[
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                    _deactivateAccountBloc
                                        .add(const DeactivateAccountEvent());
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
                    title: "Deactivate",
                    color: AppColors.korange),
                size3,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Please be advised that if you decide to deactivate your account, you will be logged out of your account and will have to contact customer support if you decide to re-activate your account. ",
                    style: sans10,
                  ),
                ),
                size2,
              ],
            ),
          ),
          BlocConsumer<DeactivateAccountBloc, DeactivateAccountState>(
            bloc: _deactivateAccountBloc,
            listener: (context, state) {},
            builder: (context, state) {
              if (state is DeactivateAccountLoading) {
                return BlurryContainer(
                  blur: 5,
                  // width: 200,
                  height: 90.h,
                  elevation: 0,
                  color: Colors.transparent,
                  padding: const EdgeInsets.all(8),
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  child: const Center(child: CircularProgressIndicator()),
                );
              } else if (state is DeactivateAccountSuccess) {
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            shadowColor: Platform.isIOS
                                ? AppColors.blackLight.withOpacity(0.5)
                                : null,
                            contentPadding: EdgeInsets.fromLTRB(0, 0, 0, 1.h),
                            surfaceTintColor: AppColors.kwhite,
                            backgroundColor: AppColors.kwhite,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 5.w),
                                  child: Container(
                                    height:
                                        6.h, // Adjust the size of the circle
                                    width: 6.w, // Adjust the size of the circle
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors
                                          .kgreen, // Set the color to green
                                    ),
                                    child: Icon(
                                      Icons.done,
                                      size: 2.5
                                          .h, // Adjust the size of the tick icon
                                      color: AppColors.white,
                                      weight: 0.4,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 1.w,
                                ),
                                Text(
                                  'Account deactivated',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kgrey77,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            content: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 3.w, vertical: 0),
                              child: Text(
                                'Your account deactivation request has been processed and you will be logged out. Please contact customer support if you decide to re-activate your account.',
                                textAlign: TextAlign.center,
                                style: sans12light,
                              ),
                            ),
                            actions: const <Widget>[],
                          );
                        }).then((_) {
                      sharedPreferencesService.removeString("loginToken");
                      Restart.restartApp(webOrigin: '[your main route]');
                    });
                  },
                );
              } else if (state is DeactivateAccountError) {
                ScaffoldMessenger.of(context).clearSnackBars();
                ShowSnackBar.showSnackBar(context, state.errorMessage);
              }
              return const Text('');
            },
          )
        ],
      )),
    );
  }
}
