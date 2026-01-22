import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import '../app/app.dart';
import 'data/providers/notification_provider.dart';
import 'data/services/FCM/fcm_listener.dart';
import 'data/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔴 REQUIRED for Windows desktop plugins
  if (Platform.isWindows) {
    DartPluginRegistrant.ensureInitialized();
  }

  // 🔥 REQUIRED — Firebase MUST be initialized BEFORE FCM
  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform, // use if firebase_options.dart exists
    );
  }

  // 🔔 Local notifications (ALL platforms)
  await NotificationService.init();

  // 🔥 FCM listener (Android only — safe no-op on Windows)
  if (Platform.isAndroid) {
    await FcmListener.init();
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: const TaskFlowApp(),
    ),
  );
}
