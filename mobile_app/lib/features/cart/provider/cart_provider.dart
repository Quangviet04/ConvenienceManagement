import 'package:flutter/material.dart';
import 'package:mobile_app/core/session/session.dart';

import '../model/cart_model.dart';
import '../service/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _service = CartService();

  CartModel? cart;

  bool isLoading = false;

  Future<void> loadCart() async {
    final customerId = await Session.customerId();
    if (customerId == null) return;

    isLoading = true;
    notifyListeners();

    cart = await _service.getCart(customerId);

    isLoading = false;
    notifyListeners();
  }

  Future<void> addToCart({required int productId}) async {
    final customerId = await Session.customerId();
    if (customerId == null) return;
    await _service.addToCart(
      customerId: customerId,
      productId: productId,
      quantity: 1,
    );
  }

  Future<void> removeItem(int cartItemId) async {
    final customerId = await Session.customerId();
    if (customerId == null) return;
    await _service.removeItem(cartItemId);

    await loadCart();
  }
}
