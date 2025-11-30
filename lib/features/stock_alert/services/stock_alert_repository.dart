import 'package:warung_ku/core/databasae/database_helper.dart';

class StockAlertRepository {
  Future<List<Map<String, dynamic>>> getLowStockProducts({
    int minStok = 5,
  }) async {
    final db = await DatabaseHelper.instance.database;
    return await db.query(
      "products",
      where: "stok < ? AND is_deleted = 0",
      whereArgs: [minStok],
      orderBy: 'nama',
    );
  }
}
