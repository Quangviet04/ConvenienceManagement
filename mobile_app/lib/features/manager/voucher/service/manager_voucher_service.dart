import 'package:dio/dio.dart';
import 'package:mobile_app/features/manager/voucher/model/create_voucher_request.dart';

import '../../../../core/network/api_client.dart';
import '../model/manager_voucher_model.dart';
import '../model/update_voucher_request.dart';

class ManagerVoucherService {
  Future<List<ManagerVoucherModel>> getVouchers() async {
    Response response = await ApiClient.dio.get("/manager/vouchers");

    return (response.data as List)
        .map((e) => ManagerVoucherModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerVoucherModel>> searchVoucher(String keyword) async {
    Response response = await ApiClient.dio.get(
      "/manager/vouchers/search",
      queryParameters: {"keyword": keyword},
    );

    return (response.data as List)
        .map((e) => ManagerVoucherModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerVoucherModel>> filterVoucher(String status) async {
    Response response = await ApiClient.dio.get(
      "/manager/vouchers/filter",
      queryParameters: {"status": status},
    );

    return (response.data as List)
        .map((e) => ManagerVoucherModel.fromJson(e))
        .toList();
  }

  Future<void> createVoucher(CreateVoucherRequest request) async {
    await ApiClient.dio.post("/manager/vouchers", data: request.toJson());
  }

  Future<void> updateVoucher(
    int voucherId,
    UpdateVoucherRequest request,
  ) async {
    await ApiClient.dio.put(
      "/manager/vouchers/$voucherId",
      data: request.toJson(),
    );
  }

  Future<void> updateStatus(int voucherId, String status) async {
    await ApiClient.dio.patch(
      "/manager/vouchers/$voucherId/status",
      queryParameters: {"status": status},
    );
  }
}
