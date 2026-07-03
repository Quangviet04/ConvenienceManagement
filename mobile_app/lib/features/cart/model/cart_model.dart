import 'cart_item_model.dart';

class CartModel {
  final int cartId;
  final int customerId;
  final double total;
  final List<CartItemModel> items;

  CartModel({
    required this.cartId,
    required this.customerId,
    required this.total,
    required this.items,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      cartId: json["cartId"],
      customerId: json["customerId"],
      total: (json["total"] as num).toDouble(),
      items: (json["items"] as List)
          .map((e) => CartItemModel.fromJson(e))
          .toList(),
    );
  }
}
