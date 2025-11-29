import 'package:supabase_flutter/supabase_flutter.dart';
import 'local_service.dart';

class TransactionSyncService {
  static final supabase = Supabase.instance.client;

  /// 🔥 SYNC DATA DARI LOCAL → SUPABASE
  static Future<void> syncUp() async {
    final db = await LocalService.instance.database;

    // ambil transaksi yg belum diupload
    final trxList = await db.query("transactions", where: "is_local = 1");

    for (var trx in trxList) {
      final trxId = trx["id"];

      final items = await db.query(
        "transaction_items",
        where: "transaction_id = ?",
        whereArgs: [trxId],
      );

      // insert transaksi
      await supabase.from("transactions").upsert(trx);
      // insert item transaksi
      await supabase.from("transaction_items").upsert(items);

      // update is_local
      await db.update(
        "transactions",
        {"is_local": 0},
        where: "id = ?",
        whereArgs: [trxId],
      );
    }

    // upload produk yang berubah
    final productList = await db.query("products", where: "is_local = 1");
    for (var p in productList) {
      await supabase.from("products").upsert(p);

      await db.update(
        "products",
        {"is_local": 0},
        where: "id = ?",
        whereArgs: [p["id"]],
      );
    }
  }

  /// 🔥 SYNC DATA DARI SUPABASE → LOCAL (KHUSUS TRANSAKSI HARI INI)
  static Future<void> syncDownToday() async {
    final db = await LocalService.instance.database;

    final today = DateTime.now();
    final start = DateTime(
      today.year,
      today.month,
      today.day,
    ).toIso8601String();
    final end = DateTime(
      today.year,
      today.month,
      today.day,
      23,
      59,
      59,
    ).toIso8601String();

    // ambil transaksi hari ini dari supabase
    final trxRemote = await supabase
        .from("transactions")
        .select()
        .gte("date", start)
        .lte("date", end);

    for (var trx in trxRemote) {
      // cek apa transaksi sudah ada di local?
      final exists = await db.query(
        "transactions",
        where: "id = ?",
        whereArgs: [trx["id"]],
      );

      if (exists.isEmpty) {
        await db.insert("transactions", {
          ...trx,
          "is_local": 0, // sudah dari cloud
        });
      }

      // ambil transaction_items
      final itemsRemote = await supabase
          .from("transaction_items")
          .select()
          .eq("transaction_id", trx["id"]);

      for (var item in itemsRemote) {
        final existItem = await db.query(
          "transaction_items",
          where: "id = ?",
          whereArgs: [item["id"]],
        );

        if (existItem.isEmpty) {
          await db.insert("transaction_items", item);
        }
      }
    }
  }

  /// 🚀 FUNGSI UTAMA UNTUK DETEKSI ONLINE & SYNC BOLAK-BALIK
  static Future<void> runSmartSync() async {
    try {
      // cek koneksi supabase
      await supabase.from('products').select().limit(1);

      // upload local → cloud
      await syncUp();

      // download cloud (khusus hari ini) → local
      await syncDownToday();
    } catch (e) {
      // sedang offline → biarkan silent agar tidak bikin error UI
    }
  }
}
