/*
 * File: more_page_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/coming_soon_screen.dart';
import 'package:ezkrt/view/screens/notifications_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Api Services/Api Header/api_header.dart';
import '../../Api Services/api_urls.dart';
import '../../Utils/navigation_funtions.dart';
import 'faqs_screen.dart';

class MorePage extends StatefulWidget {
  const MorePage({
    super.key,
  });

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/icons/ezkrt_logo.png",
                      height: 7.h,
                    )
                  ],
                ),
              ),
              size2,
              CustomNameBar(title: "EXPLORE MORE"),

              size3,
              InkWell(
                onTap: () {
                  nextScreen(context, const FaqsScreen());
                },
                child: Container(
                  height: 18.h,
                  padding: padding5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/iconsuo/more_banner.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              size3,
              Padding(
                padding: padding5,
                child: InkWell(
                  onTap: () {
                    nextScreen(context, const FaqsScreen());
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 100.w,
                    height: 6.h,
                    decoration: BoxDecoration(
                        color: AppColors.greenDrak,
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Text(
                      "Sell with eZkrt",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.kwhite,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
              // color: AppColors.greenDrak),
              size3,
              Container(
                color: AppColors.kprofileBackgroundColor,
                width: 100.w,
                height: 2.h,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    pushScreen(context, screen: const NotificationsScreen());
                  },
                  title: Text(
                    "Notifications",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp1.png',
                    width: 7.w,
                    height: 4.h,
                    errorBuilder: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    _launchUrl(
                        "https://ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                    // _launchUrl(
                    //     "https://b2cclone.ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                  },
                  title: Text(
                    "FAQS",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp2.png',
                    width: 7.w,
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    _launchUrl("${baseUrl}cms&id=3");
                  },
                  title: Text(
                    "Terms & Conditions",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp3.png',
                    width: 7.w,
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    _launchUrl("${baseUrl}cms&id=7");
                  },
                  title: Text(
                    "Privacy Policy",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp4.png',
                    width: 7.w,
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    _launchUrl("${baseUrl}cms&id=11");
                  },
                  title: Text(
                    "Return Policy",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp5.png',
                    width: 7.w,
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    _launchUrl("${baseUrl}cms&id=4");
                  },
                  title: Text(
                    "About us",
                    style: sans12bold.copyWith(
                      color: AppColors.kgrey77,
                    ),
                  ),
                  leading: Image.asset(
                    'assets/icons/mp6.png',
                    width: 7.w,
                    height: 4.h,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 10.sp,
                  ),
                ),
              ),
              const Divider(
                height: 0,
              ),
              if (kDebugMode)
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                  child: ListTile(
                    onTap: () {
                      nextScreen(
                        context,
                        const ComingSoonScreen(
                          title: "Test Screen",
                        ),
                      );
                    },
                    title: Text(
                      "Test Screen",
                      style: sans12bold.copyWith(
                        color: AppColors.kgrey77,
                      ),
                    ),
                    leading: Image.asset(
                      'assets/icons/mp6.png',
                      width: 7.w,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 10.sp,
                    ),
                  ),
                ),
              CustomNameBar(title: "HELP CENTER"),
              Padding(
                padding: EdgeInsets.fromLTRB(3.w, 0, 0, 0),
                child: ListTile(
                  onTap: () {
                    nextScreen(context, const FaqsScreen());
                  },
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Contact Us",
                        style: sans12bold.copyWith(
                          color: AppColors.kgrey77,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  leading: Image.asset(
                    'assets/icons/mp7.png',
                    width: 7.w,
                    height: 3.h,
                  ),
                  // trailing: Padding(
                  //   padding: const EdgeInsets.only(bottom: 6),
                  //   child: Icon(
                  //     Icons.arrow_forward_ios,
                  //     size: 10.sp,
                  //   ),
                  // ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "eZkrt UAE",
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.kgrey77),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "www.ezkrt.com",
                          style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.kgrey77),
                        ),
                        Text(
                          "©${DateTime.now().year} All rights reserved",
                          style:
                              TextStyle(fontSize: 8.sp, color: AppColors.kgrey),
                        ),
                      ],
                    ),
                    size2,
                    Padding(
                      padding: EdgeInsets.fromLTRB(14.w, 0, 10.w, 0),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () {
                              _launchSocialUrl(
                                  'https://www.linkedin.com/company/ezkrt/');
                            },
                            child: Image.asset(
                              Appimages.linkedin_logo,
                              width: 10.w,
                            ),
                          ),
                          size2,
                          InkWell(
                            onTap: () {
                              _launchSocialUrl(
                                  'https://www.facebook.com/ezkrtuae/');
                            },
                            child: Image.asset(
                              Appimages.facebook_logo,
                              width: 10.w,
                            ),
                          ),
                          size2,
                          InkWell(
                            onTap: () {
                              _launchSocialUrl(
                                  'https://www.youtube.com/channel/UCoMLBju864Xb9Yp5uGxCgog');
                            },
                            child: Image.asset(
                              Appimages.youtube_logo,
                              width: 10.w,
                            ),
                          ),
                          size2,
                          InkWell(
                            onTap: () {
                              _launchSocialUrl(
                                  'https://www.tiktok.com/@ezkrtae');
                            },
                            child: Image.asset(
                              Appimages.tiktok_logo,
                              width: 10.w,
                            ),
                          ),
                          size2,
                          InkWell(
                            onTap: () {
                              _launchSocialUrl(
                                  'https://www.instagram.com/ezkrtuae/');
                            },
                            child: Image.asset(
                              Appimages.insta_logo,
                              width: 10.w,
                            ),
                          ),
                          size2,
                          const Spacer(),
                        ],
                      ),
                    ),
                    size2,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.inAppWebView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }

  _launchSocialUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
