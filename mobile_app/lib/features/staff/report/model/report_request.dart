class ReportRequest {
  final int storeId;
  final int staffId;
  final int productId;
  final String reportType;
  final int quantity;
  final String note;

  ReportRequest({
    required this.storeId,
    required this.staffId,
    required this.productId,
    required this.reportType,
    required this.quantity,
    required this.note,
  });

  Map<String, dynamic> toJson() {
    return {
      "storeId": storeId,
      "staffId": staffId,
      "productId": productId,
      "reportType": reportType,
      "quantity": quantity,
      "note": note,
    };
  }
}
