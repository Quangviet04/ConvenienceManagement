import 'package:mobile_app/core/network/api_client.dart';

import '../model/staff_order_model.dart';

class StaffOrderService {
  Future<List<StaffOrderModel>> getPendingOrders() async {
    final response = await ApiClient.dio.get("/staff/orders/pending");

    return (response.data as List)
        .map((e) => StaffOrderModel.fromJson(e))
        .toList();
  }

  Future<void> acceptOrder(int orderId) async {
    await ApiClient.dio.put("/staff/orders/$orderId/accept");
  }

  Future<void> completeOrder(int orderId) async {
    await ApiClient.dio.put("/staff/orders/$orderId/complete");
  }
}
