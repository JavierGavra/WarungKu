import 'package:warung_ku/features/sales_summary/services/local_service.dart';

class SalesSummaryRepository {
  static final _local = LocalService.instance;

  static Future<Map<String, dynamic>> getSummary() async {
    return _local.getSalesSummaryToday();
  }
}
