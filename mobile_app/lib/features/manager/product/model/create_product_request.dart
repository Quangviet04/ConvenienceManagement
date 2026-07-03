class CreateProductRequest {
  final int categoryId;
  final String productName;
  final String barcode;
  final double basePrice;
  final String imageUrl;

  CreateProductRequest({
    required this.categoryId,
    required this.productName,
    required this.barcode,
    required this.basePrice,
    required this.imageUrl,
  });
  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'productName': productName,
      'barcode': barcode,
      'basePrice': basePrice,
      'imageUrl': imageUrl,
    };
  }
}
