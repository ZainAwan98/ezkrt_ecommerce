/*
 * File: account_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:27/05/2024.
*/

import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/profile_menu_screen.dart';
import 'package:ezkrt/view/screens/wishlist_screen.dart';
import 'package:ezkrt/view/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'registration_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(children: [
            Card(
              elevation: 1,
              child: ListTile(
                // contentPadding: EdgeInsets.zero,
                title: Text(
                  AppStrings().login,
                  style: sans12,
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginHomeScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              elevation: 1,
              child: ListTile(
                // contentPadding: EdgeInsets.zero,
                title: Text(
                  AppStrings().personalInformation,
                  style: sans12light,
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              elevation: 1,
              child: ListTile(
                title: Text(
                  AppStrings().myOrder,
                  style: sans12light,
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
              ),
            ),
            Card(
              elevation: 1,
              child: ListTile(
                title: Text(
                  AppStrings().creditSlips,
                  style: sans12light,
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
              ),
            ),
            Card(
              elevation: 1,
              child: ListTile(
                title: Text(
                  AppStrings().wishlist,
                  style: sans12light,
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>  WishListScreen()));
                },
              ),
            ),
            Card(
              elevation: 1,
              child: ListTile(
                title: Text(
                  AppStrings().profile,
                  style: sans12light,
                ),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ProfileMenuScreen()));
                },
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 10.sp,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
