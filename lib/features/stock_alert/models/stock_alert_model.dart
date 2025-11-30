class StockAlertModel {
  final String productName;
  final int stock;

  StockAlertModel({required this.productName, required this.stock});

  factory StockAlertModel.fromMap(Map<String, dynamic> map) {
    return StockAlertModel(
      productName: map['nama'] as String,
      stock: map['stok'] as int,
    );
  }
}
