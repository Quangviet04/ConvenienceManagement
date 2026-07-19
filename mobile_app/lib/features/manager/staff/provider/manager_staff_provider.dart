import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/inventory/model/manager_store_model.dart';
import 'package:mobile_app/features/manager/staff/model/update_staff_request.dart';

import '../model/manager_staff_model.dart';
import '../service/manager_staff_service.dart';

class ManagerStaffProvider extends ChangeNotifier {
  final ManagerStaffService _service = ManagerStaffService();

  bool isLoading = false;

  List<ManagerStaffModel> staffs = [];

  List<ManagerStoreModel> stores = [];

  Future<void> loadStaffs() async {
    isLoading = true;

    notifyListeners();

    staffs = await _service.getStaffs();

    isLoading = false;

    notifyListeners();
  }

  Future<void> searchStaff(String keyword) async {
    isLoading = true;

    notifyListeners();

    staffs = await _service.searchStaff(keyword);

    isLoading = false;

    notifyListeners();
  }

  Future<void> filterByStore(int storeId) async {
    isLoading = true;

    notifyListeners();

    staffs = await _service.filterByStore(storeId);

    isLoading = false;

    notifyListeners();
  }

  Future<void> loadStores() async {
    stores = await _service.getStores();

    notifyListeners();
  }

  Future<void> updateStaff(int staffId, UpdateStaffRequest request) async {
    await _service.updateStaff(staffId, request);

    await loadStaffs();
  }

  Future<void> updateStatus(int staffId, String status) async {
    await _service.updateStatus(staffId, status);

    await loadStaffs();
  }
}
