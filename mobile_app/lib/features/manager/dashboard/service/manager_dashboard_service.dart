import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../model/manager_dashboard_model.dart';

class ManagerDashboardService {
  Future<ManagerDashboardModel> getDashboard() async {
    Response response = await ApiClient.dio.get("/manager/dashboard");

    return ManagerDashboardModel.fromJson(response.data);
  }
}
