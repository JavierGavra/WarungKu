import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:warung_ku/core/services/notification_service.dart';
import 'package:warung_ku/features/stock_alert/models/stock_alert_model.dart';
import 'package:warung_ku/features/stock_alert/services/stock_alert_repository.dart';

part 'stock_alert_state.dart';

class StockAlertCubit extends Cubit<StockAlertState> {
  final StockAlertRepository repository = StockAlertRepository();

  StockAlertCubit() : super(const StockAlertState());

  Future<void> loadLowStock() async {
    emit(state.copyWith(loading: true));
    try {
      final data = await repository.getLowStockProducts();
      final products = List.generate(
        data.length,
        (index) => StockAlertModel.fromMap(data[index]),
      );
      emit(state.copyWith(loading: false, products: products));

      // for (var item in products) {
      //   NotificationService.instance.showStockAlert(
      //     item.productName,
      //     item.stock,
      //   );
      // }
    } catch (e) {
      print(e);
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }
}
