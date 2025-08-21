/*
 * File: notifications_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:07/04/2024.
 */

// Your Dart code goes here

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:scrolls_to_top/scrolls_to_top.dart';
import 'package:sizer/sizer.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/api_urls.dart';
import '../../Models/notification_model.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool isloading = true;

  ScrollController scrollController = ScrollController();

  NotificationModel notificationModel = NotificationModel();

  Future<NotificationModel> getNotifications() async {
    var response = await http.get(
      Uri.parse(baseUrl + notificationEndpoint),
      headers: ApiHeaders().wishlistHeader,
    );
    if (response.statusCode == 200) {
      setState(() {
        notificationModel =
            NotificationModel.fromJson(jsonDecode(response.body));
      });
      log(response.body);
    }
    setState(() {
      isloading = false;
    });
    return notificationModel;
  }

  @override
  void initState() {
    getNotifications();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 20.0,
      triggerMode: RefreshIndicatorTriggerMode.onEdge,
      onRefresh: () {
        setState(() {
          getNotifications();
        });
        return Future.delayed(const Duration(seconds: 1), () {});
      },
      child: ScrollsToTop(
        onScrollsToTop: (event) {
          if (Platform.isIOS) {
            scrollController.animateTo(
              0.0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
          return Future.value(true);
        },
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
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
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        Image.asset(
                          "assets/icons/ezkrt_logo.png",
                          height: 7.h,
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                  size1,
                  CustomNameBar(title: "Notifications".toUpperCase()),

                  size1,
                  isloading
                      ? SizedBox(
                          height: 70.h,
                          child:
                              const Center(child: CircularProgressIndicator()),
                        )
                      : notificationModel.data == null
                          ? SizedBox(
                              height: 70.h,
                              child: Center(
                                  child: Text(
                                "You have no notifications",
                                style: sans12light,
                              )))
                          : notificationModel.data!.notifications!.isEmpty
                              ? SizedBox(
                                  height: 70.h,
                                  child: Center(
                                      child: Text(
                                    "You have no notifications",
                                    style: sans12light,
                                  )))
                              : SizedBox(
                                  height: 70.h,
                                  child: ListView.builder(
                                      controller: scrollController,
                                      shrinkWrap: true,
                                      itemCount: notificationModel
                                          .data!.notifications!.length,
                                      itemBuilder: (context, index) {
                                        return NotificationWidget(
                                          title: notificationModel
                                              .data!
                                              .notifications![notificationModel
                                                      .data!
                                                      .notifications!
                                                      .length -
                                                  1 -
                                                  index]
                                              .type
                                              .toString(),
                                          description: notificationModel
                                              .data!
                                              .notifications![notificationModel
                                                      .data!
                                                      .notifications!
                                                      .length -
                                                  1 -
                                                  index]
                                              .message
                                              .toString(),
                                          dateTime: notificationModel
                                              .data!
                                              .notifications![notificationModel
                                                      .data!
                                                      .notifications!
                                                      .length -
                                                  1 -
                                                  index]
                                              .dateAdd
                                              .toString(),
                                          index: index,
                                        );
                                      }))
                  // )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class NotificationWidget extends StatelessWidget {
  final String title;
  final String description;
  final String dateTime;
  final int index;

  const NotificationWidget({
    super.key,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        size1,
        Padding(
          padding: padding5,
          child: Text(
            title,
            style: sans14.copyWith(
                fontWeight: FontWeight.bold, color: AppColors.kgrey77),
          ),
        ),
        size2,
        Padding(
          padding: padding5,
          child: Text(
            description,
            style: sans12light,
          ),
        ),
        size1,
        Padding(
          padding: padding5,
          child: Text(
            DateFormat('dd-MM-yyyy').format(DateTime.parse(dateTime)),
            style: sans12light,
          ),
        ),
        size1,
        index != 2
            ? Divider(
                thickness: 1.h,
                color: AppColors.kprofileBackgroundColor,
              )
            : const Text(''),
      ],
    );
  }
}
