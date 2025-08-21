/*
 * File: expansion_tile_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ExpansionTileWidget extends StatelessWidget {
  final String title;
  final String subitle;
  const ExpansionTileWidget({
    super.key,
    required this.title,
    required this.subitle,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.symmetric(horizontal: 5.w),
      title: Text(
        title,
        style: sans12light,
      ),
      children: const [
        Divider(),
      ],
    );
  }
}
