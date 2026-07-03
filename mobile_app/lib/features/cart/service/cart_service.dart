import '../../../core/network/api_client.dart';
import '../model/cart_model.dart';

class CartService {
  Future<void> addToCart({
    required int customerId,
    required int productId,
    required int quantity,
  }) async {
    await ApiClient.dio.post(
      "/cart/items",
      data: {
        "customerId": customerId,
        "productId": productId,
        "quantity": quantity,
      },
    );
  }

  Future<CartModel> getCart(int customerId) async {
    final response = await ApiClient.dio.get("/cart/$customerId");

    return CartModel.fromJson(response.data);
  }

  Future<void> removeItem(int cartItemId) async {
    await ApiClient.dio.delete("/cart/items/$cartItemId");
  }
}
