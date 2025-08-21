// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../Api Services/Api Header/api_header.dart';
import '../../../Utils/app_colors.dart';

class AllCategoriesList extends StatelessWidget {
  final List? categorieslist;
  final List? categorieslistNames;
  const AllCategoriesList({
    super.key,
    required this.categorieslist,
    this.categorieslistNames,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          // shrinkWrap: true,
          // scrollDirection: Axis.horizontal,

          alignment: WrapAlignment.start,
          runSpacing: 1.h,
          spacing: 2.w,
          children: [
            for (int i = 0; i < categorieslist!.length; i++)
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                      backgroundColor: AppColors.kyellow,
                      radius: 2.h,
                      child: Image.network(
                        categorieslist![i].imageUrl,
                        headers: {
                          'content-type': 'application/json',
                          'authorization': basicAuth,
                          'Installation-Id': sharedPreferencesService
                              .getString('installationId')
                        },
                      )),
                  SizedBox(
                      width: 16.w,
                      child: Text(
                        // categoryNames[i],
                        categorieslist![i].title,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Calibri',
                          fontSize: 9.sp,
                        ),
                      ))
                ],
              ),
          ],
        ),

        // ),

        const Row(
          children: [],
        )
      ],
    );
  }
}
