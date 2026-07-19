class UpdateStaffRequest {
  final int storeId;
  final String position;

  UpdateStaffRequest({required this.storeId, required this.position});

  Map<String, dynamic> toJson() {
    return {"storeId": storeId, "position": position};
  }
}
