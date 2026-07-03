import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../model/checkout_request.dart';
import '../model/order_response.dart';
import '../model/order_history_model.dart';
import '../model/order_detail_model.dart';

class OrderService {
  Future<OrderResponse> checkout(CheckoutRequest request) async {
    try {
      final response = await ApiClient.dio.post(
        "/orders/checkout",
        data: request.toJson(),
      );
      print("CHECKOUT RESPONSE:");

      print(response.data);

      return OrderResponse.fromJson(response.data);
    } on DioException catch (e) {
      print("STATUS:");
      print(e.response?.statusCode);

      print("BODY:");
      print(e.response?.data);

      rethrow;
    }
  }

  Future<List<OrderHistoryModel>> getOrderHistory(int customerId) async {
    final response = await ApiClient.dio.get("/orders/history/$customerId");

    return (response.data as List)
        .map((e) => OrderHistoryModel.fromJson(e))
        .toList();
  }

  Future<OrderDetailModel> getOrderDetail(int orderId) async {
    final response = await ApiClient.dio.get("/orders/$orderId");

    return OrderDetailModel.fromJson(response.data);
  }
}
