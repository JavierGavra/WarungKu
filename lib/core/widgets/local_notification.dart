import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotification {
  static final notificationsPlugin = FlutterLocalNotificationsPlugin();

  static bool _isInitialized = false;

  static bool get isInitialized => _isInitialized;

  // INITIALIZE
  static Future<void> init() async {
    if (_isInitialized) return;

    const initSettingsAndroid = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initSettingsIos = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: initSettingsAndroid,
      iOS: initSettingsIos,
    );

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'daily_channel_id',
      'Daily Notifications',
      description: 'Daily Notification Channel',
      importance: Importance.max,
    );

    await _requestPermissions();

    await notificationsPlugin.initialize(initSettings);
    _isInitialized = true;
  }

  static Future<void> _requestPermissions() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        notificationsPlugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

    if (androidImplementation != null) {
      await androidImplementation.requestNotificationsPermission();
    }
  }
}

// SHOW NOTIFICATION
Future<void> showNotification({int id = 0, required int amount}) async {
  NotificationDetails notificationDetails = NotificationDetails(
    android: AndroidNotificationDetails(
      'daily_channel_id',
      'Daily Notifications',
      channelDescription: 'Daily Notification Channel',
      importance: Importance.max,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  final title = "Stok Produk Menipis";
  final body = "$amount barang perlu segera di-restock";

  await LocalNotification.notificationsPlugin.show(
    id,
    title,
    body,
    notificationDetails,
  );
}
