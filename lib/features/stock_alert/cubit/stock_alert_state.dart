part of 'stock_alert_cubit.dart';

class StockAlertState extends Equatable {
  final bool loading;
  final List<StockAlertModel> products;
  final String? error;

  const StockAlertState({
    this.loading = false,
    this.products = const [],
    this.error,
  });

  StockAlertState copyWith({
    bool? loading,
    List<StockAlertModel>? products,
    String? error,
  }) {
    return StockAlertState(
      loading: loading ?? this.loading,
      products: products ?? this.products,
      error: error,
    );
  }

  @override
  List<Object?> get props => [loading, products, error];
}
