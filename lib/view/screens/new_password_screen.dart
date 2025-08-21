// ignore_for_file: must_be_immutable
/*
 * File: new_password_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:22/10/2024.
 */

// Your Dart code goes here
import 'dart:async';
import 'dart:io';

import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/Registration/registration_phase_button.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/password_updated_successfully_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_strings.dart';

@immutable
class SetNewPasswordScreen extends StatefulWidget {
  final String token;

  const SetNewPasswordScreen({super.key, required this.token});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  late List<TextStyle?> otpTextStyles;
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmNewPasswordController =
      TextEditingController();
  bool _isLoading = false;
  bool _obscure = true;
  bool _obscureConfirm = false;
  @override
  Widget build(BuildContext context) {
    TextStyle? createStyle(Color color) {
      ThemeData theme = Theme.of(context);
      return theme.textTheme.displaySmall?.copyWith(color: color);
    }

    otpTextStyles = [
      createStyle(AppColors.accentPurpleColor),
    ];
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 5.w,
            ),
            child: SingleChildScrollView(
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
                      height: 10.h,
                      width: 44.w,
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  Padding(
                    padding: padding5,
                    child: Text(
                      "Set a new password for your account so you can access the app and all the features",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 10.sp,
                          color: AppColors.kgrey77),
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Padding(
                    padding: padding5,
                    child: TextField(
                      controller: _newPasswordController,
                      obscureText: _obscure,
                      decoration: InputDecoration(
                          hintText: "Enter New Password",
                          hintStyle: TextStyle(
                              fontFamily: 'Calibri',
                              color: AppColors.kgrey77,
                              fontSize: 11.sp),
                          prefixIcon: Icon(
                            Icons.lock_outline_rounded,
                            size: 12.sp,
                          ),
                          suffixIcon: InkWell(
                            onTap: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                            child: Icon(
                              Icons.remove_red_eye,
                              size: 12.sp,
                            ),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Padding(
                    padding: padding5,
                    child: TextField(
                      controller: _confirmNewPasswordController,
                      obscureText: _obscureConfirm,
                      decoration: InputDecoration(
                        hintText: "Confirm New Password",
                        hintStyle: TextStyle(
                          color: AppColors.kgrey77,
                          fontSize: 11.sp,
                          fontFamily: 'Calibri',
                        ),
                        prefixIcon: Icon(
                          Icons.lock_outline_rounded,
                          size: 12.sp,
                        ),
                        suffixIcon: InkWell(
                          onTap: () {
                            _obscure = !_obscure;
                            setState(() {
                              _obscureConfirm = !_obscureConfirm;
                            });
                          },
                          child: Icon(
                            Icons.remove_red_eye,
                            size: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                  size1,
                  Padding(
                    padding: padding5,
                    child: Text(
                      "Passwords should be of minimum 8 characters, a mix of upper and lowercase letters, numbers, and special characters",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 10.sp,
                          color: AppColors.kgrey77),
                    ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  RegistrationPhaseButton(
                    ontap: () {
                      FocusScopeNode currentFocus = FocusScope.of(context);

                      // FocusManager.instance.primaryFocus?.unfocus();
                      if (!currentFocus.hasPrimaryFocus) {
                        currentFocus.unfocus();
                      }

                      if (_newPasswordController.text.isEmpty ||
                          _confirmNewPasswordController.text.isEmpty) {
                        ShowSnackBar.showSnackBar(context,
                            'Password or confirm password is missing. Please fill in both fields.');
                      } else if (_newPasswordController.text.isEmpty !=
                          _confirmNewPasswordController.text.isEmpty) {
                        ShowSnackBar.showSnackBar(
                            context, 'Passwords do not match');
                      } else {
                        Map<String, String> body = {
                          'new_password': _newPasswordController.text,
                          'confirm_password': _confirmNewPasswordController.text
                        };
                        _resetPassword(body, widget.token, context);
                      }
                    },
                    title: "Reset Password",
                    color: AppColors.kEmailButtonBlue,
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Text(
                    "Create a new password to be able to sign-in and access the app features",
                    textAlign: TextAlign.center,
                    style: sans12light,
                  ),
                  size3,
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
      )),
    );
  }

  _resetPassword(
      Map<String, String> body, String token, BuildContext context) async {
    var request = http.MultipartRequest(
        'POST', Uri.parse(baseUrl + resetPasswordEndPoint));
    request.fields.addAll(body);

    request.headers.addAll({
      'Content-Type': 'application/json',
      'Installation-Id': '5R3sJiQdptceqclP65826d4406d03',
      'Authorization': 'Bearer $token',
      // 'Authorization': productionAuth,
    });
    try {
      setState(() {
        _isLoading = true;
      });
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        setState(() {
          _isLoading = false;
        });

        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    const PasswordUpdatedSuccessfullyScreen()),
            (route) => false);
      } else {
        setState(() {
          _isLoading = false;
        });
        ShowSnackBar.showSnackBar(context, response.reasonPhrase.toString());
      }
    } on SocketException {
      setState(() {
        _isLoading = false;
      });
      ShowSnackBar.showSnackBar(
          context, 'Network Problem, Please Check Internet');
    } on TimeoutException {
      setState(() {
        _isLoading = false;
      });
      ShowSnackBar.showSnackBar(context, 'Request Timed Out');
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ShowSnackBar.showSnackBar(context, e.toString());
    }
  }
}
