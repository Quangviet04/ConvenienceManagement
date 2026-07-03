import 'package:flutter/material.dart';

import '../model/inventory_model.dart';
import '../service/inventory_service.dart';

class InventoryProvider extends ChangeNotifier {
  final InventoryService _service = InventoryService();

  bool isLoading = false;

  List<InventoryModel> inventories = [];

  Future<void> loadInventory(int storeId) async {
    isLoading = true;
    notifyListeners();

    inventories = await _service.getInventory(storeId);

    isLoading = false;
    notifyListeners();
  }
}
