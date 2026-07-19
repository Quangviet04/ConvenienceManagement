class ManagerVoucherModel {
  final int voucherId;
  final String voucherCode;
  final double discountAmount;
  final double minOrderValue;
  final String startDate;
  final String endDate;
  final String status;

  ManagerVoucherModel({
    required this.voucherId,
    required this.voucherCode,
    required this.discountAmount,
    required this.minOrderValue,
    required this.startDate,
    required this.endDate,
    required this.status,
  });

  factory ManagerVoucherModel.fromJson(Map<String, dynamic> json) {
    return ManagerVoucherModel(
      voucherId: json["voucherId"],
      voucherCode: json["voucherCode"],
      discountAmount: (json["discountAmount"] as num).toDouble(),
      minOrderValue: (json["minOrderValue"] as num).toDouble(),
      startDate: json["startDate"],
      endDate: json["endDate"],
      status: json["status"],
    );
  }
}
