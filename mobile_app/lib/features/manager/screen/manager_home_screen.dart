import 'package:flutter/material.dart';
import 'package:mobile_app/features/auth/screen/login_screen.dart';
import 'package:mobile_app/features/manager/dashboard/screen/manager_dashboard_screen.dart';
import 'package:mobile_app/features/manager/inventory/screen/manager_inventory_screen.dart';
import 'package:mobile_app/features/manager/report/screen/manager_report_screen.dart';
import 'package:mobile_app/features/manager/staff/screen/manager_staff_screen.dart';
import 'package:mobile_app/features/manager/voucher/screen/manager_voucher_screen.dart';

import '../product/screen/manager_product_screen.dart';

class ManagerHomeScreen extends StatelessWidget {
  const ManagerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chain Manager"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () async {
              final logout = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Logout"),
                    ),
                  ],
                ),
              );

              if (logout == true && context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),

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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManagerInventoryScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              context,
              icon: Icons.discount,
              title: "Voucher",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManagerVoucherScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              context,
              icon: Icons.people,
              title: "Staff",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManagerStaffScreen()),
                );
              },
            ),

            _buildMenu(
              context,
              icon: Icons.bar_chart,
              title: "Reports",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManagerReportScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              context,
              icon: Icons.analytics,
              title: "Analytics",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ManagerDashboardScreen(),
                  ),
                );
              },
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
