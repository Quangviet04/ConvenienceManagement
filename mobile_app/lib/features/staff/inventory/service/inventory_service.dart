import 'package:mobile_app/core/network/api_client.dart';
import '../model/inventory_model.dart';

class InventoryService {
  Future<List<InventoryModel>> getInventory(int storeId) async {
    final response = await ApiClient.dio.get("/staff/inventory/$storeId");

    return (response.data as List)
        .map((e) => InventoryModel.fromJson(e))
        .toList();
  }
}
