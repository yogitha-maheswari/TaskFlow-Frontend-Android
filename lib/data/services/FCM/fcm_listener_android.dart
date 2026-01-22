import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../notification_service.dart';

class FcmListener {
  static Future<void> init() async {
    final messaging = FirebaseMessaging.instance;

    // 🔑 REQUIRED for Android 13+
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // 🔥 Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 FCM MESSAGE RECEIVED');

      final notification = message.notification;
      if (notification != null) {
        NotificationService.showNotification(
          title: notification.title ?? '',
          body: notification.body ?? '',
        );
      }
    });
  }
}
