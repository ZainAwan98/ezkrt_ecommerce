/*
 * File: account_closure_main_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2023.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/navigation_funtions.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';
import 'deactivate_account.dart';
import 'delete_account.dart';

class AccountClosureScreen extends StatefulWidget {
  String? cartId;

  AccountClosureScreen({super.key, this.cartId = ''});

  @override
  State<AccountClosureScreen> createState() => _AccountClosureScreenState();
}

class _AccountClosureScreenState extends State<AccountClosureScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                  Appimages.ezkrt_logo,
                  height: 7.h,
                ),
              ],
            ),
          ),
          size2,
          CustomNameBar(
            title: AppStrings().accountClosure,
          ),
          size1,
          Padding(
            padding: padding5,
            child: Text(
              AppStrings()
                  .hereYouCanRequestToDeactivateYourAccountOrPermanentlyDelete,
              style: sans10,
            ),
          ),
          ListTile(
            onTap: () {
              nextScreen(context, AccountDeactivateScreen());
            },
            title: Text(
              AppStrings().deactivateAccount,
              style: sans12bold,
            ),
            leading: Icon(
              CupertinoIcons.playpause_fill,
              size: 18.sp,
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 10.sp,
            ),
          ),
          Padding(
            padding: padding5,
            child: const Divider(),
          ),
          ListTile(
            onTap: () {
              nextScreen(context, DeleteDeactivateScreen());
            },
            title: Text(
              AppStrings().deleteAccount,
              style: sans12bold,
            ),
            leading: Icon(
              Icons.do_not_disturb_outlined,
              size: 18.sp,
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 10.sp,
            ),
          ),
        ],
      )),
    );
  }
}
