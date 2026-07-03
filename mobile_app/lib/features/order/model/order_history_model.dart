class OrderHistoryModel {
  final int orderId;
  final double totalAmount;
  final String orderStatus;
  final String paymentStatus;

  OrderHistoryModel({
    required this.orderId,
    required this.totalAmount,
    required this.orderStatus,
    required this.paymentStatus,
  });

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) {
    return OrderHistoryModel(
      orderId: json["orderId"],
      totalAmount: (json["totalAmount"] as num).toDouble(),
      orderStatus: json["orderStatus"],
      paymentStatus: json["paymentStatus"],
    );
  }
}
