// ignore_for_file: avoid_print

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:rentrack/models/notification_model.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/services/api_service.dart';
import 'package:rentrack/services/notification_service.dart';

class FcmServices {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final NotificationProvider notificationProvider;

  String? fcmToken;

  FcmServices({required this.notificationProvider}) {
    _initFCM();
    _getMessage();
  }

  Future<void> _initFCM() async {
    await messaging.requestPermission();
    fcmToken = await messaging.getToken();
  }

  void _getMessage() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final notification = NotificationModel.fromJson(message.data);
      notificationProvider.addData(notification);

      NotificationService.triggerNotify(
        channelId: 'global_channel',
        channelName: 'Global Notification',
        message: message,
        payload: message.data['payload'],
      );
    });

    // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {

    // });
  }

  void setFcmToken(String id, String token) async {
    fcmToken ??= await messaging.getToken();

    if (fcmToken != null) {
      await ApiService(token: token).setFcmToken(id, fcmToken!);
      // print("✅ FCM token berhasil dikirim ke server: $fcmToken");
    } else {
      print("⚠️ FCM token masih null, coba lagi nanti");
    }
  }
}
