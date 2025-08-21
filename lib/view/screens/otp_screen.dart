// ignore_for_file: override_on_non_overriding_member
/*
 * File: otp_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:23/10/2024.
 */

// Your Dart code goes here
import 'dart:async';

import 'package:ezkrt/Bloc/Verify%20OTP%20Bloc/verify_otp_bloc.dart';
import 'package:ezkrt/Bloc/send%20OTP%20Bloc/send_otp_bloc.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/navigation_service.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/new_password_screen.dart';
import 'package:ezkrt/view/screens/otp_sign_in_successful_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Bloc/Addresses Bloc/addresses_bloc.dart';
import '../../Bloc/Cart Bloc/cart_bloc.dart';
import '../../Package Files/blurry_container.dart';
import '../../Package Files/otp_text_field.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/navigation_funtions.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';
import 'faqs_screen.dart';

@immutable
class OTPScreen extends StatefulWidget {
  final String type;
  final String phoneNumber;
  bool isFromProfileScreen;
  Map<String, String>? body;
  OTPScreen(
      {super.key,
      this.isFromProfileScreen = false,
      this.body,
      required this.phoneNumber,
      required this.type});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  // late List<TextStyle?> otpTextStyles;

  VerifyOtpBloc verifyOtpBloc = VerifyOtpBloc();

  CartBloc cartBloc = CartBloc();

  SendOtpBloc sendOtpBloc = SendOtpBloc();

  String verificationCodee = "";

  Duration countdownTimer = const Duration(seconds: 300);

  Timer? timer;

  bool _isLoading = false;

  AddressesBloc addressesBloc = AddressesBloc();

  @override
  TextStyle? createStyle(Color color) {
    ThemeData theme = Theme.of(context);
    return theme.textTheme.displaySmall?.copyWith(color: color);
  }

