import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/manager_inventory_model.dart';
import '../model/update_inventory_request.dart';
import '../provider/manager_inventory_provider.dart';

class EditInventoryScreen extends StatefulWidget {
  final ManagerInventoryModel inventory;

  const EditInventoryScreen({super.key, required this.inventory});

  @override
  State<EditInventoryScreen> createState() => _EditInventoryScreenState();
}

class _EditInventoryScreenState extends State<EditInventoryScreen> {
  late TextEditingController quantityController;

  late TextEditingController minimumController;

  @override
  void initState() {
    super.initState();

    quantityController = TextEditingController(
      text: widget.inventory.quantity.toString(),
    );

    minimumController = TextEditingController(
      text: widget.inventory.minimumThreshold.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Inventory")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Quantity"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: minimumController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Minimum Threshold"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () async {
                  await context
                      .read<ManagerInventoryProvider>()
                      .updateInventory(
                        widget.inventory.storeId,

                        widget.inventory.productId,

                        UpdateInventoryRequest(
                          quantity: int.parse(quantityController.text),
                          minimumThreshold: int.parse(minimumController.text),
                        ),
                      );

                  if (!context.mounted) return;

                  Navigator.pop(context);
                },

                child: const Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
