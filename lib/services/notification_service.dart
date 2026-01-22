import 'dart:convert';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/routes/router.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.data.isNotEmpty || message.notification != null) {
    NotificationService.triggerNotify(
      channelId: 'global_channel',
      channelName: 'Global Notification',
      message: message,
      payload: message.data['payload'],
    );
  }
}

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class NotificationService {
  static late UserProvider userProvider;

  static Future<void> init() async {
    await Firebase.initializeApp();
    createNotificationChannels('global_channel', 'Global Notification');
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }

  static Future<void> createNotificationChannels(
    String channelId,
    String channelName,
  ) async {
    final AndroidNotificationChannel callChannel = AndroidNotificationChannel(
      channelId,
      channelName,
      importance: Importance.high,
    );

    await flutterLocalNotificationsPlugin.initialize(
      InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (details) {
        final payload = jsonDecode(details.payload!)['rentalId'];
        if (payload != null) {
          router.pushNamed('notification');
        }
      },
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(callChannel);
  }

  static void triggerNotify({
    required String channelId,
    required String channelName,
    String? icon,
    required RemoteMessage message,
    String? description,
    String? payload,
  }) async {
    final AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          channelId,
          channelName,
          channelDescription: description,
          importance: Importance.max,
          priority: Priority.high,
          icon: icon,
        );
    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );
    await flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message.data['title'],
      message.data['body'],
      notificationDetails,
      payload: payload,
    );
  }
}
