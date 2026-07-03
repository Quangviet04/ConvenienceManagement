import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../model/create_product_request.dart';
import '../model/manager_product_model.dart';
import '../model/update_product_request.dart';

class ManagerProductService {
  Future<List<ManagerProductModel>> getProducts() async {
    Response response = await ApiClient.dio.get("/manager/products");

    return (response.data as List)
        .map((e) => ManagerProductModel.fromJson(e))
        .toList();
  }

  Future<void> createProduct(CreateProductRequest request) async {
    await ApiClient.dio.post("/manager/products", data: request.toJson());
  }

  Future<void> updateProduct(
    int productId,
    UpdateProductRequest request,
  ) async {
    await ApiClient.dio.put(
      "/manager/products/$productId",
      data: request.toJson(),
    );
  }

  Future<void> updateStatus(int productId, bool isActive) async {
    await ApiClient.dio.patch(
      "/manager/products/$productId/status",
      data: isActive,
    );
  }

  Future<List<ManagerProductModel>> filterCategory(int categoryId) async {
    Response response = await ApiClient.dio.get(
      "/manager/products/category",
      queryParameters: {"categoryId": categoryId},
    );

    return (response.data as List)
        .map((e) => ManagerProductModel.fromJson(e))
        .toList();
  }
}
