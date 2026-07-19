class ManagerInventoryModel {
  final int storeId;
  final String storeName;

  final int productId;
  final String productName;

  final int quantity;
  final int minimumThreshold;

  final String inventoryStatus;

  ManagerInventoryModel({
    required this.storeId,
    required this.storeName,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.minimumThreshold,
    required this.inventoryStatus,
  });

  factory ManagerInventoryModel.fromJson(Map<String, dynamic> json) {
    return ManagerInventoryModel(
      storeId: json["storeId"],
      storeName: json["storeName"],
      productId: json["productId"],
      productName: json["productName"],
      quantity: json["quantity"],
      minimumThreshold: json["minimumThreshold"],
      inventoryStatus: json["inventoryStatus"],
    );
  }
}
