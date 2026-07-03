class VoucherModel {
  final int voucherId;
  final String voucherCode;
  final double discountAmount;
  final double minOrderValue;

  VoucherModel({
    required this.voucherId,
    required this.voucherCode,
    required this.discountAmount,
    required this.minOrderValue,
  });

  factory VoucherModel.fromJson(Map<String, dynamic> json) {
    return VoucherModel(
      voucherId: json["voucherId"],
      voucherCode: json["voucherCode"],
      discountAmount: (json["discountAmount"] as num).toDouble(),
      minOrderValue: (json["minOrderValue"] as num).toDouble(),
    );
  }
}
