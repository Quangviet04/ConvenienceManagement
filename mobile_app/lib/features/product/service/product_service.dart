import '../../../core/network/api_client.dart';
import '../model/product_model.dart';

class ProductService {
  Future<List<ProductModel>> getAllProducts() async {
    final response = await ApiClient.dio.get("/products");

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }

  Future<List<ProductModel>> searchProducts(String keyword) async {
    final response = await ApiClient.dio.get(
      "/products/search",
      queryParameters: {"keyword": keyword},
    );

    return (response.data as List)
        .map((e) => ProductModel.fromJson(e))
        .toList();
  }
}
