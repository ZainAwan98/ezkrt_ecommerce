/*
 * File: signup_guest_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:ezkrt/Api%20Services/Api%20Base/facebook_sign_in_api.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/internet_connection_manager.dart';
import 'package:ezkrt/view/presistent%20Bottom%20Nav/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Api Services/Api Base/google_sign_in_api.dart';
import '../../../Api Services/Api Header/api_header.dart';
import '../../../Bloc/Cart Bloc/cart_bloc.dart';
import '../../../Bloc/Login Bloc/login_bloc.dart';
import '../../../Utils/app_colors.dart';
import '../../../Utils/app_strings.dart';
import '../../../Utils/sized_boxes.dart';
import '../../../Utils/snackbar.dart';
import '../../screens/faqs_screen.dart';

class SignUpGuestWidget extends StatefulWidget {
  const SignUpGuestWidget({
    super.key,
  });

  @override
  State<SignUpGuestWidget> createState() => _SignUpGuestWidgetState();
}

class _SignUpGuestWidgetState extends State<SignUpGuestWidget> {
  final controller = persistentTabControllerSingleton.controller;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
  }

  LoginBloc loginBloc = LoginBloc();

  CartBloc cartBloc = CartBloc();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 20.w,
              child: const Divider(
                thickness: 1,
              ),
            ),
            Text(
              "Continue Using",
              style: TextStyle(
                  fontFamily: 'Calibri',
                  fontSize: 10.sp,
                  fontWeight: FontWeight.normal,
                  color: AppColors.kgrey77),
            ),
            SizedBox(
              width: 20.w,
              child: const Divider(
                thickness: 1,
              ),
            ),
          ],
        ),
        size3,
        MultiBlocListener(
          listeners: [
            BlocListener<LoginBloc, LoginState>(
              bloc: loginBloc,
              listener: (context, state) {
                if (state is LoginLoading) {
                  setState(() {
                    isLoading = true;
                  });
                } else if (state is LoginSuccess) {
                  setState(() {
                    isLoading = false;
                  });
                  // Navigator.of(context).pop();
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ConnectivityManager(
                          child: BootomNaviBar(
                            cameFromSplash: true,
                          ),
                        ),
                      ),
                      (route) => false);
                  // setState(() {
                  //   _isLoading = false;
                  // });

                  if (sharedPreferencesService
                      .getString("cart_Id")
                      .isNotEmpty) {
                    cartBloc.add(SyncCartEvent({
                      'id_cart': sharedPreferencesService.getString('cart_Id'),
                    }, "${state.loginRepsonseModel.data!.token}", context));
                  }
                  // replaceScreen(context, ProfileMenuScreen(widget.controller));
                } else if (state is LoginError) {
                  setState(() {
                    isLoading = false;
                  });
                  ShowSnackBar.showSnackBar(context, state.message);
                }
              },
            ),
            BlocListener<CartBloc, CartState>(
              bloc: cartBloc,
              listener: (context, state) {
                if (state is SyncCartSuccess) {
                  cartBloc.add(GetCartEvent('', context));
                }
              },
            )
          ],
          child: isLoading
              ? const CircularProgressIndicator()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        GoogleLogin().handleSignIn().then((value) {
                          if (value != null) {
                            loginBloc.add(GoogleLoginEvent(
                                value!.displayName!.split(' ').first.toString(),
                                value.displayName!
                                    .split(' ')
                                    .elementAt(1)
                                    .toString(),
                                value.email.toString(),
                                value.id.toString(),
                                '3'));
                          } else {
                            ShowSnackBar.showSnackBar(
                                context, "Google Sign In Failed",
                                error: true);
                          }
                        });
                      },
                      child: Image.asset(
                        "assets/icons/5.png",
                        height: 5.h,
                      ),
                    ),
                    SizedBox(
                      width: 7.w,
                    ),
                    InkWell(
                      onTap: () async {
                        var status = await AppTrackingTransparency
                            .requestTrackingAuthorization();

                        //Facebook Login Function for android
                        if (Platform.isAndroid) {
                          try {
                            FacebookSocialLogin().logOut().then((value) {
                              FacebookSocialLogin()
                                  .login(status)
                                  .then((FacebookResult value) {
                                if (value.error) {
                                  setState(() {
                                    isLoading = false;
                                  });
                                } else {
                                  Future.delayed(const Duration(seconds: 0),
                                      () {
                                    loginBloc.add(GoogleLoginEvent(
                                        value.firstname.toString(),
                                        value.lastName.toString(),
                                        value.email.toString(),
                                        value.id.toString(),
                                        '1'));
                                    setState(() {
                                      isLoading = true;
                                    });
                                  });
                                }
                              });
                            });
                          } catch (e) {
                            setState(() {
                              isLoading = false;
                            });
                          }
                        } else {
                          //Facebook Login Function for IOS
                          if (status == TrackingStatus.authorized) {
                            setState(() {
                              isLoading = true;
                            });
                            try {
                              FacebookSocialLogin().logOut().then((_) {
                                FacebookSocialLogin()
                                    .login(status)
                                    .then((value) {
                                  if (value.error) {
                                    setState(() {
                                      isLoading = false;
                                    });
                                  } else {
                                    Future.delayed(const Duration(seconds: 0),
                                        () {
                                      loginBloc.add(GoogleLoginEvent(
                                          value.firstname.toString(),
                                          value.lastName.toString(),
                                          value.email.toString(),
                                          value.id.toString(),
                                          '1'));
                                      setState(() {
                                        isLoading = true;
                                      });
                                    });
                                  }
                                });
                              });
                            } catch (e) {
                              setState(() {
                                isLoading = false;
                              });
                            }
                          } else {
                            ShowSnackBar.showSnackBar(context,
                                "Please Enable app tracking in Settings to log in with Facebook");
                          }
                        }
                      },
                      child: Image.asset(
                        "assets/icons/6.png",
                        height: 5.h,
                      ),
                    ),
                  ],
                ),
        ),
        SizedBox(
          height: 5.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.headset_mic,
              size: 15.sp,
            ),
            SizedBox(
              width: 1.w,
            ),
            InkWell(
              onTap: () {
                pushScreen(context, screen: const FaqsScreen());
              },
              child: Text(
                AppStrings().needhelpQuestionMark,
                style: TextStyle(
                    fontFamily: 'Calibri',
                    color: AppColors.kgrey77,
                    fontSize: 12.sp),
              ),
            ),
          ],
        ),
      ],
    );
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
