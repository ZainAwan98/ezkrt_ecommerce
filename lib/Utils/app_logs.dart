/*
 * File: app_logs.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:developer';

import 'package:flutter/foundation.dart';

class AppLogs {
  static applog(String identifier, String message) {
    if (kDebugMode) {
      return log("$identifier, $message");
    }
  }

  static debugPrint(String message) {
    if (kDebugMode) {
      return debugPrint(message);
    }
  }

  static print(String message) {
    if (kDebugMode) {
      return debugPrint(message);
    }
  }
}
