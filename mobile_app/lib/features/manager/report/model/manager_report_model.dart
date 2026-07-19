class ManagerReportModel {
  final int reportId;
  final String productName;
  final String storeName;
  final String staffName;
  final String reportType;
  final int quantity;
  final String note;
  final String createdAt;

  ManagerReportModel({
    required this.reportId,
    required this.productName,
    required this.storeName,
    required this.staffName,
    required this.reportType,
    required this.quantity,
    required this.note,
    required this.createdAt,
  });

  factory ManagerReportModel.fromJson(Map<String, dynamic> json) {
    return ManagerReportModel(
      reportId: json["reportId"],
      productName: json["productName"],
      storeName: json["storeName"],
      staffName: json["staffName"],
      reportType: json["reportType"],
      quantity: json["quantity"],
      note: json["note"],
      createdAt: json["createdAt"],
    );
  }
}
