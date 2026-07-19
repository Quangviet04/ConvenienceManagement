import 'package:dio/dio.dart';
import 'package:mobile_app/features/manager/inventory/model/manager_store_model.dart';
import 'package:mobile_app/features/manager/inventory/model/update_inventory_request.dart';

import '../../../../core/network/api_client.dart';
import '../model/manager_inventory_model.dart';

class ManagerInventoryService {
  Future<List<ManagerInventoryModel>> getInventories() async {
    Response response = await ApiClient.dio.get("/manager/inventories");

    return (response.data as List)
        .map((e) => ManagerInventoryModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerInventoryModel>> searchInventory(String keyword) async {
    Response response = await ApiClient.dio.get(
      "/manager/inventories/search",
      queryParameters: {"keyword": keyword},
    );

    return (response.data as List)
        .map((e) => ManagerInventoryModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerStoreModel>> getStores() async {
    Response response = await ApiClient.dio.get("/manager/inventories/stores");

    return (response.data as List)
        .map((e) => ManagerStoreModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerInventoryModel>> filterStore(int storeId) async {
    Response response = await ApiClient.dio.get(
      "/manager/inventories/store",
      queryParameters: {"storeId": storeId},
    );

    return (response.data as List)
        .map((e) => ManagerInventoryModel.fromJson(e))
        .toList();
  }

  Future<List<ManagerInventoryModel>> lowStock() async {
    Response response = await ApiClient.dio.get(
      "/manager/inventories/low-stock",
    );

    return (response.data as List)
        .map((e) => ManagerInventoryModel.fromJson(e))
        .toList();
  }

  Future<void> updateInventory(
    int storeId,
    int productId,
    UpdateInventoryRequest request,
  ) async {
    await ApiClient.dio.put(
      "/manager/inventories",
      queryParameters: {"storeId": storeId, "productId": productId},
      data: request.toJson(),
    );
  }
}
