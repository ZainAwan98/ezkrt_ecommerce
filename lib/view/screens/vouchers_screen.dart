/*
 * File: vouchers_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:dotted_border/dotted_border.dart';
import 'package:ezkrt/Bloc/Voucher%20Bloc/voucher_bloc.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/app_strings.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/text_styles.dart';

class VouchersScreen extends StatefulWidget {
  bool backButton;
  VouchersScreen({
    super.key,
    this.backButton = true,
  });

  @override
  State<VouchersScreen> createState() => _VouchersScreenState();
}

class _VouchersScreenState extends State<VouchersScreen> {
  VoucherBloc? voucherBloc = VoucherBloc();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      voucherBloc!.add(GetVoucherList());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      notificationPredicate: defaultScrollNotificationPredicate,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        return Future.delayed(const Duration(seconds: 1), () {
          voucherBloc!.add(GetVoucherList());
        });
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      widget.backButton
                          ? InkWell(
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
                            )
                          : const SizedBox(),
                      SizedBox(
                        width: 5.w,
                      ),
                      Image.asset(
                        "assets/icons/ezkrt_logo.png",
                        height: 7.h,
                      )
                    ],
                  ),
                ),
                size1,
                CustomNameBar(title: "Vouchers".toUpperCase()),
                size3,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Coupon Codes",
                    style: sans12bold,
                  ),
                ),
                size2,
                Padding(
                  padding: padding5,
                  child: Divider(
                    color: AppColors.kprofileBackgroundColor,
                  ),
                ),
                BlocBuilder<VoucherBloc, VoucherState>(
                  bloc: voucherBloc,
                  builder: (context, state) {
                    if (state is VoucherLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is GetVoucherError) {
                      return SizedBox(
                        height: 7.h,
                        child: Center(
                          child: Text(
                            AppStrings().noVoucherAvailable,
                            style: TextStyle(
                              color: AppColors.kgrey77,
                              fontSize: 12.sp,
                              fontFamily: 'Calibri',
                            ),
                          ),
                        ),
                      );
                    } else if (state is GetVoucherListSuccess) {
                      return state.voucherListModel.data!.discountList!.isEmpty
                          ? SizedBox(
                              height: 7.h,
                              child: Center(
                                child: Text(
                                  AppStrings().noVoucherAvailable,
                                  style: TextStyle(
                                    color: AppColors.kgrey77,
                                    fontSize: 12.sp,
                                    fontFamily: 'Calibri',
                                  ),
                                ),
                              ),
                            )
                          : Column(
                              children: [
                                for (int i = 0;
                                    i <
                                        state.voucherListModel.data!
                                            .discountList!.length;
                                    i++)
                                  VoucherWidget(
                                    name: state.voucherListModel.data!
                                        .discountList![i].name
                                        .toString(),
                                    code: state.voucherListModel.data!
                                        .discountList![i].code
                                        .toString(),
                                    condition: state.voucherListModel.data!
                                        .discountList![i].voucherMinimal
                                        .toString(),
                                    date: state.voucherListModel.data!
                                        .discountList![i].voucherDate
                                        .toString(),
                                  ),
                              ],
                            );
                      // }
                    }
                    return const SizedBox();
                  },
                ),
                size3,
                Container(
                  color: AppColors.kprofileBackgroundColor,
                  width: 100.w,
                  height: 4.h,
                ),
                size3,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Bank Offers",
                    style: sans12bold,
                  ),
                ),
                size3,
                Padding(
                  padding: padding5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset('assets/iconsuo/adcb.png'),
                  ),
                ),
                size3,
                Padding(
                  padding: padding5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset('assets/iconsuo/liv.png'),
                  ),
                ),
                size3,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void _copyToClipboard(BuildContext context, String code) {
  Clipboard.setData(ClipboardData(text: code));
}

class VoucherWidget extends StatelessWidget {
  final String name;
  final String code;
  final String condition;
  final String date;
  const VoucherWidget({
    super.key,
    required this.name,
    required this.code,
    required this.condition,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: padding5,
              child: Image.asset(
                Appimages.coupon_logo,
                height: 5.h,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 70.w,
                  child: Text(
                    name,
                    maxLines: 2,
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.kgrey77),
                  ),
                ),
                size1,
                DottedBorder(
                  color: AppColors.kred,
                  strokeWidth: 1,
                  borderType: BorderType.RRect,
                  dashPattern: const [6],
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: (() {
                          _copyToClipboard(context, code);
                        }),
                        child: SizedBox(
                          width: 60.w,
                          child: Text(
                            "USE CODE: $code",
                            style: TextStyle(
                                fontFamily: 'Calibri',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.kred),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          _copyToClipboard(context, code);
                        },
                        child: Icon(
                          Icons.copy,
                          size: 2.h,
                          color: AppColors.kgrey,
                        ),
                      ),
                    ],
                  ),
                ),
                size1,
                Text(
                  "Terms and Conditions:",
                  style: sans12bold,
                ),
                size1,
                condition != ""
                    ? SizedBox(
                        width: 70.w,
                        child: RichText(
                          text: TextSpan(
                            text: "• Valid on orders of at least ",
                            style: sans10.copyWith(
                              color: AppColors.kgrey77,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: condition,
                                style: sans10.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Container(),
                SizedBox(
                  width: 60.w,
                  child: Text(
                    "• Discount is valid for one time use only",
                    maxLines: 2,
                    style: sans11,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                date != ""
                    ? SizedBox(
                        width: 70.w,
                        child: RichText(
                          text: TextSpan(
                            text: "• This coupon is valid until ",
                            style: sans10.copyWith(
                              color: AppColors.kgrey77,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: date,
                                style: sans10.copyWith(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Container(),
              ],
            )
          ],
        ),
        Padding(
          padding: padding5,
          child: Divider(
            color: AppColors.kgrey77.withOpacity(0.2),
          ),
        ),
      ],
    );
  }
}
