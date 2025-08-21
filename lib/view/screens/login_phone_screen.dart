/*
 * File: login_phone_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Bloc/send%20OTP%20Bloc/send_otp_bloc.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/Registration/signup_guest_widget.dart';
import 'package:ezkrt/view/screens/otp_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/registration_phase_button.dart';

class PhoneSignUpScreen extends StatefulWidget {
 
  PhoneSignUpScreen( {super.key});
  @override
  State<PhoneSignUpScreen> createState() => _PhoneSignUpScreenState();
}

class _PhoneSignUpScreenState extends State<PhoneSignUpScreen> {
  TextEditingController phoneController = TextEditingController();
  SendOtpBloc sendOtpBloc = SendOtpBloc();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    // phoneController.text = "582806168";
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                size5,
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
                    ],
                  ),
                ),

                Center(
                  child: Image.asset(
                    "assets/icons/ezkrt_logo.png",
                    // height: 10.h,
                    // width: 44.w,
                    height: 21.h,
                    width: 44.w,
                  ),
                ),
                size3,
                Text(
                  "Login to Your Account!",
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
                  "Your best online shopping experience\n is just a few steps away!",
                  style: TextStyle(
                      fontFamily: 'Calibri',
                      fontSize: 11.sp,
                      color: AppColors.kgrey77),
                  textAlign: TextAlign.center,
                ),
                size3,
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 7.w,
                  ),
                  child: Container(
                    padding: EdgeInsets.fromLTRB(5.w, 2.h, 0, 1.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color:
                              AppColors.kgrey77, // Set the underline color here
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.phone_sharp,
                          color: AppColors.kgrey,
                        ),
                        SizedBox(
                          width: 3.w,
                        ),
                        Text(
                          "+971 ",
                          style: sans12,
                        ),
                        Expanded(
                          child: TextField(
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(9)
                            ],
                            style: sans12,
                            keyboardType: TextInputType.number,
                            scrollPadding: EdgeInsets.zero,
                            controller: phoneController,
                            onSubmitted: (val) {},
                            onChanged: (value) {},
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding:
                                  EdgeInsets.fromLTRB(0, 0, 0, 0.3.h),
                              hintText: _focusNode.hasFocus
                                  ? "   Enter Phone Number"
                                  : "Enter Phone Number",
                              hintStyle: sans11,
                              focusedErrorBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  height: 4.h,
                ),
                BlocListener<SendOtpBloc, SendOtpState>(
                  bloc: sendOtpBloc,
                  listener: (context, state) {
                    if (state is SendOTPLoading) {
                    } else if (state is SendOtpSuccess) {
                      nextScreen(
                          context,
                          OTPScreen(
                            phoneNumber: phoneController.text,
                            type: "login",
                          ));
                    } else if (state is SendOtpError) {
                      ShowSnackBar.showSnackBar(context, state.error);
                    }
                  },
                  child: RegistrationPhaseButton(
                      ontap: () {
                        FocusScope.of(context).unfocus();
                        sendOtpBloc.add(
                          SendOTPNow(
                              phone: phoneController.text,
                              countryId: '217',
                              type: 'login'),
                        );
                      },
                      title: "Send OTP",
                      color: AppColors.kEmailButtonBlue),
                ),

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
                size3,
                const SignUpGuestWidget(),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     Icon(
                //       Icons.headset_mic,
                //       size: 15.sp,
                //     ),
                //     SizedBox(
                //       width: 1.w,
                //     ),
                //     InkWell(
                //       onTap: () {
                //         pushScreen(context, screen: const FaqsScreen());
                //       },
                //       child: Text(
                //         " Need Help?",
                //         style: TextStyle(
                //             fontFamily: 'Calibri',
                //             color: AppColors.kgrey77,
                //             fontSize: 12.sp),
                //       ),
                //     ),
                //   ],
                // ),
                // const SignUpGuestWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
