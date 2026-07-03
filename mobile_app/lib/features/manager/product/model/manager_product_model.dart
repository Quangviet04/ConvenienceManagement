class ManagerProductModel {
  final int productId;
  final String productName;
  final String barcode;
  final double basePrice;
  final String category;
  final bool isActive;

  ManagerProductModel({
    required this.productId,
    required this.productName,
    required this.barcode,
    required this.basePrice,
    required this.category,
    required this.isActive,
  });

  factory ManagerProductModel.fromJson(Map<String, dynamic> json) {
    return ManagerProductModel(
      productId: json['productId'],
      productName: json['productName'],
      barcode: json['barcode'],
      basePrice: (json['basePrice'] as num).toDouble(),
      category: json['category'],
      isActive: json['isActive'],
    );
  }
}
