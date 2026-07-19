import 'package:flutter/material.dart';

import '../model/manager_dashboard_model.dart';
import '../service/manager_dashboard_service.dart';

class ManagerDashboardProvider extends ChangeNotifier {
  final ManagerDashboardService _service = ManagerDashboardService();

  bool isLoading = false;

  ManagerDashboardModel? dashboard;

  Future<void> loadDashboard() async {
    isLoading = true;

    notifyListeners();

    dashboard = await _service.getDashboard();

    isLoading = false;

    notifyListeners();
  }
}
