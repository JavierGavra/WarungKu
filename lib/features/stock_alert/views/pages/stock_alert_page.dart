import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:warung_ku/features/stock_alert/cubit/stock_alert_cubit.dart';
import 'package:warung_ku/features/stock_alert/models/stock_alert_model.dart';

class StockAlertPage extends StatelessWidget {
  const StockAlertPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StockAlertCubit()..loadLowStock(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Peringatan Stok")),
        body: BlocBuilder<StockAlertCubit, StockAlertState>(
          builder: (context, state) {
            if (state.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.products.isEmpty) {
              return const Center(
                child: Text("Tidak ada produk yang kekurangan stok 👌"),
              );
            }

            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (_, i) {
                final p = state.products[i];
                final isLow = true;
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Icon(
                      isLow ? Icons.warning : Icons.check_circle,
                      color: isLow ? Colors.red : Colors.green,
                    ),
                    title: Text(p.productName),
                    subtitle: Text("Stock: ${p.stock}"),
                    trailing: isLow
                        ? const Text(
                            "LOW STOCK",
                            style: TextStyle(color: Colors.red),
                          )
                        : const Text(
                            "OK",
                            style: TextStyle(color: Colors.green),
                          ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
