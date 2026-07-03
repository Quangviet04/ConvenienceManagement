class LoyaltyModel {
  final int customerId;
  final int loyaltyPoints;
  final String tier;

  LoyaltyModel({
    required this.customerId,
    required this.loyaltyPoints,
    required this.tier,
  });

  factory LoyaltyModel.fromJson(Map<String, dynamic> json) {
    return LoyaltyModel(
      customerId: json["customerId"],
      loyaltyPoints: json["loyaltyPoints"],
      tier: json["tier"],
    );
  }
}
