class OrderResponse {
  final int orderId;
  final double totalAmount;
  final double finalAmount;
  final String paymentStatus;
  final String orderStatus;

  OrderResponse({
    required this.orderId,
    required this.totalAmount,
    required this.finalAmount,
    required this.paymentStatus,
    required this.orderStatus,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      orderId: json["orderId"],
      totalAmount: (json["totalAmount"] as num).toDouble(),
      finalAmount: (json["finalAmount"] as num).toDouble(),
      paymentStatus: json["paymentStatus"],
      orderStatus: json["orderStatus"],
    );
  }
}
