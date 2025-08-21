/*
 * File: print_file_structure.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:21/10/2024.
 */

// Your Dart code goes here
import 'dart:io';

import 'package:ezkrt/Utils/app_logs.dart';

void main() {
  final directory = Directory('lib');
  printDirectory(directory, 0);
}

void printDirectory(Directory dir, int level) {
  dir.listSync().forEach((entity) {
    if (entity is Directory) {
      AppLogs.print('${'  ' * level}|-- ${entity.path.split('/').last}');
      printDirectory(entity, level + 1);
    } else if (entity is File) {
      AppLogs.print('${'  ' * level}|-- ${entity.path.split('/').last}');
    }
  });
}
