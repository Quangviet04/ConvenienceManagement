class OrderDetailItemModel {
  final String productName;
  final int quantity;
  final double unitPrice;
  final double subtotal;

  OrderDetailItemModel({
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.subtotal,
  });

  factory OrderDetailItemModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailItemModel(
      productName: json["productName"],
      quantity: json["quantity"],
      unitPrice: (json["unitPrice"] as num).toDouble(),
      subtotal: (json["subtotal"] as num).toDouble(),
    );
  }
}
