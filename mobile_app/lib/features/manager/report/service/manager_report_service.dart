import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../inventory/model/manager_store_model.dart';
import '../model/manager_report_model.dart';

class ManagerReportService {
  Future<List<ManagerReportModel>> getReports() async {
    Response response = await ApiClient.dio.get("/manager/reports");

    return (response.data as List)
        .map((e) => ManagerReportModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerReportModel>> searchReport(String keyword) async {
    Response response = await ApiClient.dio.get(
      "/manager/reports/search",
      queryParameters: {"keyword": keyword},
    );

    return (response.data as List)
        .map((e) => ManagerReportModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerReportModel>> filterByStore(int storeId) async {
    Response response = await ApiClient.dio.get(
      "/manager/reports/store",
      queryParameters: {"storeId": storeId},
    );

    return (response.data as List)
        .map((e) => ManagerReportModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerReportModel>> filterByType(String type) async {
    Response response = await ApiClient.dio.get(
      "/manager/reports/type",
      queryParameters: {"type": type},
    );

    return (response.data as List)
        .map((e) => ManagerReportModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerStoreModel>> getStores() async {
    Response response = await ApiClient.dio.get("/manager/staffs/stores");

    return (response.data as List)
        .map((e) => ManagerStoreModel.fromJson(e))
        .toList();
  }
}
