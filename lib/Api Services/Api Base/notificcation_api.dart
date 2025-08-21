/*
 * File: notificcation_api.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:25/04/2024.
 */

// Your Dart code goes here

import 'dart:convert';
import 'dart:developer';

import 'package:ezkrt/Models/notification_model.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../view/Widgets/expireSessionWidget.dart';
import '../Api Header/api_header.dart';
import '../api_urls.dart';

class NotificationApi {
  NotificationModel notificationModel = NotificationModel();
  Future<NotificationModel> getNotifications() async {
    var response = await http.get(
      Uri.parse(baseUrl + notificationEndpoint),
      headers: ApiHeaders().wishlistHeader,
    );

    if (response.statusCode == 200) {
      notificationModel = NotificationModel.fromJson(jsonDecode(response.body));
      if (kDebugMode) {
        log(response.body);
      }
    } else if (response.statusCode == 401) {
      ExpireSessionWidget().expireSession();
    }
    return notificationModel;
  }
}
