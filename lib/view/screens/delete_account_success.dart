/*
 * File: delete_account_success.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import 'delete_account.dart';

class DeleteAccountSuccessScreen extends StatefulWidget {
  String? cartId;

  DeleteAccountSuccessScreen({super.key, this.cartId = ''});

  @override
  State<DeleteAccountSuccessScreen> createState() =>
      _DeleteAccountSuccessScreenState();
}

class _DeleteAccountSuccessScreenState
    extends State<DeleteAccountSuccessScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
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
            CustomNameBar(title: "DELETE ACCOUNT"),
            size2,
            Padding(
              padding: padding5,
              child: Text("Deleting your account", style: sans12light),
            ),
            size2,
            Padding(padding: padding5, child: const Divider()),
            Padding(
              padding: padding5,
              child: Text(
                  "Account deletion is a permanent and irreversible action. When you choose this option, your account, along with all associated data, will be entirely removed from our system. There's no turning back, and your account and its contents cannot be restored. Use this option only if you're absolutely certain about parting ways with our platform for good. We're here to assist you with either choice, but please make your selection carefully, keeping in mind that deletion is a one-way journey.",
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
                "Account deletion is a permanent action.",
                "Your account, along with all associated data, will be irreversibly removed from our system.",
                "Once deleted, there is no way to recover your account or its contents.",
                "Use this option if you're absolutely sure you want to bid farewell to our platform.",
              ]),
            ),
            size2,
            Padding(
              padding: padding5,
              child: Container(
                padding: EdgeInsets.all(2.h),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.kgreen),
                    borderRadius: BorderRadius.circular(1.h)),
                child: Column(
                  children: [
                    Text(
                      "Deletion Request Submitted",
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 14.sp,
                          color: AppColors.greenColor,
                          fontWeight: FontWeight.bold),
                    ),
                    size1,
                    Text(
                        "Your account deletion request has been received and you will be logged out after this request is processed. Please contact customer support within 24 hours if you decide to keep your account or request more information.  ",
                        textAlign: TextAlign.center,
                        style: sans10),
                  ],
                ),
              ),
            ),
            size3,
            Padding(
              padding: padding5,
              child: Text(
                "Disclaimer",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    color: AppColors.kgrey77,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp),
              ),
            ),
            Padding(
              padding: padding5,
              child: Text(
                "Please be advised that eZkrt is legally required or entitled to retain some types of data, such as order history. We do this in line with applicable laws including for tax and accounting and fraud prevention purposes.",
                style: sans10,
              ),
            ),
            size5,
          ],
        ),
      )),
    );
  }
}
