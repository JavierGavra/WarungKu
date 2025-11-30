import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sqflite/sqflite.dart';
import 'package:warung_ku/core/databasae/database_helper.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(
        HomeState(totalProducts: 0, totalTransactionsToday: 0, lowStock: 0),
      );

  Future<void> loadStats() async {
    final db = await DatabaseHelper.instance.database;
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final p = Sqflite.firstIntValue(
      await db.rawQuery("SELECT COUNT(*) FROM products WHERE is_deleted = 0"),
    );

    final trx = Sqflite.firstIntValue(
      await db.rawQuery(
        "SELECT COUNT(*) FROM transactions WHERE date LIKE '$today%'",
      ),
    );

    final low = Sqflite.firstIntValue(
      await db.rawQuery(
        "SELECT COUNT(*) FROM products WHERE stok < 5 AND is_deleted = 0",
      ),
    );

    emit(
      HomeState(
        totalProducts: p ?? 0,
        totalTransactionsToday: trx ?? 0,
        lowStock: low ?? 0,
      ),
    );
  }
}
