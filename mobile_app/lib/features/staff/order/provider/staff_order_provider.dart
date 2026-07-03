import 'package:flutter/material.dart';

import '../model/staff_order_model.dart';
import '../service/staff_order_service.dart';

class StaffOrderProvider extends ChangeNotifier {
  final StaffOrderService _service = StaffOrderService();

  bool isLoading = false;

  List<StaffOrderModel> orders = [];

  Future<void> loadOrders() async {
    isLoading = true;

    notifyListeners();

    orders = await _service.getPendingOrders();

    isLoading = false;

    notifyListeners();
  }

  Future<void> acceptOrder(int orderId) async {
    await _service.acceptOrder(orderId);

    await loadOrders();
  }

  Future<void> completeOrder(int orderId) async {
    await _service.completeOrder(orderId);

    await loadOrders();
  }
}
