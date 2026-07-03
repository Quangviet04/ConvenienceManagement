import 'package:flutter/material.dart';

import '../model/create_product_request.dart';
import '../model/manager_product_model.dart';
import '../model/update_product_request.dart';
import '../service/manager_product_service.dart';

class ManagerProductProvider extends ChangeNotifier {
  final ManagerProductService _service = ManagerProductService();

  bool isLoading = false;

  List<ManagerProductModel> products = [];

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();

    products = await _service.getProducts();

    isLoading = false;
    notifyListeners();
  }

  Future<void> createProduct(CreateProductRequest request) async {
    await _service.createProduct(request);

    await loadProducts();
  }

  Future<void> updateProduct(
    int productId,
    UpdateProductRequest request,
  ) async {
    await _service.updateProduct(productId, request);

    await loadProducts();
  }

  Future<void> updateStatus(int productId, bool isActive) async {
    await _service.updateStatus(productId, isActive);

    await loadProducts();
  }

  Future<void> filterCategory(int categoryId) async {
    isLoading = true;
    notifyListeners();

    products = await _service.filterCategory(categoryId);

    isLoading = false;
    notifyListeners();
  }
}
