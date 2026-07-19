class UpdateInventoryRequest {
  final int quantity;
  final int minimumThreshold;

  UpdateInventoryRequest({
    required this.quantity,
    required this.minimumThreshold,
  });

  Map<String, dynamic> toJson() {
    return {"quantity": quantity, "minimumThreshold": minimumThreshold};
  }
}