  @override
  void initState() {
    cartBloc = BlocProvider.of<CartBloc>(context);
    verifyOtpBloc = BlocProvider.of<VerifyOtpBloc>(context);
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        countdownTimer = countdownTimer - const Duration(seconds: 1);
      });
      if (countdownTimer.inSeconds == 0) {
        timer.cancel();
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // otpTextStyles = [
    //   createStyle(AppColors.accentPurpleColor),
    // ];
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          SingleChildScrollView(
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
                    "assets/icons/ezkrt_logo.png",
                    height: 21.h,
                    width: 44.w,
                  ),
                ),
                size5,
                Text(
                  "OTP Verification",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.kgrey77),
                ),
                SizedBox(
                  height: 1.h,
                ),
                Text(
                  "Enter the OTP sent to ${widget.phoneNumber}",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 11.sp,
                      color: AppColors.kgrey77),
                  textAlign: TextAlign.center,
                ),
                size3,
                BlocConsumer<VerifyOtpBloc, VerifyOtpState>(
                  bloc: verifyOtpBloc,
                  listener: (context, state) {
                    if (state is VerifyLoading) {
                      setState(() {
                        _isLoading = true;
                      });
                    } else if (state is VerifySuccess) {
                      if (widget.type == "update-profile") {
                        var body = widget.body;
                        body!['verified'] = '1';
                        Navigator.of(
                          context,
                        ).pop(
                          body,
                        );
                        ShowSnackBar.showSnackBar(
                            context, "Profile Updated Successfully");
                      } else if (widget.type == "login") {
                        setState(() {
                          _isLoading = false;
                        });
                        if (sharedPreferencesService
                            .getString("cart_Id")
                            .isNotEmpty) {
                          cartBloc.add(SyncCartEvent({
                            'id_cart':
                                sharedPreferencesService.getString('cart_Id'),
                          }, "${state.loginRepsonseModel.data!.token}",
                              context));
                          cartBloc.add(GetCartEvent('', context));
                        }
                        Navigator.popUntil(context, (route) => route.isFirst);
                        NavigationService.navigatorKey.currentState!
                            .pushReplacement(
                          MaterialPageRoute(
                            builder: ((context) {
                              return OTPSignInSuccessful();
                            }),
                          ),
                        );
                      } else if (widget.type == 'forgotpassword') {
                        setState(() {
                          _isLoading = false;
                        });
                        replaceScreen(
                            context,
                            SetNewPasswordScreen(
                              token: state.loginRepsonseModel.data!.token
                                  .toString(),
                            ));
                      } else if (widget.type == 'register') {
                        setState(() {
                          _isLoading = false;
                        });
                        sharedPreferencesService.setString(
                            'loginToken',
                            state.loginRepsonseModel.data?.token.toString() ??
                                "");

                        if (sharedPreferencesService
                            .getString("cart_Id")
                            .isNotEmpty) {
                          cartBloc.add(SyncCartEvent({
                            'id_cart':
                                sharedPreferencesService.getString('cart_Id'),
                          }, "${state.loginRepsonseModel.data!.token}",
                              context));
                        }

                        sharedPreferencesService.getString('loginToken');
                        sharedPreferencesService.setString(
                            'name',
                            state.loginRepsonseModel.data!.firstname
                                .toString());
                        NavigationService.navigatorKey.currentState!
                            .pushReplacement(
                          MaterialPageRoute(
                            builder: ((context) {
                              return OTPSignInSuccessful();
                            }),
                          ),
                        );
                      } else if (widget.type == "address") {
                        setState(() {
                          _isLoading = false;
                        });
                        addressesBloc.add(
                          AddNewAddress(widget.body!),
                        );
                        Future.delayed(const Duration(seconds: 1), () {
                          Navigator.of(context).pop();
                          Navigator.of(context).pop();
                        });
                      }
                    } else if (state is VerifyOtpError) {
                      setState(() {
                        _isLoading = false;
                      });
                      ShowSnackBar.showSnackBar(context, state.error);
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      children: [
                        OtpTextField(
                          numberOfFields: 6,
                          borderColor: AppColors.kgrey77,
                          focusedBorderColor: AppColors.kgrey77,
                          styles: [
                            createStyle(AppColors.accentPurpleColor),
                            createStyle(AppColors.accentPurpleColor),
                            createStyle(AppColors.accentPurpleColor),
                            createStyle(AppColors.accentPurpleColor),
                            createStyle(AppColors.accentPurpleColor),
                            createStyle(AppColors.accentPurpleColor),
                          ],
                          showFieldAsBox: false,
                          borderWidth: 4.0,

                          //runs when every textfield is filled
                          onSubmit: (String verificationCode) {
                            verificationCodee = verificationCode;
                          },
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        BlocListener<VerifyOtpBloc, VerifyOtpState>(
                          bloc: verifyOtpBloc,
                          listener: (context, state) {
                            if (state is VerifyLoading) {
                            } else if (state is VerifySuccess) {
                              if (widget.type == "forgotpassword") {
                                // nextScreen(context, Update);
                              }
                            } else if (state is VerifyOtpError) {}
                          },
                          child: RegistrationPhaseButton(
                            ontap: () async {
                              if (verificationCodee.length < 6) {
                                ShowSnackBar.showSnackBar(
                                    context, "Please Enter valid OTP",
                                    error: true);
                              } else {
                                verifyOtpBloc.add(
                                  SendOTPToVeify(
                                    countryId: '217',
                                    otp: verificationCodee,
                                    phone: widget.phoneNumber,
                                    type: widget.type,
                                  ),
                                );
                              }
                            },
                            title: "Validate OTP",
                            color: AppColors.kred,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                size3,
                countdownTimer.inSeconds == 0
                    ? Text(
                        "OTP Expired",
                        style: sans12.copyWith(color: AppColors.kred),
                      )
                    : Text(
                        "OTP Expires in: ${countdownTimer.inSeconds} Seconds",
                        style: sans12.copyWith(color: AppColors.kred),
                      ),
                size2,
                BlocListener<SendOtpBloc, SendOtpState>(
                  bloc: sendOtpBloc,
                  listener: (context, state) {
                    if (state is SendOtpSuccess) {
                      countdownTimer = const Duration(seconds: 300);
                      timer =
                          Timer.periodic(const Duration(seconds: 1), (timer) {
                        setState(() {
                          countdownTimer =
                              countdownTimer - const Duration(seconds: 1);
                        });
                        if (countdownTimer.inSeconds == 0) {
                          timer.cancel();
                        }
                      });
                    }
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Didn't receive the OTP Code? ",
                      style: sans11.copyWith(
                        color: AppColors.kgrey77,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Resend OTP',
                          style: sans11.copyWith(color: AppColors.kblue),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              if (countdownTimer.inSeconds == 0) {
                                sendOtpBloc.add(SendOTPNow(
                                    phone: widget.phoneNumber,
                                    countryId: '217',
                                    type: 'login'));
                              } else {
                                ShowSnackBar.showSnackBar(context,
                                    "Please wait ${countdownTimer.inSeconds} seconds to request new OTP");
                              }
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                size2,

                size2,
                Text(
                  "Already have a verified account?",
                  style: sans12light,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Log in instead! ",
                    style: sans12.copyWith(color: AppColors.kEmailButtonBlue),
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
                // const SignUpGuestWidget(),
              ],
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
      )),
    );
  }
}
