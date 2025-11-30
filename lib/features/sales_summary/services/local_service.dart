import 'package:sqflite/sqflite.dart';
import 'package:warung_ku/core/databasae/database_helper.dart';
import 'package:warung_ku/features/sales_summary/models/sales_record.dart';

class LocalService {
  static final LocalService instance = LocalService._init();

  LocalService._init();

  Future<Database> get database async => await DatabaseHelper.instance.database;

  Future<Map<String, dynamic>> getSalesSummaryToday() async {
    final db = await database;

    final trx = await db.query('transactions');
    final items = await db.query('transaction_items');
    final products = await db.query('products');

    final trxById = {for (var t in trx) t['id']: t};
    final productById = {for (var p in products) p['id']: p};

    final List<SalesRecord> records = [];

    for (var item in items) {
      final trxData = trxById[item['transaction_id']];
      final product = productById[item['product_id']];

      if (trxData == null || product == null) continue;

      records.add(
        SalesRecord(
          id: item['id'] as String,
          productId: item['product_id'] as String,
          productName: product['nama'] as String,
          quantity: item['qty'] as int,
          unitPrice: (product['harga'] as num).toDouble(),
          date: DateTime.parse(trxData['date'] as String),
        ),
      );
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    double omzetToday = 0;
    double omzetYesterday = 0;
    int totalItemTerjual = 0;

    final trxTodayQuery = await db.rawQuery('''
      SELECT COUNT(*) AS total
      FROM transactions
      WHERE date LIKE '${today.year}-${today.month}-${today.day}%';
    ''');

    final totalTrxToday = (trxTodayQuery.first['total'] as int?) ?? 0;

    final countProduk = <String, int>{}; // productId : qty terjual

    for (var r in records) {
      final d = DateTime(r.date.year, r.date.month, r.date.day);

      if (d == today) {
        omzetToday += r.totalPrice;
        totalItemTerjual += r.quantity;
        // totalTrxToday++;
        countProduk[r.productId] = (countProduk[r.productId] ?? 0) + r.quantity;
      }

      if (d == yesterday) {
        omzetYesterday += r.totalPrice;
      }
    }

    double perubahanPersen = 0;
    if (omzetYesterday > 0) {
      perubahanPersen = ((omzetToday - omzetYesterday) / omzetYesterday) * 100;
    }

    // ===================== TOP 3 PRODUK TERLARIS =====================
    List<Map<String, dynamic>> topProducts = [];

    if (countProduk.isNotEmpty) {
      final sorted = countProduk.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value)); // urutkan desc

      final top3 = sorted.take(3);

      for (var entry in top3) {
        final p = productById[entry.key];
        topProducts.add({"nama": p!['nama'], "qty": entry.value});
      }
    }

    return {
      "omzetHariIni": omzetToday,
      "perubahanPersen": perubahanPersen,
      "totalTransaksi": totalTrxToday,
      "totalItemTerjual": totalItemTerjual,
      "topProducts": topProducts, // ⭐ LIST TOP 3
    };
  }
}
