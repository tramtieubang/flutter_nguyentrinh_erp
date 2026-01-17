import 'package:firebase_messaging/firebase_messaging.dart';

import '../events/notification_event.dart';

class FirebaseMessagingService {
  FirebaseMessagingService._();

  static Future<void> init() async {
    // Xin quyền (iOS / Android 13+)
    await FirebaseMessaging.instance.requestPermission();

    // App đang mở
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      NotificationEvent.notify();
    });

    // Click thông báo khi app nền
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      NotificationEvent.notify();
    });
  }
}
