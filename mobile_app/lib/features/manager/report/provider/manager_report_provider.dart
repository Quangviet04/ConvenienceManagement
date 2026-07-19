import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/inventory/model/manager_store_model.dart';

import '../model/manager_report_model.dart';
import '../service/manager_report_service.dart';

class ManagerReportProvider extends ChangeNotifier {
  final ManagerReportService _service = ManagerReportService();

  bool isLoading = false;

  List<ManagerReportModel> reports = [];

  List<ManagerStoreModel> stores = [];

  Future<void> loadReports() async {
    isLoading = true;

    notifyListeners();

    reports = await _service.getReports();

    isLoading = false;

    notifyListeners();
  }

  Future<void> searchReport(String keyword) async {
    isLoading = true;

    notifyListeners();

    reports = await _service.searchReport(keyword);

    isLoading = false;

    notifyListeners();
  }

  Future<void> filterStore(int storeId) async {
    isLoading = true;

    notifyListeners();

    reports = await _service.filterByStore(storeId);

    isLoading = false;

    notifyListeners();
  }

  Future<void> filterType(String type) async {
    isLoading = true;

    notifyListeners();

    reports = await _service.filterByType(type);

    isLoading = false;

    notifyListeners();
  }

  Future<void> loadStores() async {
    stores = await _service.getStores();

    notifyListeners();
  }
}
