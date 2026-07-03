import 'package:flutter/material.dart';

import '../model/voucher_model.dart';
import '../service/voucher_service.dart';

class VoucherProvider extends ChangeNotifier {
  final VoucherService _service = VoucherService();

  List<VoucherModel> vouchers = [];

  Future<void> loadVouchers() async {
    vouchers = await _service.getVouchers();

    notifyListeners();
  }
}
