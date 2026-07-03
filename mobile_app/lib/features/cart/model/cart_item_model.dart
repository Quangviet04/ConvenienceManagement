class CartItemModel {
  final int cartItemId;
  final int productId;
  final String productName;
  final int quantity;
  final double price;
  final double subtotal;

  CartItemModel({
    required this.cartItemId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.subtotal,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      cartItemId: json["cartItemId"],
      productId: json["productId"],
      productName: json["productName"],
      quantity: json["quantity"],
      price: (json["price"] as num).toDouble(),
      subtotal: (json["subtotal"] as num).toDouble(),
    );
  }
}
