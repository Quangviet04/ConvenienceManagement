class AuthResponse {
  final String accessToken;
  final String role;
  final String fullName;

  final int? customerId;
  final int? staffId;
  final int? storeId;

  AuthResponse({
    required this.accessToken,
    required this.role,
    required this.fullName,
    this.customerId,
    this.staffId,
    this.storeId,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json["accessToken"],
      role: json["role"],
      fullName: json["fullName"],
      customerId: json["customerId"],
      staffId: json["staffId"],
      storeId: json["storeId"],
    );
  }
}
