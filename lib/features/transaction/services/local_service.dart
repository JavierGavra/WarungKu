import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'package:warung_ku/core/databasae/database_helper.dart';
import '../models/product.dart';

class LocalService {
  static final LocalService instance = LocalService._init();

  LocalService._init();

  Future<Database> get database async => await DatabaseHelper.instance.database;

  // ===================== PRODUCTS =====================

  Future<List<Product>> getLocalProducts() async {
    final db = await database;
    final data = await db.query(
      "products",
      where: "is_deleted = 0",
      orderBy: "updated_at DESC",
    );
    return data.map((e) => Product.fromMap(e)).toList();
  }

  Future<void> updateProductStock(Product p, int qty) async {
    final db = await database;
    await db.update(
      "products",
      {
        "stok": p.stok - qty,
        "updated_at": DateTime.now().toIso8601String(),
        "is_local": 1,
      },
      where: "id = ?",
      whereArgs: [p.id],
    );
  }

  // ===================== TRANSACTIONS =====================

  Future<String> createTransaction({required Map<Product, int> cart}) async {
    final db = await database;
    final trxId = const Uuid().v4();
    int total = 0;

    for (var entry in cart.entries) {
      total += entry.key.harga * entry.value;
    }

    await db.insert("transactions", {
      "id": trxId,
      "total": total,
      "date": DateTime.now().toIso8601String(),
      "is_local": 1,
    });

    for (var entry in cart.entries) {
      final p = entry.key;
      final qty = entry.value;

      await db.insert("transaction_items", {
        "id": const Uuid().v4(),
        "transaction_id": trxId,
        "product_id": p.id,
        "qty": qty,
        "subtotal": p.harga * qty,
      });

      await updateProductStock(p, qty);
    }

    return trxId;
  }

  Future<int> amountOfTransaction() async {
    final db = await database;
    final x = await db.query('transactions');
    return x.length;
  }
}
