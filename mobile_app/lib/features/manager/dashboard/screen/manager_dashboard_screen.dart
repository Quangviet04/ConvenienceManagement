import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/manager_dashboard_provider.dart';

class ManagerDashboardScreen extends StatefulWidget {
  const ManagerDashboardScreen({super.key});

  @override
  State<ManagerDashboardScreen> createState() => _ManagerDashboardScreenState();
}

class _ManagerDashboardScreenState extends State<ManagerDashboardScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ManagerDashboardProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ManagerDashboardProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Business Dashboard"),
        centerTitle: true,
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.dashboard == null
          ? const Center(child: Text("No Data"))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  _buildRevenueCard(provider.dashboard!.totalRevenue),

                  const SizedBox(height: 20),

                  GridView.count(
                    crossAxisCount: 2,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    crossAxisSpacing: 16,

                    mainAxisSpacing: 16,

                    childAspectRatio: 1.4,

                    children: [
                      _buildCard(
                        Icons.shopping_cart,
                        "Orders",
                        provider.dashboard!.totalOrders.toString(),
                        Colors.orange,
                      ),

                      _buildCard(
                        Icons.inventory,
                        "Products",
                        provider.dashboard!.totalProducts.toString(),
                        Colors.blue,
                      ),

                      _buildCard(
                        Icons.people,
                        "Staff",
                        provider.dashboard!.totalStaff.toString(),
                        Colors.green,
                      ),

                      _buildCard(
                        Icons.store,
                        "Stores",
                        provider.dashboard!.totalStores.toString(),
                        Colors.red,
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildRevenueCard(double revenue) {
    return Card(
      elevation: 5,

      color: Colors.teal,

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Icon(Icons.attach_money, size: 50, color: Colors.white),

            const SizedBox(height: 10),

            const Text(
              "Total Revenue",

              style: TextStyle(
                color: Colors.white,

                fontSize: 18,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "${revenue.toStringAsFixed(0)} ₫",

              style: const TextStyle(
                color: Colors.white,

                fontSize: 28,

                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(IconData icon, String title, String value, Color color) {
    return Card(
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: color, size: 40),

            const SizedBox(height: 10),

            Text(
              title,

              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            const SizedBox(height: 8),

            Text(
              value,

              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
            ),
          ],
        ),
      ),
    );
  }
}
