/*
 * File: social_screen_widget.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:04/07/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Utils/app_colors.dart';
import '../../../Utils/sized_boxes.dart';

// ignore: must_be_immutable
class SocialScreenWidget extends StatefulWidget {
  const SocialScreenWidget({
    super.key,
  });

  @override
  State<SocialScreenWidget> createState() => _SocialScreenWidgetState();
}

class _SocialScreenWidgetState extends State<SocialScreenWidget> {
  final List _launchUrls = [
    'tel:80039578',
    'mailto:info@ezkrt.com?subject=&body=',
    'https://wa.me/971565034821',
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          size1,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Need Help? Get in touch with us",
                style: TextStyle(
                    fontFamily: 'Calibri',
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                    color: AppColors.kgrey77),
              ),
              size1,
              Text(
                  "We're available to assist. Choose a preferred support channel to reach our support team.",
                  style: TextStyle(
                    color: AppColors.kgrey77,
                    fontSize: 12.sp,
                    fontFamily: 'Calibri',
                  )),
              size1,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () {
                      _launchUrl("tel:80039578");
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          Appimages.call_logo,
                          height: 9.h,
                        ),
                        Text(
                          "Support Center",
                          style: TextStyle(
                              fontFamily: 'Calibri',
                              fontWeight: FontWeight.bold,
                              fontSize: 10.sp,
                              color: AppColors.kgrey77),
                        ),
                        Text(
                          "800-39578",
                          style: TextStyle(
                            fontSize: 8.sp,
                            fontFamily: 'Calibri',
                            color: AppColors.kgrey77,
                          ),
                        )
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _launchUrl("mailto:info@ezkrt.com?subject=&body=");
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          Appimages.email_logo,
                          height: 9.h,
                        ),
                        Text(
                          "Email Support",
                          style: TextStyle(
                              fontFamily: 'Calibri',
                              fontWeight: FontWeight.bold,
                              fontSize: 10.sp,
                              color: AppColors.kgrey77),
                        ),
                        Text(
                          "info@ezkrt.com",
                          style: TextStyle(
                            fontSize: 8.sp,
                            fontFamily: 'Calibri',
                            color: AppColors.kgrey77,
                          ),
                        )
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      _launchUrl("https://wa.me/971565034821");
                    },
                    child: Column(
                      children: [
                        Image.asset(
                          Appimages.whatsapp_logo,
                          height: 9.h,
                        ),
                        Text(
                          "Whatsapp Support",
                          style: TextStyle(
                              fontFamily: 'Calibri',
                              fontWeight: FontWeight.bold,
                              fontSize: 10.sp,
                              color: AppColors.kgrey77),
                        ),
                        Text(
                          "+971 56 503 4821",
                          style: TextStyle(
                            fontSize: 8.sp,
                            fontFamily: 'Calibri',
                            color: AppColors.kgrey77,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              size2,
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
                style: TextStyle(fontSize: 8.sp, color: AppColors.kgrey),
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
                    _launchUrl('https://www.linkedin.com/company/ezkrt/');
                  },
                  child: Image.asset(
                    Appimages.linkedin_logo,
                    width: 10.w,
                  ),
                ),
                size2,
                InkWell(
                  onTap: () {
                    _launchUrl('https://www.facebook.com/ezkrtuae/');
                  },
                  child: Image.asset(
                    Appimages.facebook_logo,
                    width: 10.w,
                  ),
                ),
                size2,
                InkWell(
                  onTap: () {
                    _launchUrl(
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
                    _launchUrl('https://www.tiktok.com/@ezkrtae');
                  },
                  child: Image.asset(
                    Appimages.tiktok_logo,
                    width: 10.w,
                  ),
                ),
                size2,
                InkWell(
                  onTap: () {
                    _launchUrl('https://www.instagram.com/ezkrtuae/');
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
          Divider(
            color: AppColors.kgrey.withOpacity(0.3),
          ),
          size2,
          Center(
            child: Image.asset(
              "assets/iconsuo/daily_deals.png",
              width: 75.w,
            ),
          ),
          size5,
        ],
      ),
    );
  }

  _launchUrl(String url) async {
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

class BankSection extends StatelessWidget {
  const BankSection({
    super.key,
    required this.widget,
  });

  final SocialScreenWidget widget;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        size3,
        Text(
          "Buy Now with Trusted UAE Banks",
          style: TextStyle(
              fontFamily: 'Calibri',
              fontWeight: FontWeight.bold,
              fontSize: 15.sp,
              color: AppColors.kgrey77),
        ),
        sizeMinor,
        Text(
          "eZkrt UAE facilitates 100% secure payments through trusted banking institutions",
          style: TextStyle(
            fontSize: 10.sp,
            fontFamily: 'Calibri',
            color: AppColors.kgrey77,
          ),
        ),
        size2,
      ],
    );
  }
}
