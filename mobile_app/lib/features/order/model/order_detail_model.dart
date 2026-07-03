import 'order_detail_item_model.dart';

class OrderDetailModel {
  final int orderId;
  final double totalAmount;
  final double finalAmount;
  final String paymentStatus;
  final String orderStatus;
  final List<OrderDetailItemModel> items;

  OrderDetailModel({
    required this.orderId,
    required this.totalAmount,
    required this.finalAmount,
    required this.paymentStatus,
    required this.orderStatus,
    required this.items,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      orderId: json["orderId"],
      totalAmount: (json["totalAmount"] as num).toDouble(),
      finalAmount: (json["finalAmount"] as num).toDouble(),
      paymentStatus: json["paymentStatus"],
      orderStatus: json["orderStatus"],
      items: (json["items"] as List)
          .map((e) => OrderDetailItemModel.fromJson(e))
          .toList(),
    );
  }
}
