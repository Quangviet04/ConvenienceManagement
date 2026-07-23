import 'package:flutter/material.dart';
import 'package:mobile_app/features/auth/screen/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../inventory/screen/inventory_screen.dart';
import '../shift/screen/shift_screen.dart';
import '../order/screen/online_order_screen.dart';

class StaffHomeScreen extends StatelessWidget {
  const StaffHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Store Staff"),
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
                final prefs = await SharedPreferences.getInstance();

                await prefs.remove("token");
                await prefs.remove("role");
                await prefs.remove("userId");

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
            _menuCard(
              context,
              icon: Icons.inventory,
              title: "Inventory",
              color: Colors.blue,
              page: const InventoryScreen(),
            ),

            _menuCard(
              context,
              icon: Icons.report_problem,
              title: "Report Product",
              color: Colors.orange,
              page: const InventoryScreen(),
            ),

            _menuCard(
              context,
              icon: Icons.work_history,
              title: "Manage Shift",
              color: Colors.green,
              page: const ShiftScreen(),
            ),

            _menuCard(
              context,
              icon: Icons.local_shipping,
              title: "Online Orders",
              color: Colors.purple,
              page: const OnlineOrderScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required Widget page,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),

      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },

      child: Card(
        elevation: 6,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, size: 60, color: color),

            const SizedBox(height: 15),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
