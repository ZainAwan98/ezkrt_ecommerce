/*
 * File: gdpr_screen.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:developer';
import 'dart:io';
import 'dart:isolate';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Models/gdpr_model.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/Widgets/expireSessionWidget.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/app_strings.dart';

class GdprScreen extends StatefulWidget {
  const GdprScreen({super.key});

  @override
  State<GdprScreen> createState() => _GdprScreenState();
}

class _GdprScreenState extends State<GdprScreen> {
  final ReceivePort _port = ReceivePort();
  String savePaaath = "";
  getDirectory() async {
    final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    try {
      if (appDocumentsDir.path.isEmpty) {
      } else {
        setState(() {
          log(appDocumentsDir.path);

          savePaaath = appDocumentsDir.path;
        });
        return appDocumentsDir.path;
      }
    } catch (e) {
      log("directory error$e");
    }
  }

  @override
  void initState() {
    getDirectory();
    log("saaveepaatthh$savePaaath");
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
              padding: EdgeInsets.symmetric(horizontal: 1.w),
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
                  )
                ],
              ),
            ),
            size1,
            CustomNameBar(title: "GDPR - PERSONAL DATA"),
            size3,
            Padding(
              padding: padding5,
              child: InkWell(
                onTap: () {
                  log(savePaaath);
                },
                child: Text(
                  'Access to my data',
                  style: sans12bold,
                ),
              ),
            ),
            size1,
            Padding(
              padding: padding5,
              child: Text(
                'At any time, you have the right to retrieve the data you have provided to our site. Click on either option below to automatically download a copy of your personal data on a pdf or csv file.',
                style: sans10light,
              ),
            ),
            size3,
            Padding(
              padding: padding5,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () {
                        getFileDownloadUrl("pdf");
                        var snackbar = SnackBar(
                          backgroundColor: AppColors.kgreen,
                          duration: const Duration(seconds: 3),
                          content: Text(
                            Platform.isIOS
                                ? "Please wait while your file is Opening"
                                : "Please wait while your file is downloading",
                            style: sans10light.copyWith(color: Colors.white),
                          ),
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 5.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                            color: AppColors.kred,
                            borderRadius: BorderRadius.circular(5)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Text(
                                'Download Data to PDF',
                                // "Email Address",
                                style: TextStyle(
                                    color: AppColors.kwhite,
                                    fontFamily: 'Calibri',
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 3.w,
                  ),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () {
                        getFileDownloadUrl("csv");
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 5.h,
                        width: 100.w,
                        decoration: BoxDecoration(
                            color: AppColors.kgreen,
                            borderRadius: BorderRadius.circular(5)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                              child: Text(
                                'Download Data to CSV',
                                // "Email Address",
                                style: TextStyle(
                                    color: AppColors.kwhite,
                                    fontFamily: 'Calibri',
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            size5,
            Container(
              color: AppColors.kprofileBackgroundColor,
              width: 100.w,
              height: 2.h,
            ),
            size3,
            Padding(
              padding: padding5,
              child: Text(
                'Rectification & Erasure requests',
                style: sans12bold,
              ),
            ),
            size2,
            Padding(
              padding: padding5,
              child: RichText(
                text: TextSpan(
                  text:
                      "You have the right to modify all the personal information found in the My Account page. For any other request you might have regarding the rectification and/or erasure of your personal data, please contact us through our",
                  style: sans11.copyWith(
                    color: AppColors.kgrey77,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: ' contact page.',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          pushScreen(context, screen: const FaqsScreen());
                        },
                      style: sans11.copyWith(
                          color: AppColors.kblue, fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text:
                          ' We will review your request and reply as soon as possible.',
                      recognizer: TapGestureRecognizer()..onTap = () {},
                      style: sans11.copyWith(),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: padding5,
              child: Text(
                '',
                style: sans10light,
              ),
            ),
            size7,
            Padding(
              padding: Platform.isIOS
                  ? EdgeInsets.fromLTRB(0, 0, 0.5.w, 0)
                  : const EdgeInsets.all(0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.headset_mic,
                    size: 15.sp,
                  ),
                  SizedBox(
                    width: 1.w,
                  ),
                  InkWell(
                    onTap: () {
                      pushScreen(context, screen: const FaqsScreen());
                    },
                    child: Text(
                      AppStrings().needhelpQuestionMark,
                      style: TextStyle(
                          fontFamily: 'Calibri',
                          color: AppColors.kgrey77,
                          fontSize: 12.sp),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Future getFileDownloadUrl(String type) async {
    GdprModel gdprModel = GdprModel();
    try {
      var headers = {
        'Authorization':
            "Bearer ${sharedPreferencesService.getString('loginToken')}",
        'Content-Type': 'application/json',
        'Installation-Id': installationId,
        // 'Authorization': productionAuth,
        // 'Cookie': sharedPreferencesService.getString('cookies')
      };

      var request = await http.get(Uri.parse("${baseUrl}gdpr&type=$type"),
          headers: headers);
      if (request.statusCode == 200) {
        log('Success thrown');
        log(request.body.toString());
        gdprModel = GdprModel.fromRawJson(request.body);
        downloadFile(gdprModel.data!.gdprUrl, "pqs");
        var snackbar = SnackBar(
          backgroundColor: AppColors.kgreen,
          duration: const Duration(seconds: 3),
          content: Text(
            Platform.isIOS
                ? "Please wait while your file is Opening"
                : "Please wait while your file is downloading",
            style: sans10light.copyWith(color: Colors.white),
          ),
        );
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(snackbar);
      } else if (request.statusCode == 401) {
        ExpireSessionWidget().expireSession();
      } else {
        var snackbar = SnackBar(
          backgroundColor: AppColors.kred,
          duration: const Duration(seconds: 3),
          content: Text(
            "Something went Wrong , Try again later",
            style: sans10light.copyWith(color: Colors.white),
          ),
        );
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(snackbar);
      }
    } catch (e) {
      log("GDPR Request Error: ${e.toString()}");
    }
  }

  Future downloadFile(String url, String fileName) async {
    final taskId = await FlutterDownloader.enqueue(
      url: url,
      headers: ApiHeaders().profileHeaders,
      savedDir: savePaaath,
      showNotification: true,
      openFileFromNotification: true,
      saveInPublicStorage: true,
      allowCellular: true,
    ).then((value) {
      Future.delayed(
        const Duration(seconds: 2),
        () => FlutterDownloader.open(taskId: value!),
      );
    });
  }

  Future downloadFileIOS(String url, String fileName) async {
    final taskId = await FlutterDownloader.enqueue(
      url: url,
      headers: ApiHeaders().profileHeaders,
      savedDir: savePaaath,
      showNotification: true,
      openFileFromNotification: true,
      saveInPublicStorage: true,
      allowCellular: true,
    );
    FlutterDownloader.open(taskId: taskId!);
  }
}
