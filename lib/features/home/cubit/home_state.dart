part of 'home_cubit.dart';

class HomeState extends Equatable {
  final int totalProducts;
  final int totalTransactionsToday;
  final int lowStock;

  const HomeState({
    required this.totalProducts,
    required this.totalTransactionsToday,
    required this.lowStock,
  });

  @override
  List<Object> get props => [totalProducts, totalTransactionsToday, lowStock];
}
