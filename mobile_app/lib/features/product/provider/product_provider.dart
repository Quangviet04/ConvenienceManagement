import 'package:flutter/material.dart';

import '../model/product_model.dart';
import '../service/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _service = ProductService();

  bool isLoading = false;

  List<ProductModel> products = [];

  Future<void> loadProducts() async {
    try {
      isLoading = true;
      notifyListeners();

      products = await _service.getAllProducts();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchProducts(String keyword) async {
    isLoading = true;
    notifyListeners();

    products = await _service.searchProducts(keyword);

    isLoading = false;
    notifyListeners();
  }
}
