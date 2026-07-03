import 'package:flutter/material.dart';
import 'package:mobile_app/core/session/session.dart';

import '../model/checkout_request.dart';
import '../model/order_response.dart';
import '../service/order_service.dart';
import '../model/order_history_model.dart';
import '../model/order_detail_model.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _service = OrderService();

  bool isLoading = false;

  OrderResponse? order;
  OrderDetailModel? orderDetail;

  Future<void> checkout({String? voucherCode}) async {
    print("=================================");
    print("PROVIDER VOUCHER = $voucherCode");
    print("=================================");
    final customerId = await Session.customerId();

    if (customerId == null) return;
    try {
      isLoading = true;
      notifyListeners();

      order = await _service.checkout(
        CheckoutRequest(
          customerId: customerId,
          storeId: 1,
          voucherCode: voucherCode,
          orderType: "PICKUP",
        ),
      );
    } catch (e) {
      print("CHECKOUT ERROR");
      print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  List<OrderHistoryModel> histories = [];
  Future<void> loadHistory() async {
    final customerId = await Session.customerId();
    if (customerId == null) return;
    isLoading = true;
    notifyListeners();

    histories = await _service.getOrderHistory(customerId);

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadOrderDetail(int orderId) async {
    isLoading = true;
    notifyListeners();

    orderDetail = await _service.getOrderDetail(orderId);

    isLoading = false;
    notifyListeners();
  }
}
