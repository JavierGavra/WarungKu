import 'package:sqflite/sqflite.dart';
import 'package:warung_ku/core/databasae/database_helper.dart';
import 'package:warung_ku/features/product_catalog/models/product.dart';

class LocalService {
  static final LocalService instance = LocalService._init();

  LocalService._init();

  Future<Database> get database async => await DatabaseHelper.instance.database;

  Future<void> insertProduct(Product p) async {
    final db = await instance.database;
    await db.insert(
      "products",
      p.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Product>> getLocalProducts() async {
    final db = await instance.database;
    final data = await db.query(
      "products",
      where: "is_deleted = 0",
      orderBy: "updated_at DESC",
    );
    return data.map((e) => Product.fromMap(e)).toList();
  }

  Future<List<Product>> getUnsyncedProducts() async {
    final db = await instance.database;
    final data = await db.query("products", where: "is_local = 1");
    return data.map((e) => Product.fromMap(e)).toList();
  }

  Future<void> updateProduct(Product p) async {
    final db = await instance.database;
    await db.update("products", p.toMap(), where: "id = ?", whereArgs: [p.id]);
  }

  Future<void> deleteProductLocal(String id) async {
    final db = await instance.database;
    await db.update(
      "products",
      {"is_deleted": 1, "is_local": 1},
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
