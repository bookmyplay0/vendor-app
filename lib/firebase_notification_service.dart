import 'dart:convert';

import 'package:RegisterMyPlayOwner/utils/shared_preferences.dart';
import 'package:RegisterMyPlayOwner/view/main_page.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FirebaseNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  Future<void> initNotifications(BuildContext context) async {
    // Request permission
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Get token
    String? token = await _messaging.getToken();
    if(token!=null){
      print("Saved the token");
      UserSimplePreference.setFcmToken(token);
    }
    print('FCM Token: $token');

    // Local notification settings
    const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iOSInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
      iOS: iOSInit,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final payload = response.payload;
        if (payload != null) {
          final Map<String, dynamic> data = json.decode(payload);
          final String type = data['type'];
          final int typeId = int.parse(data['type_id'].toString());

          UserSimplePreference.setType(type);
          UserSimplePreference.setTypeId(typeId);

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MainPage()),
          );

        }
      },
    );

    // Foreground message listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('🔔 Foreground message: ${message.notification?.title}');
      print('🔔 Foreground message: ${message.notification?.body}');

      String? title = message.notification?.title ?? '';
      String? body = message.notification?.body ?? '';
      // String? id = message.data['id']; // Make sure your message has a custom 'id' field

      if(message.notification==null){
        print('Calling _showLocalNotification()...');
        _showLocalNotification(title, body, "1");
      }
    });

    // Background / Terminated tap
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        final Map<String, dynamic> data = message.data;
        final String type = data['type'];
        final int typeId = int.parse(data['type_id'].toString());

        UserSimplePreference.setType(type);
        UserSimplePreference.setTypeId(typeId);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MainPage()),
        );
    });
  }

  Future<void> _showLocalNotification(String? title, String? body, String? id) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      importance: Importance.max,
      priority: Priority.high,
    );
    const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iOSDetails
    );

    await _localNotifications.show(
      0,
      title,
      body,
      notificationDetails,
      payload: id, // Pass ID to be handled on tap
    );
  }
}
