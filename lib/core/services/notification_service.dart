import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final NotificationService instance = NotificationService._();
  NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );

    await _plugin.initialize(initSettings);
  }

  Future<void> showStockAlert(String productName, int stock) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'stock_alert',
          'Stock Alert',
          channelDescription: 'Notifikasi stok menipis',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _plugin.show(
      1,
      "Stok Hampir Habis!",
      "$productName sisa $stock item",
      details,
    );
  }
}
