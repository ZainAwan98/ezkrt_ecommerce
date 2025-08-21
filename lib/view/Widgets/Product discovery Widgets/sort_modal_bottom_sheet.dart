/*
 * File: sort_modal_bottom_sheet.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

Future<void> bottonSheet(BuildContext context) {
  return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
            height: 45.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      "Filters",
                      style: sans12light,
                    ),
                    trailing: Text(
                      "Clear all",
                      style: sans12light,
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(
                      "Category",
                      style: sans12light,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) =>
                      //             FilterScreen(title: "sort ")));
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(
                      "Brand",
                      style: sans12light,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(
                      "Color",
                      style: sans12light,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(
                      "Size",
                      style: sans12light,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                  const Divider(),
                ],
              ),
            ));
      });
}
