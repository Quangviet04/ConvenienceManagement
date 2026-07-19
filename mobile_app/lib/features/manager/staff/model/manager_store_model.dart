class ManagerStoreModel {
  final int storeId;
  final String storeName;

  ManagerStoreModel({required this.storeId, required this.storeName});

  factory ManagerStoreModel.fromJson(Map<String, dynamic> json) {
    return ManagerStoreModel(
      storeId: json["storeId"],
      storeName: json["storeName"],
    );
  }
}
