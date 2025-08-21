import 'package:ezkrt/Bloc/Forgot%20Password/forgot_password_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/screens/recover_link_sent_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/registration_phase_button.dart';
import '../Widgets/Registration/signup_guest_widget.dart';

class RecoverwithEmailScreen extends StatefulWidget {
  PersistentTabController persistentTabController = PersistentTabController();
  RecoverwithEmailScreen(this.persistentTabController, {super.key});

  @override
  State<RecoverwithEmailScreen> createState() => _RecoverwithEmailScreenState();
}

class _RecoverwithEmailScreenState extends State<RecoverwithEmailScreen> {
  ForgotPasswordBloc forgotPasswordBloc = ForgotPasswordBloc();
  TextEditingController emailController = TextEditingController();
  bool _isLoading = false;
  // TextEditingController passwordController = TextEditingController();

  bool isValidEmail(String email) {
    RegExp emailRegExp =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegExp.hasMatch(email);
  }

  @override
  void initState() {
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
                        "assets/icons/ezkrt_logo.png",
                        height: 21.h,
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
                      padding: padding9,
                      child: TextField(
                        controller: emailController,
                        onSubmitted: (val) {
                          if (val == "abc") {}
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r' ')),
                        ],
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.fromLTRB(0, 1.2.h, 0, 0),
                          hintText: "Enter Your email",
                          hintStyle: sans9,
                          helperStyle: TextStyle(
                            fontSize: 11.sp,
                            fontFamily: 'Calibri',
                          ),
                          errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kred)),
                          prefixIcon: Icon(
                            Icons.mail,
                            size: 15.sp,
                          ),
                        ),
                      ),
                    ),
                    // TextFormField(),
                    SizedBox(
                      height: 5.h,
                    ),
                    BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
                      bloc: forgotPasswordBloc,
                      listener: (context, state) {
                        if (state is ForgotPasswordLoading) {
                          setState(() {
                            _isLoading = true;
                          });
                        } else if (state is ForgotPasswordSuccess) {
                          setState(() {
                            _isLoading = false;
                          });
                          nextScreen(
                              context,
                              RecoverLinkSentScreen(
                                  widget.persistentTabController));
                        } else if (state is ForgotPasswordError) {
                          setState(() {
                            _isLoading = false;
                          });
                          ShowSnackBar.showSnackBar(context, state.error);
                        }
                      },
                      builder: (context, state) {
                        return RegistrationPhaseButton(
                          ontap: () {
                            if (isValidEmail(emailController.text) == false) {
                              ShowSnackBar.showSnackBar(context,
                                  'Please enter a valid email address');
                            } else {
                              forgotPasswordBloc.add(
                                ResetPasswordEvent(
                                    emailController.text, 'email', '217'),
                              );
                            }
                          },
                          title: "Send Link",
                          color: AppColors.kEmailButtonBlue,
                        );
                      },
                    ),

                    SizedBox(
                      height: 3.h,
                    ),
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
