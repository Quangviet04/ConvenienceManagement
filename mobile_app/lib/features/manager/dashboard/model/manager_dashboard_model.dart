class ManagerDashboardModel {
  final double totalRevenue;
  final int totalOrders;
  final int totalProducts;
  final int totalStaff;
  final int totalStores;

  ManagerDashboardModel({
    required this.totalRevenue,
    required this.totalOrders,
    required this.totalProducts,
    required this.totalStaff,
    required this.totalStores,
  });

  factory ManagerDashboardModel.fromJson(Map<String, dynamic> json) {
    return ManagerDashboardModel(
      totalRevenue: (json["totalRevenue"] as num).toDouble(),
      totalOrders: json["totalOrders"],
      totalProducts: json["totalProducts"],
      totalStaff: json["totalStaff"],
      totalStores: json["totalStores"],
    );
  }
}
