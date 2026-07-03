import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/inventory_provider.dart';
import '../../report/screen/report_screen.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => context.read<InventoryProvider>().loadInventory(1));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InventoryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Store Inventory")),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.inventories.length,
              itemBuilder: (context, index) {
                final item = provider.inventories[index];

                return Card(
                  child: ListTile(
                    onTap: () async {
                      final refresh = await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => ReportScreen(
                            productId: item.productId,

                            productName: item.productName,
                          ),
                        ),
                      );

                      if (refresh == true) {
                        context.read<InventoryProvider>().loadInventory(1);
                      }
                    },
                    title: Text(item.productName),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Barcode: ${item.barcode}"),

                        Text("Stock: ${item.quantity}"),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
