import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'stock_alert_repository.dart';

class StockAlertService {
  final StockAlertRepository repo = StockAlertRepository();
  final FlutterLocalNotificationsPlugin notifier =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await notifier.initialize(const InitializationSettings(android: android));
  }

  Future<void> checkAndNotify() async {
    final products = await repo.getLowStockProducts();
    if (products.isEmpty) return;

    final title = "Stok Produk Menipis";
    final body = "${products.length} barang perlu segera di-restock";

    await notifier.show(
      1001,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'stock_alert',
          'Stock Alert',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}
