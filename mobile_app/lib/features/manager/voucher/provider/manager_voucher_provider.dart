import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/voucher/model/create_voucher_request.dart';

import '../model/manager_voucher_model.dart';
import '../service/manager_voucher_service.dart';
import '../model/update_voucher_request.dart';

class ManagerVoucherProvider extends ChangeNotifier {
  final ManagerVoucherService _service = ManagerVoucherService();

  bool isLoading = false;

  List<ManagerVoucherModel> vouchers = [];

  Future<void> loadVouchers() async {
    isLoading = true;

    notifyListeners();

    vouchers = await _service.getVouchers();

    isLoading = false;

    notifyListeners();
  }

  Future<void> searchVoucher(String keyword) async {
    isLoading = true;

    notifyListeners();

    vouchers = await _service.searchVoucher(keyword);

    isLoading = false;

    notifyListeners();
  }

  Future<void> filterVoucher(String status) async {
    isLoading = true;

    notifyListeners();

    vouchers = await _service.filterVoucher(status);

    isLoading = false;

    notifyListeners();
  }

  Future<void> createVoucher(CreateVoucherRequest request) async {
    await _service.createVoucher(request);

    await loadVouchers();
  }

  Future<void> updateVoucher(
    int voucherId,
    UpdateVoucherRequest request,
  ) async {
    await _service.updateVoucher(voucherId, request);

    await loadVouchers();
  }

  Future<void> updateStatus(int voucherId, String status) async {
    await _service.updateStatus(voucherId, status);

    await loadVouchers();
  }
}
