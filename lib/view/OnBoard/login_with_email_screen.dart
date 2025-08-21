/*
 * File: login_with_email_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Bloc/Login%20Bloc/login_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/controller_singelton.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/Widgets/Registration/signup_guest_widget.dart';
import 'package:ezkrt/view/screens/recover_account_main_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class LoginwithEmail extends StatefulWidget {
  const LoginwithEmail({super.key});

  @override
  State<LoginwithEmail> createState() => _LoginwithEmailState();
}

class _LoginwithEmailState extends State<LoginwithEmail> {
  final controller = persistentTabControllerSingleton.controller;
  LoginBloc loginBloc = LoginBloc();
  CartBloc cartBloc = CartBloc();
  bool obscure = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    if (kDebugMode) {
      emailController.text = 'mubashir.nawaz@omaemirates.com';
      passwordController.text = 'Oma@123456';
      // emailController.text = 'zain.u@omaemirates.com';
      // passwordController.text = 'Oma@12345';
    }

    // emailController.text = 'aakash@omaemirates.com';
    // emailController.text = 'clonetesting@bb.com';
    // emailController.text = 'mubashir.nawaz@omaemirates.com';
    // emailController.text = 'mrmubi6168@gmail.com';

    // passwordController.text = 'Ezkrt@2023';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 7.w),
                child: Column(
                  children: [
                    size3,
                    Padding(
                      padding: padding5,
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Padding(
                              padding: EdgeInsets.only(top: 1.h),
                              child: Icon(
                                Icons.arrow_back,
                                size: 5.h,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Center(
                      child: Image.asset(
                        Appimages.ezkrt_logo,
                        height: 21.h,
                        width: 44.w,
                      ),
                    ),
                    size1,
                    Text(
                      AppStrings().loginToYourAccount,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.kgrey77),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Text(
                      AppStrings()
                          .yourBestOnlineShoppingExperienceIsJustAFewStepsAway,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 11.sp,
                          color: AppColors.kgrey),
                      textAlign: TextAlign.center,
                    ),
                    size2,

                    Padding(
                      padding: padding9,
                      child: TextField(
                        style: sans12light.copyWith(color: Colors.black),
                        controller: emailController,
                        onSubmitted: (val) {
                          if (val == "abc") {}
                        },
                        decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kblue),
                            ),
                            hintText: AppStrings().hintEmail,
                            helperStyle: TextStyle(
                              fontSize: 11.sp,
                              fontFamily: 'Calibri',
                            ),
                            errorBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.kred)),
                            prefixIcon: Icon(
                              Icons.mail,
                              size: 13.sp,
                            )),
                      ),
                    ),
                    // TextFormField(),
                    Padding(
                      padding: padding9,
                      child: TextField(
                        style: sans12light.copyWith(color: Colors.black),
                        controller: passwordController,
                        obscureText: obscure,
                        decoration: InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kblue),
                            ),
                            contentPadding: EdgeInsets.fromLTRB(0, 2.h, 0, 0),
                            hintText: "*****",
                            prefixIcon: Icon(
                              Icons.lock_outline_rounded,
                              size: 13.sp,
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.fromLTRB(0, 2.h, 0, 0),
                              child: InkWell(
                                  splashColor: Colors.transparent,
                                  onTap: () {
                                    setState(() {
                                      obscure = !obscure;
                                    });
                                  },
                                  child: Icon(
                                    size: 13.sp,
                                    Icons.remove_red_eye,
                                    color: obscure
                                        ? AppColors.kblack
                                        : AppColors.kblue,
                                  )),
                            )),
                      ),
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    MultiBlocListener(
                      listeners: [
                        BlocListener<LoginBloc, LoginState>(
                          bloc: loginBloc,
                          listener: (context, state) {
                            log(state.toString());
                            if (state is LoginLoading) {
                              setState(() {
                                _isLoading = true;
                              });
                            } else if (state is LoginSuccess) {
                              setState(() {
                                _isLoading = false;
                              });

                              if (sharedPreferencesService
                                  .getString("cart_Id")
                                  .isNotEmpty) {
                                cartBloc.add(SyncCartEvent({
                                  'id_cart': sharedPreferencesService
                                      .getString('cart_Id'),
                                }, "${state.loginRepsonseModel.data!.token}",
                                    context));
                              }
                              Navigator.of(context).pop();
                              Navigator.of(context).pop();
                              cartBloc.add(GetCartEvent('', context));
                            } else if (state is LoginError) {
                              setState(() {
                                _isLoading = false;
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
                      child: RegistrationPhaseButton(
                        ontap: () {
                          FocusScopeNode currentFocus = FocusScope.of(context);

                          // FocusManager.instance.primaryFocus?.unfocus();
                          if (!currentFocus.hasPrimaryFocus) {
                            currentFocus.unfocus();
                          }
                          loginBloc.add(NewLoginEvent(
                              emailController.text, passwordController.text));
                        },
                        title: "Login",
                        color: AppColors.kEmailButtonBlue,
                      ),
                    ),

                    SizedBox(
                      height: 2.h,
                    ),
                    RichText(
                      text: TextSpan(
                        text: AppStrings().forgotPassword,
                        style: sans11.copyWith(
                          color: AppColors.kgrey77,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                              text: AppStrings().recover,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  replaceScreen(context,
                                      RecoverAccountMainScreen(controller));
                                },
                              style: sans11.copyWith(color: AppColors.kblue)),
                        ],
                      ),
                    ),
                    size3,

                    const SignUpGuestWidget(),
                  ],
                ),
              ),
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
        ),
      ),
    );
  }
}
