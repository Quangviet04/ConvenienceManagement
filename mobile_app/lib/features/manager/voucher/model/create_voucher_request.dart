class CreateVoucherRequest {
  final String voucherCode;
  final double discountAmount;
  final double minOrderValue;
  final String startDate;
  final String endDate;

  CreateVoucherRequest({
    required this.voucherCode,
    required this.discountAmount,
    required this.minOrderValue,
    required this.startDate,
    required this.endDate,
  });

  Map<String, dynamic> toJson() {
    return {
      "voucherCode": voucherCode,
      "discountAmount": discountAmount,
      "minOrderValue": minOrderValue,
      "startDate": startDate,
      "endDate": endDate,
    };
  }
}
