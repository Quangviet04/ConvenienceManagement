import 'package:flutter/material.dart';
import 'package:mobile_app/core/session/session.dart';

import '../model/loyalty_model.dart';
import '../service/customer_service.dart';

class CustomerProvider extends ChangeNotifier {
  final CustomerService _service = CustomerService();

  LoyaltyModel? loyalty;

  bool isLoading = false;

  Future<void> loadLoyalty() async {
    final customerId = await Session.customerId();

    if (customerId == null) return;
    isLoading = true;
    notifyListeners();

    loyalty = await _service.getLoyalty(customerId);

    isLoading = false;
    notifyListeners();
  }
}
