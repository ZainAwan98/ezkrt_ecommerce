import 'dart:developer';

import 'package:ezkrt/Bloc/CustomerProfile%20Bloc/customer_profile_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:ezkrt/view/screens/otp_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/Api Response/home_page_call.dart';
import '../../Api Services/api_urls.dart';
import '../../Models/gender_response_model.dart';
import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import '../Widgets/Cart Widgets/logo_and_back_arrow_widget.dart';

class ProfileScreen extends StatefulWidget {
  PersistentTabController navController;

  ProfileScreen({super.key, required this.navController});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  CustomerProfileBloc customerProfileBloc = CustomerProfileBloc();
  int gender = 1;
  GenderResponseModel genderResponseModel = GenderResponseModel();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscure = true;
  bool isLoading = true;
  Map<String, String>? sentbody;
  bool obscureConfirm = true;
  TextEditingController confirmPasswordController = TextEditingController();
  bool otpVerified = false;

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
    } catch (e) {}
    return genderResponseModel;
  }

  @override
  void initState() {
    getGenderList();
    customerProfileBloc.add(GetCustomerProfile(context));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const LogoAndBackWidget(),
              BlocConsumer<CustomerProfileBloc, CustomerProfileState>(
                  bloc: customerProfileBloc,
                  listener: (context, state) {
                    if (state is CustomerProfileSuccess) {
                      gender = int.parse(
                          state.customerProfileModel.data!.idGender.toString());
                      firstNameController.text =
                          state.customerProfileModel.data!.firstname.toString();
                      lastNameController.text =
                          state.customerProfileModel.data!.lastname.toString();
                      mobileController.text = state
                          .customerProfileModel.data!.phoneMobile
                          .toString();
                      emailController.text =
                          state.customerProfileModel.data!.email.toString();
                    } else if (state is UpdateProfileSuccess) {
                      if (otpVerified) {
                        otpVerified = false;
                      } else {
                        ShowSnackBar.showSnackBar(context,
                            state.customerProfileModel.message.toString());
                        pushWithNavBar(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OTPScreen(
                                  body: sentbody,
                                  phoneNumber: mobileController.text,
                                  type: "update-profile",
                                  isFromProfileScreen: true),
                            )).then((body) {
                          if (kDebugMode) {
                            log("dot then chalaaaa");
                          }
                          if (body!['verified'] == '1') {
                            otpVerified = true;
                            customerProfileBloc.add(
                              UpdateCustomerProfile(body),
                            );
                          } else {}
                        });
                      }
                    } else if (state is CustomerProfileError) {
                      ShowSnackBar.showSnackBar(context, state.error);
                      customerProfileBloc.add(GetCustomerProfile(context));
                    }
                  },
                  buildWhen: (previous, current) {
                    return current is CustomerProfileSuccess ? true : false;
                  },
                  builder: (context, state) {
                    if (state is CustomerProfileLoading) {
                      return Column(
                        children: [
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                          Text(
                            "Loading...",
                            style: sans12light,
                          )
                        ],
                      );
                    } else if (state is CustomerProfileSuccess) {
                      return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              color: AppColors.kwhite,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      size2,
                                      Text(
                                        "${state.customerProfileModel.data!.firstname} ${state.customerProfileModel.data!.lastname}",
                                        style: sans12bold,
                                      ),
                                      Text(
                                        state.customerProfileModel.data!.email
                                            .toString(),
                                        style: sans12light.copyWith(
                                            color: AppColors.kblue),
                                      ),
                                      size1,
                                      Text(
                                          "Here you can edit your personal details. When you’re done, click save. ",
                                          style: sans12light),
                                      size1
                                    ]),
                              ),
                            ),
                            CustomNameBar(
                                title:
                                    "Your Personal Information ".toUpperCase()),
                            size2,
                            Container(
                              color: AppColors.kwhite,
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5.w),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Gender",
                                        style: TextStyle(
                                            fontFamily: 'Calibri',
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.kgrey77),
                                      ),
                                      genderResponseModel.data == null
                                          ? const SizedBox()
                                          : Row(
                                              children: [
                                                for (int i = 0;
                                                    i <
                                                        genderResponseModel
                                                            .data!
                                                            .genders!
                                                            .length;
                                                    i++)
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Radio(
                                                          activeColor:
                                                              AppColors.kblue,
                                                          overlayColor:
                                                              WidgetStateProperty
                                                                  .all(AppColors
                                                                      .kgrey77),
                                                          value: int.parse(
                                                              genderResponseModel
                                                                  .data!
                                                                  .genders![i]
                                                                  .idGender
                                                                  .toString()),
                                                          groupValue: gender,
                                                          onChanged: (s) {
                                                            setState(() {
                                                              gender = int.parse(
                                                                  genderResponseModel
                                                                      .data!
                                                                      .genders![
                                                                          i]
                                                                      .idGender!);
                                                            });
                                                          }),
                                                      i == 2
                                                          ? SizedBox(
                                                              width: 25.w,
                                                              child: Text(
                                                                genderResponseModel
                                                                    .data!
                                                                    .genders![i]
                                                                    .name
                                                                    .toString(),
                                                                style:
                                                                    sans12light,
                                                              ),
                                                            )
                                                          : Text(
                                                              genderResponseModel
                                                                  .data!
                                                                  .genders![i]
                                                                  .name
                                                                  .toString(),
                                                              style:
                                                                  sans12light,
                                                            ),
                                                    ],
                                                  ),
                                              ],
                                            ),
                                      Row(
                                        children: [
                                          Text(
                                            "First Name ",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            "*",
                                            style: sans12bold.copyWith(
                                                color: AppColors.kred),
                                          ),
                                        ],
                                      ),
                                      TextField(
                                        style: sans12,
                                        controller: firstNameController,
                                        onSubmitted: (val) {
                                          if (val == "abc") {}
                                        },
                                        decoration: InputDecoration(
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.kgrey77),
                                          ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors
                                                    .kgrey77), // Set the underline color here
                                          ),
                                          isDense: true,
                                        ),
                                      ),
                                      size3,
                                      Row(
                                        children: [
                                          Text(
                                            "Last Name ",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            "*",
                                            style: sans12bold.copyWith(
                                                color: AppColors.kred),
                                          ),
                                        ],
                                      ),

                                      TextField(
                                        style: sans12,
                                        controller: lastNameController,
                                        onSubmitted: (val) {
                                          if (val == "abc") {}
                                        },
                                        decoration: InputDecoration(
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.kgrey77),
                                          ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors
                                                    .kgrey77), // Set the underline color here
                                          ),
                                          isDense: true,
                                        ),
                                      ),
                                      size3,
                                      Row(
                                        children: [
                                          Text(
                                            "Mobile Number ",
                                            style: sans12bold,
                                          ),
                                          Text(
                                            "*",
                                            style: sans12bold.copyWith(
                                                color: AppColors.kred),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.fromLTRB(
                                                0, 2.h, 0, 0),
                                            child: Image.asset(
                                              'assets/icons/flag.png',
                                              height: 3.h,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 2.w,
                                          ),
                                          Expanded(
                                            child: Container(
                                              padding: EdgeInsets.fromLTRB(
                                                  5.w, 2.h, 0, 0),
                                              decoration: BoxDecoration(
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: AppColors
                                                        .kgrey77, // Set the underline color here
                                                  ),
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  Text(
                                                    "+971 ",
                                                    style: sans12,
                                                  ),
                                                  Expanded(
                                                    child: TextField(
                                                      style: sans12,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      scrollPadding:
                                                          EdgeInsets.zero,
                                                      controller:
                                                          mobileController,
                                                      onSubmitted: (val) {},
                                                      onChanged: (value) {
                                                        setState(() {
                                                          mobileController
                                                              .text = value;
                                                        });
                                                      },
                                                      decoration:
                                                          InputDecoration(
                                                        isDense: true,
                                                        contentPadding:
                                                            EdgeInsets.fromLTRB(
                                                                0, 0, 0, 0.3.h),
                                                        hintText: "",
                                                        hintStyle: sans9,
                                                        focusedErrorBorder:
                                                            InputBorder.none,
                                                        focusedBorder:
                                                            InputBorder.none,
                                                        errorBorder:
                                                            InputBorder.none,
                                                        enabledBorder:
                                                            InputBorder.none,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      size3,
                                      Text(
                                        "Password",
                                        style: sans12bold,
                                      ),
                                      TextField(
                                        style: sans12light.copyWith(
                                            color: Colors.black),
                                        controller: passwordController,
                                        obscureText: obscureConfirm,
                                        decoration: InputDecoration(
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.kgrey77),
                                          ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors
                                                    .kgrey77), // Set the underline color here
                                          ),
                                          isDense: true,
                                          contentPadding: EdgeInsets.fromLTRB(
                                              0, 1.8.h, 0, 0),
                                          hintText: "*********",
                                          suffixIcon: InkWell(
                                            splashColor: Colors.transparent,
                                            onTap: () {
                                              setState(() {
                                                obscureConfirm =
                                                    !obscureConfirm;
                                              });
                                            },
                                            child: Icon(
                                              size: 14.sp,
                                              Icons.remove_red_eye,
                                              color: obscure
                                                  ? AppColors.kblack
                                                  : AppColors.kblue,
                                            ),
                                          ),
                                        ),
                                      ),
                                      size3,
                                      Text(
                                        "Confirm Password",
                                        style: sans12bold,
                                      ),
                                      TextField(
                                        style: sans12light.copyWith(
                                            color: Colors.black),
                                        controller: confirmPasswordController,
                                        obscureText: obscure,
                                        decoration: InputDecoration(
                                            focusedBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: AppColors.kgrey77),
                                            ),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: AppColors
                                                      .kgrey77), // Set the underline color here
                                            ),
                                            isDense: true,
                                            hintText: "*********",
                                            contentPadding: EdgeInsets.fromLTRB(
                                                0, 1.8.h, 0, 0),
                                            suffixIcon: InkWell(
                                                splashColor: Colors.transparent,
                                                onTap: () {
                                                  setState(() {
                                                    obscure = !obscure;
                                                  });
                                                },
                                                child: Icon(
                                                  size: 14.sp,
                                                  Icons.remove_red_eye,
                                                  color: obscure
                                                      ? AppColors.kblack
                                                      : AppColors.kblue,
                                                ))),
                                      ),
                                      size4,
                                      InkWell(
                                        onTap: () {
                                          FocusScope.of(context).unfocus();

                                          if (firstNameController.text == "" ||
                                              lastNameController.text == "" ||
                                              mobileController.text == "") {
                                            ShowSnackBar.showSnackBar(context,
                                                "Enter all Mandatory (*)  fields",
                                                error: true);
                                          } else if (passwordController.text ==
                                                  "" &&
                                              confirmPasswordController.text ==
                                                  "") {
                                            setState(() {
                                              sentbody = {
                                                'firstname':
                                                    firstNameController.text,
                                                'lastname':
                                                    lastNameController.text,
                                                'id_country': "217",
                                                'phonenumber':
                                                    mobileController.text,
                                                'id_gender': gender.toString(),
                                                'email': emailController.text,
                                                'verified': '0',
                                              };
                                            });
                                            customerProfileBloc.add(
                                                UpdateCustomerProfile(
                                                    sentbody));
                                          } else if (passwordController.text !=
                                              confirmPasswordController.text) {
                                            ShowSnackBar.showSnackBar(context,
                                                "Passwords & Confirm password do not match",
                                                error: true);
                                          } else {
                                            setState(() {
                                              sentbody = {
                                                'firstname':
                                                    firstNameController.text,
                                                'lastname':
                                                    lastNameController.text,
                                                'id_country': "217",
                                                'phonenumber':
                                                    mobileController.text,
                                                'id_gender': gender.toString(),
                                                'email': emailController.text,
                                                'confirm_password':
                                                    passwordController.text,
                                                'new_password':
                                                    confirmPasswordController
                                                        .text,
                                                'verified': '0',
                                              };
                                            });
                                            customerProfileBloc.add(
                                              UpdateCustomerProfile(sentbody),
                                            );
                                          }
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          height: 6.h,
                                          width: 100.w,
                                          decoration: BoxDecoration(
                                            color: AppColors.kblue,
                                            borderRadius:
                                                BorderRadius.circular(5),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Save',
                                                // "Email Address",
                                                style: TextStyle(
                                                    color: AppColors.kwhite,
                                                    fontFamily: 'Calibri',
                                                    fontSize: SizerUtil
                                                                .deviceType ==
                                                            DeviceType.mobile
                                                        ? 15.sp
                                                        : 12.sp,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // ),
                                      size2,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                              pushScreen(context,
                                                  screen: const FaqsScreen());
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
                                      size3,
                                    ]),
                              ),
                            ),
                          ]);
                    } else if (state is CustomerProfileError) {
                      return Center(
                        child: SizedBox(
                          height: 90.h,
                          child: Center(
                              child: Text(
                            "Something went wrong, Please Try again later",
                            style: sans12light,
                          )),
                        ),
                      );
                    }
                    return Center(
                      child: SizedBox(
                        height: 90.h,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    );
                  }),
            ],
          ),
          // },
        ),
      ),
    );
  }
}
