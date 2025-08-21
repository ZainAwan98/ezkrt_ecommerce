/*
 * File: faqs_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/padding.dart';
import '../../Utils/sized_boxes.dart';
import '../../Utils/text_styles.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});
  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  TextEditingController visitTimeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: padding5,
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
                  ),
                ],
              ),
            ),
            size3,
            CustomNameBar(title: "CONTACT US"),
            size1,
            Image.asset(
              "assets/icons/21.png",
              height: 30.h,
            ),
            sharedPreferencesService.getString('name').toUpperCase().isEmpty
                ? text('HELLO,', 15.sp)
                : text(
                    'HELLO ${sharedPreferencesService.getString('name').toUpperCase() ?? ''},',
                    15.sp),
            text('We’re Here & More Than Happy To Help!', 12.sp),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Row(
                children: [
                  card(
                      imagePath: "assets/icons/7.png",
                      text: 'Call Support',
                      onTap: () {
                        _launchUrl("tel:80039578");
                      }),
                  card(
                      imagePath: "assets/icons/8.png",
                      text: 'Email',
                      onTap: () {
                        _launchUrl("mailto:info@ezkrt.com?subject=&body=");
                      }),
                  card(
                      imagePath: "assets/icons/9.png",
                      text: 'Whatsapp',
                      onTap: () async {
                        await launchUrl(
                          Uri.parse("https://wa.me/971565034821"),
                        );
                      }),
                ],
              ),
            ),
            size2,
            Padding(
              padding: padding5,
              child: Row(
                children: [
                  Text(
                    'FREQUENTLY ASKED QUESTIONS (FAQs)',
                    style: sans12bold,
                  ),
                ],
              ),
            ),
            size2,
            Padding(
              padding: padding5,
              child: RichText(
                text: TextSpan(
                  text:
                      "For more information regarding commonly asked questions, please refer to our ",
                  style: sans11.copyWith(
                    color: AppColors.kgrey77,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          _launchUrlFAQ(
                              "https://ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                          //    _launchUrlFAQ(
                          // "https://b2cclone.ezkrt.com/content/15-frequently-asked-questions?content_only=1");
                        },
                      text: 'FAQs page',
                      style: sans12.copyWith(color: AppColors.kblue),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }

  _launchUrl(String url) async {
    if (!await launchUrl(
      Uri.parse(url),
      // mode: LaunchMode.inAppWebView,
      webViewConfiguration: WebViewConfiguration(
        headers: ApiHeaders.installationHeaders,
      ),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}

_launchUrlFAQ(String url) async {
  if (!await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.inAppBrowserView,
    webViewConfiguration: WebViewConfiguration(
      headers: ApiHeaders.installationHeaders,
    ),
  )) {
    throw Exception('Could not launch $url');
  }
}

Widget text(String text, dynamic fontSize) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.h),
    child: Row(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontFamily: 'Calibri',
          ),
        ),
      ],
    ),
  );
}

Widget card({String? imagePath, String? text, VoidCallback? onTap}) {
  return InkWell(
    hoverColor: AppColors.kTransparent,
    splashColor: AppColors.kTransparent,
    highlightColor: AppColors.kTransparent,
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 1.w),
      child: SizedBox(
        height: 14.h,
        width: 28.w,
        child: Card(
          surfaceTintColor: AppColors.white,
          color: AppColors.white,
          elevation: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                imagePath!,
                height: 7.h,
              ),
              size1,
              Text(
                text!,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Calibri',
                  color: AppColors.kgrey77,
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}

class NumberedExpansionTile extends StatelessWidget {
  final int number;
  final String question;
  final String answer;

  const NumberedExpansionTile({
    super.key,
    required this.number,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: Border.all(color: Colors.transparent),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16.0),
          title: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: Text(
                    '$number',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 11.sp,
                      fontFamily: 'Calibri',
                    ),
                  ),
                ),
              ),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Text(
                    question,
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Calibri',
                    ),
                  ),
                ),
              ),
            ],
          ),
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                answer,
                style: sans12light,
              ),
            ),
          ],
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
}
