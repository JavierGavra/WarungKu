import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:warung_ku/features/sales_summary/services/sales_summary_repository.dart';
import '../views/widgets/daily.dart';
import '../views/widgets/item_sold.dart';
import '../views/widgets/most_sold.dart';
import '../views/widgets/total_transaction.dart';

class SalesSummaryPage extends StatefulWidget {
  const SalesSummaryPage({super.key});

  @override
  State<SalesSummaryPage> createState() => _SalesSummaryPageState();
}

class _SalesSummaryPageState extends State<SalesSummaryPage> {
  bool isLoading = true;
  Map<String, dynamic> summary = {};
  late final List top3;
  bool isOnline = false;
  StreamSubscription? connectionSub;

  @override
  void initState() {
    super.initState();
    loadData();
    checkConnection();
  }

  @override
  void dispose() {
    connectionSub?.cancel();
    super.dispose();
  }

  void checkConnection() async {
    final connectivity = Connectivity();

    // cek status saat init
    var result = await connectivity.checkConnectivity();
    setState(() => isOnline = result.single != ConnectivityResult.none);

    // listen perubahan status jaringan
    connectionSub = connectivity.onConnectivityChanged.listen((event) {
      setState(() => isOnline = event.single != ConnectivityResult.none);
    });
  }

  Future<void> loadData() async {
    setState(() => isLoading = true);
    summary = await SalesSummaryRepository.getSummary();
    top3 = summary['topProducts'] as List;
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final List<Color> colorTopList = [
      color.primary,
      color.secondary,
      color.tertiary,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ringkasan Penjualan'),
        backgroundColor: color.primary,
        foregroundColor: color.onPrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Icon(
              isOnline ? Icons.cloud_done : Icons.cloud_off,
              color: isOnline ? Colors.greenAccent : Colors.redAccent,
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey[100],
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  OmzetHariIniWidget(
                    omzetHariIni: summary['omzetHariIni'],
                    perubahanPersen: summary['perubahanPersen'],
                  ),
                  const SizedBox(height: 16),
                  TotalTransaksiWidget(
                    totalTransaksi: summary['totalTransaksi'],
                  ),
                  const SizedBox(height: 16),
                  ItemTerjualHariIniWidget(
                    totalItemTerjual: summary['totalItemTerjual'],
                    produkTerlaris: summary['produkTerlaris'],
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(top3.length, (index) {
                    final p = top3[index];
                    return ProdukTerlarisWidget(
                      namaProduk: p['nama'],
                      jumlahTerjual: p['qty'],
                      headColor: colorTopList[index],
                      number: index + 1,
                    );
                  }),
                ],
              ),
            ),
    );
  }
}
