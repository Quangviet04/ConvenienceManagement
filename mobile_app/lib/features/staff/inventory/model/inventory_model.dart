class InventoryModel {
  final int productId;
  final String productName;
  final String barcode;
  final int quantity;

  InventoryModel({
    required this.productId,
    required this.productName,
    required this.barcode,
    required this.quantity,
  });

  factory InventoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryModel(
      productId: json["productId"],
      productName: json["productName"],
      barcode: json["barcode"],
      quantity: json["quantity"],
    );
  }
}
