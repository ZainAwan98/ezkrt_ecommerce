/*
 * File: recover_with_mobile_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here

import 'package:ezkrt/Bloc/send%20OTP%20Bloc/send_otp_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/otp_screen.dart';
import 'package:ezkrt/view/screens/recover_link_sent_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Bloc/Forgot Password/forgot_password_bloc.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/snackbar.dart';
import '../Widgets/Registration/registration_phase_button.dart';
import '../Widgets/Registration/signup_guest_widget.dart';

class RecoverWithMobileScreen extends StatefulWidget {
  PersistentTabController persistentTabController = PersistentTabController();
  RecoverWithMobileScreen(this.persistentTabController, {super.key});
  @override
  State<RecoverWithMobileScreen> createState() =>
      _RecoverWithMobileScreenState();
}

class _RecoverWithMobileScreenState extends State<RecoverWithMobileScreen> {
  ForgotPasswordBloc forgotPasswordBloc = ForgotPasswordBloc();
  TextEditingController phoneController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final SendOtpBloc _sendOtpBloc = SendOtpBloc();
  bool _isLoading = false;
  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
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
                        height: 10.h,
                        width: 44.w,
                      ),
                    ),
                    size5,
                    Text(
                      "Recover Your Account!",
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.kgrey77),
                    ),
                    SizedBox(
                      height: 1.h,
                    ),
                    Padding(
                      padding: padding9,
                      child: RichText(
                        text: TextSpan(
                          text: "",
                          children: <TextSpan>[
                            TextSpan(
                                text: 'An',
                                style: sans10.copyWith(color: AppColors.kgrey)),
                            TextSpan(
                                text: ' One time Password (OTP) ',
                                style: sans10.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.kgrey77)),
                            TextSpan(
                                text:
                                    'Verification Code will be sent to your phone.',
                                style: sans10.copyWith(
                                  color: AppColors.kgrey77,
                                )),
                          ],
                        ),
                      ),
                    ),
                    size3,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 7.w),
                      child: TextField(
                        focusNode: _focusNode,
                        keyboardType: TextInputType.number,
                        maxLength: 9,
                        style: sans10,
                        scrollPadding: EdgeInsets.zero,
                        controller: phoneController,
                        onSubmitted: (val) {
                          if (val == "abc") {}
                        },
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding: EdgeInsets.fromLTRB(0, 1.h, 0, 0),
                            child: Icon(
                              Icons.phone_sharp,
                              color: AppColors.kgrey,
                            ),
                          ),
                          contentPadding:
                              EdgeInsets.fromLTRB(2.w, 2.5.h, 2.w, 0),
                          hintText: _focusNode.hasFocus
                              ? "   Enter Phone Number"
                              : "Enter Phone Number",
                          hintStyle: sans10light,
                          focusedErrorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kred)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kgrey)),
                          errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kred)),
                          prefix: _focusNode.hasFocus
                              ? Text(
                                  "+971",
                                  style: sans10,
                                )
                              : null,
                          prefixStyle: sans10,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
                      bloc: forgotPasswordBloc,
                      listener: (context, state) {
                        if (state is ForgotPasswordLoading) {
                        } else if (state is ForgotPasswordSuccess) {
                          nextScreen(
                            context,
                            RecoverLinkSentScreen(
                                widget.persistentTabController),
                          );
                        } else if (state is ForgotPasswordError) {
                          ShowSnackBar.showSnackBar(context, state.error);
                        }
                      },
                      builder: (context, state) {
                        return RegistrationPhaseButton(
                            ontap: () {
                              _sendOtpBloc.add(SendOTPNow(
                                  phone: phoneController.text,
                                  countryId: '217',
                                  type: 'forgotpassword'));
                            },
                            title: "Send OTP",
                            color: AppColors.redButton);
                      },
                    ),
                    size2,
                    RichText(
                      text: TextSpan(
                        text: "Got Your Password? ",
                        style: sans11.copyWith(
                          color: AppColors.kgrey77,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pop(context);
                                },
                              text: 'Login Instead',
                              style: sans11.copyWith(color: AppColors.kblue)),
                        ],
                      ),
                    ),
                    size5,
                    BlocListener<SendOtpBloc, SendOtpState>(
                      bloc: _sendOtpBloc,
                      listener: (context, state) {
                        if (state is SendOTPLoading) {
                          setState(() {
                            _isLoading = true;
                          });
                        } else if (state is SendOtpSuccess) {
                          setState(() {
                            _isLoading = false;
                          });
                          nextScreen(
                              context,
                              OTPScreen(
                                phoneNumber: phoneController.text,
                                type: "forgotpassword",
                              ));
                        } else if (state is SendOtpError) {
                          setState(() {
                            _isLoading = false;
                          });
                          ShowSnackBar.showSnackBar(context, state.error);
                        }
                      },
                      child: Container(),
                    ),
                    size5,
                    const SignUpGuestWidget(),
                  ],
                ),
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
              : Container(),
        ],
      ),
    );
  }
}
