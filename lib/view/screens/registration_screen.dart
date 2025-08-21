/*
 * File: registration_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:ezkrt/Bloc/Registration%20Bloc/registration_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/otp_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/Api Response/home_page_call.dart';
import '../../Api Services/api_urls.dart';
import '../../Models/gender_response_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Registration/registration_phase_button.dart';

// ignore: must_be_immutable
@immutable
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  RegistrationBloc registrationBloc = RegistrationBloc();
  GenderResponseModel genderResponseModel = GenderResponseModel();
  int gender = 0;
  bool checkBox = true;
  final FocusNode _mobileFocus = FocusNode();

  bool _isVisible = true;
  bool _isloading = false;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  getGenderList() async {
    try {
      var response = await http.get(
        Uri.parse(baseUrl + genderEndpoint),
        headers: ApiHeaders.apiHeaders,
      );
      setState(() {
        genderResponseModel = GenderResponseModel.fromJson(
          returnResponseJson(response),
        );
      });
    } catch (e) {
      log("Get Gender List Error $e");
    }

    return genderResponseModel;
  }

  bool isValidEmail(String email) {
    RegExp emailRegExp =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegExp.hasMatch(email);
  }

  @override
  void initState() {
    _mobileFocus.addListener(
      () {
        setState(() {});
      },
    );
    getGenderList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(title: const Text("Personal Information")),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: LayoutBuilder(
                  builder: (BuildContext ctx, BoxConstraints constraints) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      size2,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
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
                                  color: AppColors.kgrey77,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 15.w,
                            ),
                            SizedBox(
                              height: 12.h,
                              child: Image.asset(
                                "assets/icons/ezkrt_logo.png",
                              ),
                            ),
                          ],
                        ),
                      ),
                      size3,
                      Center(
                        child: Text(
                          "Register Your Account",
                          style: sans23.copyWith(
                              color: AppColors.kgrey77,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      size3,
                      Text(
                        "Gender",
                        style: TextStyle(
                            fontFamily: 'Calibri',
                            fontSize: 12.sp,
                            color: AppColors.kgrey77,
                            fontWeight: FontWeight.w600),
                      ),
                      genderResponseModel.data == null
                          ? const SizedBox()
                          : Row(
                              children: [
                                for (int i = 0;
                                    i <
                                        genderResponseModel
                                            .data!.genders!.length;
                                    i++)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 4.w,
                                        child: Radio(
                                            activeColor: AppColors.kblue,
                                            visualDensity:
                                                VisualDensity.compact,
                                            value: int.parse(genderResponseModel
                                                .data!.genders![i].idGender
                                                .toString()),
                                            groupValue: gender,
                                            onChanged: (s) {
                                              setState(() {
                                                gender = int.parse(
                                                    genderResponseModel.data!
                                                        .genders![i].idGender!);
                                              });
                                            }),
                                      ),
                                      SizedBox(
                                        width: 2.w,
                                      ),
                                      Text(
                                        genderResponseModel
                                            .data!.genders![i].name
                                            .toString(),
                                        style: sans10,
                                      ),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                      MainAccountTextWidget(
                        emailController: firstNameController,
                        hintText: "First Name",
                      ),
                      size1,
                      MainAccountTextWidget(
                        emailController: lastNameController,
                        hintText: "Last Name",
                      ),
                      Row(
                        children: [
                          Image.asset(
                            'assets/icons/flag.png',
                            height: 3.h,
                          ),
                          SizedBox(
                            width: 3.w,
                          ),
                          Expanded(
                            child: TextField(
                              maxLength: 9,
                              style: sans12light,
                              keyboardType: TextInputType.number,
                              // maxLength: 10,
                              scrollPadding: EdgeInsets.zero,
                              controller: mobileController,
                              focusNode: _mobileFocus,

                              onSubmitted: (val) {
                                if (val == "abc") {}
                              },
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'[0-9]')),
                              ],
                              decoration: InputDecoration(

                                  // isDense: true,
                                  contentPadding:
                                      const EdgeInsets.fromLTRB(0, 16, 8, 0),
                                  hintText: "Mobile Number",
                                  hintStyle: sans9,
                                  // hintStyle: TextStyle(color: AppColors.kgrey),
                                  focusedErrorBorder: UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: AppColors.kred)),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: AppColors.kblue)),
                                  errorBorder: UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: AppColors.kred)),
                                  prefixText: _mobileFocus.hasFocus
                                      ? "+971     "
                                      : null,
                                  prefixStyle: sans12light),
                            ),
                          ),
                        ],
                      ),
                      size1,
                      MainAccountTextWidget(
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r' ')),
                        ],
                        emailController: emailController,
                        hintText: "Email Address",
                        keyboardType: TextInputType.emailAddress,
                      ),
                      size1,
                      TextField(
                        controller: passwordController,
                        onSubmitted: (val) {
                          if (val == "abc") {}
                        },
                        keyboardType: TextInputType.emailAddress,
                        obscureText: _isVisible,
                        decoration: InputDecoration(
                          suffixIcon: Padding(
                            padding: EdgeInsets.fromLTRB(0, 2.h, 0, 0),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _isVisible = !_isVisible;
                                });
                              },
                              child: Icon(
                                Icons.remove_red_eye_sharp,
                                size: 13.sp,
                              ),
                            ),
                          ),
                          hintText: 'Password',
                          hintStyle: sans9,
                          helperStyle: const TextStyle(
                            fontFamily: 'Calibri',
                          ),
                          errorBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: AppColors.kred)),
                          // prefixIcon: const Icon(Icons.mail_outline_rounded),
                        ),
                      ),
                      size2,
                      SizedBox(
                        width: 80.w,
                        child: Text(
                          "Passwords should contain a minimum of 8 characters, using a mix of uppercase and lowercase letters, numbers, and special characters.",
                          style: sans8,
                        ),
                      ),
                      size1,
                      Row(
                        children: [
                          SizedBox(
                            width: 4.w,
                            child: Transform.scale(
                              scale: 0.8,
                              child: Checkbox(
                                  activeColor: AppColors.kblue,
                                  value: checkBox,
                                  onChanged: (s) {
                                    setState(() {
                                      checkBox = !checkBox;
                                    });
                                  }),
                            ),
                          ),
                          size3,
                          SizedBox(
                              width: 75.w,
                              child: Text(
                                "Subscribe to our newsletter & promotions",
                                style: sans10,
                              )),
                        ],
                      ),
                      size1,
                      Center(
                        child:
                            BlocListener<RegistrationBloc, RegistrationState>(
                          bloc: registrationBloc,
                          listener: (context, state) {
                            if (state is RegistrationInitial) {
                              setState(() {
                                _isloading = true;
                              });
                            } else if (state is RegistrationLoading) {
                              setState(() {
                                _isloading = true;
                              });
                            } else if (state is RegistrationSuccess) {
                              setState(() {
                                _isloading = false;
                              });
                              nextScreen(
                                  context,
                                  OTPScreen(
                                    phoneNumber: mobileController.text,
                                    type: 'register',
                                  ));
                            } else if (state is RegistrationError) {
                              setState(() {
                                _isloading = false;
                              });
                              ShowSnackBar.showSnackBar(context, state.error);
                            }
                          },
                          child: RegistrationPhaseButton(
                              ontap: () {
                                FocusScope.of(context).unfocus();
                                if (firstNameController.text == "" ||
                                    lastNameController.text == "" ||
                                    mobileController.text == "" ||
                                    emailController.text == "" ||
                                    passwordController.text == "") {
                                  ShowSnackBar.showSnackBar(
                                      context, "Enter all fields first ");
                                } else if (isValidEmail(emailController.text) ==
                                    false) {
                                  ShowSnackBar.showSnackBar(
                                      context, "Please enter a valid email");
                                } else {
                                  registrationBloc.add(
                                      RegistrationDataSendEvent(
                                          firstName: firstNameController.text,
                                          lastName: lastNameController.text,
                                          phone: mobileController.text,
                                          email: emailController.text.trim(),
                                          password: passwordController.text,
                                          countryId: '217',
                                          genderId: gender.toString(),
                                          psgdpr: '1'));
                                }
                              },
                              title: "Register",
                              color: AppColors.kEmailButtonBlue),
                        ),
                      ),
                      size3,
                      Padding(
                        padding: padding5,
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: "By Proceeding you agree to our ",
                            style: sans11.copyWith(
                              color: AppColors.kgrey77,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                  text: 'terms & conditions',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      _launchUrl("${baseUrl}cms&id=3");
                                    },
                                  style:
                                      sans11.copyWith(color: AppColors.kblue)),
                              TextSpan(text: ' and ', style: sans11),
                              TextSpan(
                                  text: 'privacy policy',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      _launchUrl("${baseUrl}cms&id=7");
                                    },
                                  style:
                                      sans11.copyWith(color: AppColors.kblue)),
                            ],
                          ),
                        ),
                      ),
                      size2,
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
                      size4,
                    ],
                  ),
                );
              }),
            ),
            _isloading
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

@immutable
class MainAccountTextWidget extends StatelessWidget {
  MainAccountTextWidget(
      {super.key,
      required this.emailController,
      required this.hintText,
      this.keyboardType,
      this.obscureText = false,
      this.inputFormatters});

  final TextEditingController emailController;
  final String hintText;
  TextInputType? keyboardType = TextInputType.text;
  bool obscureText = false;
  List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: emailController,
      onSubmitted: (val) {
        if (val == "abc") {}
      },
      inputFormatters: inputFormatters ?? [],
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: sans9,
        helperStyle: const TextStyle(
          fontFamily: 'Calibri',
        ),
        errorBorder:
            UnderlineInputBorder(borderSide: BorderSide(color: AppColors.kred)),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.kblue),
        ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.kred),
        ),
        // prefixIcon: const Icon(Icons.mail_outline_rounded),
      ),
    );
  }
}
