// ignore_for_file: must_be_immutable
/*
 * File: delete_account.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Bloc/Addresses%20Bloc/addresses_bloc.dart';
import 'package:ezkrt/Bloc/Cart%20Bloc/cart_bloc.dart';
import 'package:ezkrt/Utils/navigation_funtions.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';
import 'delete_account_form.dart';

class DeleteDeactivateScreen extends StatefulWidget {
  String? cartId;

  DeleteDeactivateScreen({super.key, this.cartId = ''});

  @override
  State<DeleteDeactivateScreen> createState() => _DeleteDeactivateScreenState();
}

class _DeleteDeactivateScreenState extends State<DeleteDeactivateScreen> {
  AddressesBloc addressesBloc = AddressesBloc();
  CartBloc cartBloc = CartBloc();
  int selectedAddress = 0;

  @override
  void initState() {
    addressesBloc.add(GetAddressList(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            Container(
                color: AppColors.kprofileBackgroundColor,
                width: 100.w,
                height: 5.h,
                child: Padding(
                  padding: EdgeInsets.only(left: 5.w, top: 1.3.h),
                  child: Text("DELETE ACCOUNT", style: sans12bold),
                )),
            size2,
            Padding(
              padding: padding5,
              child: Text(
                "Deleting your account",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    color: AppColors.kgrey77,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp),
              ),
            ),
            size1,
            Padding(padding: padding5, child: const Divider()),
            size2,
            Padding(
              padding: padding5,
              child: Text(
                  "Account deletion is a permanent and irreversible action. When you choose this option, your account, along with all associated data, will be entirely removed from our system. There's no turning back, and your account and its contents cannot be restored. Use this option only if you're absolutely certain about parting ways with our platform for good. We're here to assist you with either choice, but please make your selection carefully, keeping in mind that deletion is a one-way journey.",
                  style: sans10),
            ),
            size2,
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
            BlueRectangleButton2(
                ontap: () {
                  nextScreen(context, DeleteAccountFormScreen());
                },
                title: "Request Deletion",
                color: AppColors.kred),
            size2,
            Padding(
              padding: padding5,
              child: Text(
                "Disclaimer",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    color: AppColors.kgrey77,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp),
              ),
            ),
            Padding(
              padding: padding5,
              child: Text(
                "Please be advised that eZkrt is legally required or entitled to retain some types of data, such as order history. We do this in line with applicable laws including for tax and accounting and fraud prevention purposes.",
                style: sans10,
              ),
            ),
          ],
        ),
      )),
    );
  }
}

class UnorderedList extends StatelessWidget {
  const UnorderedList(this.texts, {super.key});
  final List<String> texts;

  @override
  Widget build(BuildContext context) {
    var widgetList = <Widget>[];
    for (var text in texts) {
      // Add list item
      widgetList.add(UnorderedListItem(text));
      // Add space between items
      widgetList.add(const SizedBox(height: 5.0));
    }

    return Column(children: widgetList);
  }
}

class UnorderedListItem extends StatelessWidget {
  const UnorderedListItem(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text("• ", style: sans10),
        Expanded(
          child: Text(text, style: sans10),
        ),
      ],
    );
  }
}
