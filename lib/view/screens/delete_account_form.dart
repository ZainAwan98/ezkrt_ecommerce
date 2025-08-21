/*
 * File: delete_account_form.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:28/06/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Api%20Services/Api%20Header/api_header.dart';
import 'package:ezkrt/Api%20Services/api_urls.dart';
import 'package:ezkrt/Bloc/Delete/delete_account_bloc.dart';
import 'package:ezkrt/Package%20Files/blurry_container.dart';
import 'package:ezkrt/Utils/app_bar.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/snackbar.dart';
import 'package:ezkrt/Utils/text_styles.dart';
import 'package:ezkrt/view/screens/faqs_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:restart_app/restart_app.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Utils/app_colors.dart';
import '../../Utils/app_strings.dart';
import '../../Utils/sized_boxes.dart';
import '../Widgets/Registration/blue_rectangle_button2.dart';

class DeleteAccountFormScreen extends StatefulWidget {
  String? cartId;

  DeleteAccountFormScreen({super.key, this.cartId = ''});

  @override
  State<DeleteAccountFormScreen> createState() =>
      _DeleteAccountFormScreenState();
}

class _DeleteAccountFormScreenState extends State<DeleteAccountFormScreen> {
  final DeleteAccountBloc _deleteAccountBloc = DeleteAccountBloc();
  final TextEditingController _reasonController = TextEditingController();
  bool checkBoxVal = false;
  bool _isAddedAlready = false;
  bool _hasAlreadyAddedAllReasons = false;
  final List<bool> _reasonSelection = [];
  final List<String> _reasons = [];
  int? currentValueIndex;
  @override
  void initState() {
    _deleteAccountBloc.add(GetDeleteReasonsEvent());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _reasonController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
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
                      ),
                    ],
                  ),
                ),
                size2,
                CustomNameBar(title: "DELETE ACCOUNT"),
                size2,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Please read this carefully",
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: AppColors.kgrey77,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp),
                  ),
                ),
                size2,
                Padding(
                  padding: padding5,
                  child: Text(
                      "You are about to submit a request for us to permanently close your eZkrt account and delete your data. Once your account is closed all of the products and services accessed through your account will no longer be available to you.",
                      style: sans10),
                ),
                size1,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Account Closure Is A Permanent Action",
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: AppColors.kred,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp),
                  ),
                ),
                size1,
                Padding(
                  padding: padding5,
                  child: Container(
                    padding: EdgeInsets.all(2.h),
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.kred),
                        borderRadius: BorderRadius.circular(1.h)),
                    child: Column(
                      children: [
                        Text(
                            "Please note account closure is a permanent action and once your account is closed, it will no longer be available to you and cannot be restored. If you decide later that you want to start ordering from us again, or if you'd like to use products and services that require an account, you'll need to create a new account.",
                            style: sans10.copyWith(color: AppColors.kgrey77)),
                        Padding(
                          padding: EdgeInsets.fromLTRB(0, 1.h, 5.w, 1.h),
                          child: RichText(
                            text: TextSpan(
                              text: "Learn more about our",
                              style: sans11.copyWith(
                                  color: AppColors.kgrey77,
                                  fontWeight: FontWeight.bold),
                              children: <TextSpan>[
                                TextSpan(
                                    text: AppStrings().accountDeletionPolicy,
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        _launchUrl("${baseUrl}cms&id=19");
                                      },
                                    style: sans11.copyWith(
                                        color: AppColors.kblue)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                size3,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Please write a reason for closing your account:",
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: AppColors.kgrey77,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp),
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                BlocConsumer<DeleteAccountBloc, DeleteAccountState>(
                  bloc: _deleteAccountBloc,
                  listener: ((context, state) {}),
                  builder: ((context, state) {
                    if (state is GetDeleteReasonsLoading) {
                    } else if (state is GetDeleteReasonsSuccess) {
                      if (_hasAlreadyAddedAllReasons == false) {
                        for (var i = 0;
                            i <=
                                state.accountDeletionReasons.data.deleteReasons
                                        .length -
                                    1;
                            i++) {
                          _reasons.add(state.accountDeletionReasons.data
                              .deleteReasons[i].reason);
                        }
                      }
                      _hasAlreadyAddedAllReasons = true;
                      return Padding(
                        padding:
                            EdgeInsets.only(left: 5.w, top: 0.5.h, right: 5.w),
                        child: Container(
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Colors.grey.withOpacity(0.5)),
                            borderRadius: BorderRadius.circular(10.0),
                            color: Colors.transparent,
                          ),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.accountDeletionReasons.data
                                .deleteReasons.length,
                            itemBuilder: (BuildContext context, int index) {
                              final isLastItem = index ==
                                  state.accountDeletionReasons.data
                                          .deleteReasons.length -
                                      1;
                              if (_isAddedAlready == false &&
                                  _reasonSelection.isEmpty) {
                                for (var i = 0;
                                    i <=
                                        state.accountDeletionReasons.data
                                            .deleteReasons.length;
                                    i++) {
                                  _reasonSelection.add(false);
                                }

                                _isAddedAlready = true;
                              } else {}
                              return Column(
                                children: [
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    child: Row(
                                      children: [
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          onTap: () {
                                            _reasonSelection.clear();
                                            for (var i = 0;
                                                i <=
                                                    state
                                                            .accountDeletionReasons
                                                            .data
                                                            .deleteReasons
                                                            .length -
                                                        1;
                                                i++) {
                                              setState(() {
                                                _reasonSelection.add(false);
                                              });
                                            }
                                            _reasonSelection[index] = true;
                                            currentValueIndex = index;
                                          },
                                          child: Container(
                                            height: 6.h,
                                            width: 6.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.black,
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(5.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: _reasonSelection[index]
                                                      ? Colors.blue
                                                      : Colors.transparent,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 4.w,
                                        ),
                                        Text(
                                          state.accountDeletionReasons.data
                                              .deleteReasons[index].reason
                                              .toString(),
                                          style: sans10light.copyWith(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (!isLastItem) // Only show Divider for non-last items
                                    Divider(
                                      color: Colors.grey.withOpacity(0.5),
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      );
                    } else if (state is GetDeleteReasonsFailure) {}
                    return const Center(child: CircularProgressIndicator());
                  }),
                ),
                size2,
                currentValueIndex != null &&
                        _reasons[currentValueIndex!] == "None of the above"
                    ? Padding(
                        padding: padding5,
                        child: RichText(
                          text: TextSpan(
                            text: "Write your reason",
                            style: sans12bold.copyWith(
                              color: AppColors.kgrey77,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                  text: '*',
                                  style:
                                      sans10.copyWith(color: AppColors.kred)),
                            ],
                          ),
                        ),
                      )
                    : Container(),
                size2,
                currentValueIndex != null &&
                        _reasons[currentValueIndex!] == "None of the above"
                    ? buildTextField(
                        controller: _reasonController,
                        isMultiline: true,
                      )
                    : Container(),
                size1,
                Padding(
                  padding: padding5,
                  child: Text(
                    "Disclaimer",
                    style: TextStyle(
                        fontFamily: 'Calibri',
                        color: AppColors.kgrey77,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp),
                  ),
                ),
                Padding(
                  padding: padding5,
                  child: Text(
                    "Please be advised that eZkrt is legally required or entitled to retain some types of data, such as order history. We do this in line with applicable laws including for tax and accounting and fraud prevention purposes.",
                    style: sans10,
                  ),
                ),
                size3,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                        activeColor: AppColors.kblue,
                        value: checkBoxVal,
                        onChanged: (d) {
                          setState(() {
                            checkBoxVal = !checkBoxVal;
                          });
                        }),
                    SizedBox(
                      width: 80.w,
                      child: RichText(
                        text: TextSpan(
                          text: "I agree to the ",
                          style: sans10.copyWith(
                            color: AppColors.kgrey77,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'terms of service',
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  _launchUrl("${baseUrl}cms&id=3");
                                },
                              style: sans10.copyWith(color: AppColors.kblue),
                            ),
                            TextSpan(
                              text:
                                  ' and will adhere to them unconditionally and understand the action I’m about to perform. ',
                              style: sans10.copyWith(
                                color: AppColors.kgrey77,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                size2,
                BlueRectangleButton2(
                    ontap: () {
                      if (_reasonSelection.contains(true) != true) {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ShowSnackBar.showSnackBar(context,
                            'Please choose a reason for your account deletion');
                      } else if (!checkBoxVal) {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ShowSnackBar.showSnackBar(
                            context, 'Please agree to terms of services');
                      } else if (currentValueIndex != null &&
                          _reasons[currentValueIndex!] == "None of the above" &&
                          _reasonController.text.isEmpty) {
                        ShowSnackBar.showSnackBar(context,
                            'Please write a brief reason for account deletion');
                      } else {
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                shadowColor: Platform.isIOS
                                    ? AppColors.blackLight.withOpacity(0.5)
                                    : null,
                                title: Text(
                                  'Confirm Account Deletion',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kgrey77,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                                content: Text(
                                  'Please confirm, would you like to delete your account?',
                                  textAlign: TextAlign.center,
                                  style: sans12light,
                                ),
                                actions: <Widget>[
                                  InkWell(
                                    onTap: () {
                                      var index =
                                          _reasonSelection.indexOf(true);

                                      Navigator.pop(context);
                                      if (_reasons[index] ==
                                          "None of the above") {
                                        _deleteAccountBloc.add(
                                            DeleteAccountEvent(
                                                _reasonController.text));
                                      } else {
                                        _deleteAccountBloc.add(
                                            DeleteAccountEvent(
                                                _reasons[index]));
                                      }
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 5.h,
                                      width: 30.w,
                                      decoration: BoxDecoration(
                                          color: AppColors.greenDrak,
                                          borderRadius:
                                              BorderRadius.circular(1.h)),
                                      child: Text(
                                        "Yes",
                                        style: TextStyle(
                                            fontFamily: 'Calibri',
                                            color: AppColors.white,
                                            fontSize: 14.sp),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 5.h,
                                      width: 30.w,
                                      decoration: BoxDecoration(
                                          color: AppColors.kred,
                                          borderRadius:
                                              BorderRadius.circular(1.h)),
                                      child: Text(
                                        "No",
                                        style: TextStyle(
                                            fontFamily: 'Calibri',
                                            color: AppColors.white,
                                            fontSize: 14.sp),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            });
                      }
                    },
                    title: "Submit Request",
                    color: AppColors.kred),
                size3,
                Padding(
                  padding: padding5,
                  child: RichText(
                    text: TextSpan(
                      text: "",
                      style: sans10.copyWith(
                        color: AppColors.kgrey77,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                            text: 'Please note: ',
                            style: sans10.copyWith(
                                color: AppColors.kgrey77,
                                fontWeight: FontWeight.bold)),
                        TextSpan(
                            text:
                                'Requesting account deletion action is not an instant action. It may take sometime for us to delete your data from our systems completely. For more information, please reach out to our customer support. ',
                            style: sans10.copyWith(
                              color: AppColors.kgrey77,
                            )),
                      ],
                    ),
                  ),
                ),
                size3,
                Row(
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
                size2,
              ],
            ),
            BlocConsumer<DeleteAccountBloc, DeleteAccountState>(
              bloc: _deleteAccountBloc,
              listener: (context, state) {},
              builder: (context, state) {
                if (state is DeleteAccountLoading) {
                  return const Positioned.fill(
                    child: BlurryContainer(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                        ],
                      ),
                    ),
                  );
                } else if (state is DeleteAccountSuccess) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            shadowColor: Platform.isIOS
                                ? AppColors.blackLight.withOpacity(0.5)
                                : null,
                            title: Row(
                              children: [
                                CircleAvatar(
                                  radius: 2.h,
                                  backgroundColor: AppColors.greenColor,
                                  child: Icon(
                                    size: 10.sp,
                                    Icons.done,
                                    color: AppColors.white,
                                  ),
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                Text(
                                  'Request Submitted',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Calibri',
                                      color: AppColors.kgrey77,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            content: Text(
                              'Your account deletion request has been received and you will be logged out after this request is processed. Please contact customer support within 24 hours if you decide to keep your account or request more information. ',
                              textAlign: TextAlign.center,
                              style: sans12light,
                            ),
                          );
                        }).then((_) {
                      sharedPreferencesService.removeString("loginToken");
                      // nextScreen(context, DeleteAccountSuccessScreen());
                      Restart.restartApp(webOrigin: '[your main route]');
                    });
                  });
                } else if (state is DeleteAccountError) {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ShowSnackBar.showSnackBar(context, state.errorMessage);
                }
                return const Text('');
              },
            )
          ],
        ),
      )),
    );
  }

  Widget buildTextField({
    TextEditingController? controller,
    String label = '',
    bool isMultiline = false,
    bool isDropdown = false,
    List<String>? dropdownItems,
    ValueChanged<String>? onDropdownItemSelected,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: SizedBox(
        height: isMultiline ? 15.h : 7.h,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.kred),
            borderRadius: BorderRadius.circular(10.0),
            color: AppColors.kwhite,
          ),
          child: isDropdown
              ? TextField(
                  readOnly: true,
                  controller: controller,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    suffixIcon: PopupMenuButton<String>(
                      icon: Icon(
                        Icons.arrow_drop_down,
                        size: 10.sp,
                      ),
                      onSelected: onDropdownItemSelected,
                      itemBuilder: (BuildContext context) {
                        return dropdownItems!.map((String address) {
                          return PopupMenuItem<String>(
                            value: address,
                            child: Column(
                              children: [
                                Text(address, style: sans12light),
                                const Divider(),
                              ],
                            ),
                          );
                        }).toList();
                      },
                    ),
                  ),
                )
              : TextField(
                  controller: controller,
                  maxLines: isMultiline ? 5 : 1,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                  ),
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
