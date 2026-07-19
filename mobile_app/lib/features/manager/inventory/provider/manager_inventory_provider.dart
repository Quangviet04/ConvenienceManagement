import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/inventory/model/manager_store_model.dart';
import 'package:mobile_app/features/manager/inventory/model/update_inventory_request.dart';

import '../model/manager_inventory_model.dart';
import '../service/manager_inventory_service.dart';

class ManagerInventoryProvider extends ChangeNotifier {
  final ManagerInventoryService _service = ManagerInventoryService();

  bool isLoading = false;

  List<ManagerInventoryModel> inventories = [];
  List<ManagerStoreModel> stores = [];

  Future<void> loadInventories() async {
    isLoading = true;

    notifyListeners();

    inventories = await _service.getInventories();

    isLoading = false;

    notifyListeners();
  }

  Future<void> searchInventory(String keyword) async {
    isLoading = true;

    notifyListeners();

    inventories = await _service.searchInventory(keyword);

    isLoading = false;

    notifyListeners();
  }

  Future<void> loadStores() async {
    stores = await _service.getStores();

    notifyListeners();
  }

  Future<void> filterStore(int storeId) async {
    isLoading = true;

    notifyListeners();

    inventories = await _service.filterStore(storeId);

    isLoading = false;

    notifyListeners();
  }

  Future<void> loadLowStock() async {
    isLoading = true;
    notifyListeners();

    inventories = await _service.lowStock();

    isLoading = false;
    notifyListeners();
  }

  Future<void> updateInventory(
    int storeId,
    int productId,
    UpdateInventoryRequest request,
  ) async {
    await _service.updateInventory(storeId, productId, request);

    await loadInventories();
  }
}
