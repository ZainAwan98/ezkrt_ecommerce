/*
 * File: fcm_handler.dart
 * ------------------------
 * Created By: Mubashir Nawaz
 * Last Modified By: Mubashir Nawaz
 * Last Modified Date:19/11/2024.
 */

import 'package:ezkrt/Utils/navigation_service.dart';
import 'package:ezkrt/deeplinks_route.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'controller_singelton.dart';

class NotificationHandler {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  final _tabController = persistentTabControllerSingleton.controller;
  Future<void> initNotifications() async {
    await _initLocalNotifications();
    await _setupFCM();
  }

  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings initializationSettingsIos =
        DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );
    InitializationSettings initializationSettings =
        const InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: initializationSettingsIos);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: onDidReceiveNotifications);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    await createNotificationChannel();
  }

  Future<void> onDidReceiveNotifications(NotificationResponse details) async {
    final notification = details.payload;
    if (notification != null) {
      DeeplinksRoute().decideRoute(
        NavigationService.navigatorKey.currentContext,
        notification,
      );
    }
  }

  Future<void> _setupFCM() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      announcement: true,
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(0, message.notification?.title ?? '',
          message.notification?.body ?? '', message.data['link']);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.data['link'] != null) {
        DeeplinksRoute().decideRoute(
          NavigationService.navigatorKey.currentContext,
          message.data['link'],
        );
      }
    });
    _firebaseMessaging.getInitialMessage().then((RemoteMessage? message) {
      try {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (message?.data['link'] != null) {
            DeeplinksRoute().decideRoute(
              NavigationService.navigatorKey.currentContext,
              message?.data['link'],
            );
          }
        });
      } catch (e) {}
    });
  }

  Future<void> createNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'notification_channel',
      'Notifications',
      description: 'description',
      playSound: true,
      importance: Importance.high,
    );
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> _showLocalNotification(
      int id, String title, String body, String link) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'notification_channel',
      'Notifications',
      channelDescription: 'description',
      icon:
          'ic_notification', // Make sure this points to a valid icon in your project
      playSound: true,
      importance: Importance.high,
    );

    const DarwinNotificationDetails iosPlatform = DarwinNotificationDetails(
        presentAlert: true, presentBadge: true, presentSound: true);
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics, iOS: iosPlatform);
    await flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      platformChannelSpecifics,
      payload: link,
    );
  }

  _showNotificationDialog(context, String link) {
    return showDialog(
      context: NavigationService.navigatorKey.currentContext ?? context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Dialog"),
          content: Text(link),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
