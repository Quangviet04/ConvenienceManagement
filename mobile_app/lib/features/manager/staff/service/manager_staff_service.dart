import 'package:dio/dio.dart';
import 'package:mobile_app/features/manager/inventory/model/manager_store_model.dart';
import '../model/update_staff_request.dart';

import '../../../../core/network/api_client.dart';
import '../model/manager_staff_model.dart';

class ManagerStaffService {
  Future<List<ManagerStaffModel>> getStaffs() async {
    Response response = await ApiClient.dio.get("/manager/staffs");

    return (response.data as List)
        .map((e) => ManagerStaffModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerStaffModel>> searchStaff(String keyword) async {
    Response response = await ApiClient.dio.get(
      "/manager/staffs/search",
      queryParameters: {"keyword": keyword},
    );

    return (response.data as List)
        .map((e) => ManagerStaffModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerStaffModel>> filterByStore(int storeId) async {
    Response response = await ApiClient.dio.get(
      "/manager/staffs/store",

      queryParameters: {"storeId": storeId},
    );

    return (response.data as List)
        .map((e) => ManagerStaffModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerStoreModel>> getStores() async {
    Response response = await ApiClient.dio.get("/manager/staffs/stores");

    return (response.data as List)
        .map((e) => ManagerStoreModel.fromJson(e))
        .toList();
  }

  Future<void> updateStaff(int staffId, UpdateStaffRequest request) async {
    await ApiClient.dio.put("/manager/staffs/$staffId", data: request.toJson());
  }

  Future<void> updateStatus(int staffId, String status) async {
    await ApiClient.dio.patch(
      "/manager/staffs/$staffId/status",
      queryParameters: {"status": status},
    );
  }
}
