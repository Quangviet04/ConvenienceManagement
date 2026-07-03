class ProductModel {
  final int productId;
  final String productName;
  final String barcode;
  final double basePrice;
  final String? imageUrl;

  ProductModel({
    required this.productId,
    required this.productName,
    required this.barcode,
    required this.basePrice,
    this.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      productId: json["productId"],
      productName: json["productName"] ?? "",
      barcode: json["barcode"] ?? "",
      basePrice: (json["basePrice"] as num).toDouble(),
      imageUrl: json["imageUrl"],
    );
  }
}
