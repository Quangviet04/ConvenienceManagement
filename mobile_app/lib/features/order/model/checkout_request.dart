class CheckoutRequest {
  final int customerId;
  final int storeId;
  final String? voucherCode;
  final String orderType;

  CheckoutRequest({
    required this.customerId,
    required this.storeId,
    this.voucherCode,
    required this.orderType,
  });

  Map<String, dynamic> toJson() {
    return {
      "customerId": customerId,
      "storeId": storeId,
      "voucherCode": voucherCode,
      "orderType": orderType,
    };
  }
}
