class ManagerStaffModel {
  final int staffId;
  final String fullName;
  final String phoneNumber;
  final String position;
  final int storeId;
  final String storeName;
  final String status;

  ManagerStaffModel({
    required this.staffId,
    required this.fullName,
    required this.phoneNumber,
    required this.position,
    required this.storeId,
    required this.storeName,
    required this.status,
  });

  factory ManagerStaffModel.fromJson(Map<String, dynamic> json) {
    return ManagerStaffModel(
      staffId: json["staffId"],
      fullName: json["fullName"],
      phoneNumber: json["phoneNumber"],
      position: json["position"],
      storeId: json["storeId"],
      storeName: json["storeName"],
      status: json["status"],
    );
  }
}
