import '../models/sales_record.dart';

class SalesAggregate {
  final double omzetHariIni;
  final double perubahanPersen;
  final int totalTransaksi;
  final int totalItemTerjual;

  SalesAggregate({
    required this.omzetHariIni,
    required this.perubahanPersen,
    required this.totalTransaksi,
    required this.totalItemTerjual,
  });

  factory SalesAggregate.fromRecords(List<SalesRecord> records) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    double omzetToday = 0;
    double omzetYesterday = 0;
    int totalTrxToday = 0;
    int totalItemTerjual = 0;

    final countProduk = <String, int>{};

    for (var r in records) {
      final d = DateTime(r.date.year, r.date.month, r.date.day);

      if (d == today) {
        omzetToday += r.totalPrice;
        totalItemTerjual += r.quantity;
        totalTrxToday++;
        countProduk[r.productId] = (countProduk[r.productId] ?? 0) + r.quantity;
      }

      if (d == yesterday) {
        omzetYesterday += r.totalPrice;
      }
    }

    // hitung persentase perubahan omzet
    double perubahanPersen = 0;
    if (omzetYesterday > 0) {
      perubahanPersen = ((omzetToday - omzetYesterday) / omzetYesterday) * 100;
    }

    return SalesAggregate(
      omzetHariIni: omzetToday,
      perubahanPersen: perubahanPersen,
      totalTransaksi: totalTrxToday,
      totalItemTerjual: totalItemTerjual,
    );
  }
}
