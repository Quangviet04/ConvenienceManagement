class StaffOrderModel {
  final int orderId;
  final String customerName;
  final double totalAmount;
  final String orderStatus;
  final String paymentStatus;

  StaffOrderModel({
    required this.orderId,
    required this.customerName,
    required this.totalAmount,
    required this.orderStatus,
    required this.paymentStatus,
  });

  factory StaffOrderModel.fromJson(Map<String, dynamic> json) {
    return StaffOrderModel(
      orderId: json["orderId"],
      customerName: json["customerName"],
      totalAmount: (json["totalAmount"] as num).toDouble(),
      orderStatus: json["orderStatus"],
      paymentStatus: json["paymentStatus"],
    );
  }
}
