import 'package:ezkrt/Utils/app_colors.dart';
import 'package:ezkrt/Utils/padding.dart';
import 'package:ezkrt/Utils/sized_boxes.dart';
import 'package:ezkrt/view/screens/cart_checkout.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../Utils/text_styles.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  SettingsModel settingsModel = SettingsModel(
      heading: 'Notifications',
      subtitle:
          'Here you can turn on or off selected notifications related to your orders, shipping, and as well as upcoming deals, news and recommendations.',
      data: [
        Datum(
          title: 'Account & Shipping',
          subtitle: 'Delivery Updates and account alerts',
          list: [
            ListElement(
                title: 'Accounts',
                subtitle: 'Notifications about your orders and payments',
                value: false),
            ListElement(
                title: 'Shipping and Delivery',
                subtitle: 'Delivery and shipping alerts regarding your order',
                value: true),
          ],
        ),
        Datum(
          title: 'Deals and Recommendations',
          subtitle: 'Delivery Updates and account alerts',
          list: [
            ListElement(
                title: 'Savings',
                subtitle: 'Savings regarding your order',
                value: true)
          ],
        ),
      ]);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              size2,
              const LogoAndBackWidget(),
              size2,
              Container(
                alignment: Alignment.center,
                color: AppColors.kprofileBackgroundColor,
                width: 100.w,
                height: 5.h,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(10.w, 0, 0, 0),
                  child: Row(
                    children: [
                      Text(
                        "Settings".toUpperCase(),
                        style: sans12bold,
                      ),
                    ],
                  ),
                ),
              ),
              size2,
              Padding(
                padding: padding5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    size1,
                    Padding(
                      padding: padding5,
                      child: Text(
                        settingsModel.heading,
                        style: sans14.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    size2,
                    Padding(
                      padding: padding5,
                      child: Text(
                        settingsModel.subtitle,
                        style: sans12light,
                      ),
                    ),
                    size1,
                  ],
                ),
              ),
              Divider(
                thickness: 1.5.h,
                color: AppColors.kprofileBackgroundColor,
              ),
              size2,
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: settingsModel.data.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      size1,
                      Padding(
                        padding: EdgeInsets.fromLTRB(10.w, 0, 0, 0),
                        child: Text(
                          settingsModel.data[index].title,
                          style: sans14.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      size1,
                      Padding(
                        padding: EdgeInsets.fromLTRB(10.w, 0, 0, 0),
                        child: Text(
                          settingsModel.data[index].subtitle,
                          style: sans12light,
                        ),
                      ),
                      Padding(
                        padding: padding5,
                        child: Divider(
                          thickness: 0.2.h,
                          color: AppColors.kprofileBackgroundColor,
                        ),
                      ),
                      ...settingsModel.data[index].list.map((listItem) {
                        return Padding(
                          padding: padding5,
                          child: ListTile(
                            title: Text(
                              listItem.title,
                              style: sans12bold,
                            ),
                            subtitle: Text(
                              listItem.subtitle,
                              style: sans12light,
                            ),
                            trailing: Checkbox(
                              onChanged: (_) {
                                setState(() {
                                  listItem.value = !listItem.value;
                                });
                              },
                              value: listItem.value,
                            ),
                          ),
                        );
                      }),
                      if (index != settingsModel.data.length - 1)
                        Divider(
                          thickness: 1.5.h,
                          color: AppColors.kprofileBackgroundColor,
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsModel {
  String heading;
  String subtitle;
  List<Datum> data;

  SettingsModel({
    required this.heading,
    required this.subtitle,
    required this.data,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) => SettingsModel(
        heading: json["heading"],
        subtitle: json["subtitle"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "heading": heading,
        "subtitle": subtitle,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String title;
  String subtitle;
  List<ListElement> list;

  Datum({
    required this.title,
    required this.subtitle,
    required this.list,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        title: json["title"],
        subtitle: json["subtitle"],
        list: List<ListElement>.from(
            json["list"].map((x) => ListElement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "subtitle": subtitle,
        "list": List<dynamic>.from(list.map((x) => x.toJson())),
      };
}

class ListElement {
  String title;
  String subtitle;
  bool value;

  ListElement({
    required this.title,
    required this.subtitle,
    required this.value,
  });

  factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
        title: json["title"],
        subtitle: json["subtitle"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "subtitle": subtitle,
        "value": value,
      };
}
