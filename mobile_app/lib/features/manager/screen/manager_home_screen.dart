import 'package:flutter/material.dart';

import '../product/screen/manager_product_screen.dart';

class ManagerHomeScreen extends StatelessWidget {
  const ManagerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chain Manager"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,

          children: [
            _buildMenu(
              context,
              icon: Icons.shopping_bag,
              title: "Product",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManagerProductScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              context,
              icon: Icons.inventory,
              title: "Inventory",
              onTap: () {},
            ),

            _buildMenu(
              context,
              icon: Icons.discount,
              title: "Voucher",
              onTap: () {},
            ),

            _buildMenu(
              context,
              icon: Icons.people,
              title: "Staff",
              onTap: () {},
            ),

            _buildMenu(
              context,
              icon: Icons.bar_chart,
              title: "Reports",
              onTap: () {},
            ),

            _buildMenu(
              context,
              icon: Icons.analytics,
              title: "Analytics",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      child: Card(
        elevation: 4,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, size: 50),

            const SizedBox(height: 16),

            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
