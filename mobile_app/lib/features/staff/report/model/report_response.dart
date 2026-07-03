class ReportResponse {
  final int reportId;
  final String productName;
  final String reportType;
  final int quantity;
  final String note;

  ReportResponse({
    required this.reportId,
    required this.productName,
    required this.reportType,
    required this.quantity,
    required this.note,
  });

  factory ReportResponse.fromJson(Map<String, dynamic> json) {
    return ReportResponse(
      reportId: json["reportId"],
      productName: json["productName"],
      reportType: json["reportType"],
      quantity: json["quantity"],
      note: json["note"],
    );
  }
}
