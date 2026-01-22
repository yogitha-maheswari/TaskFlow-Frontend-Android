import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FcmService {
  static Future<String?> getToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    debugPrint('🔥 REAL FCM TOKEN = $token');
    return token;
  }
}
