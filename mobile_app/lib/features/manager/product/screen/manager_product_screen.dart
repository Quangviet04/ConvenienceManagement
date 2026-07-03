import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/manager_product_provider.dart';
import 'add_product_screen.dart';
import 'edit_product_screen.dart';

class ManagerProductScreen extends StatefulWidget {
  const ManagerProductScreen({super.key});

  @override
  State<ManagerProductScreen> createState() => _ManagerProductScreenState();
}

class _ManagerProductScreenState extends State<ManagerProductScreen> {
  int selectedCategory = 0;
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ManagerProductProvider>().loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ManagerProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Management"),

        actions: [
          IconButton(
            icon: const Icon(Icons.add),

            onPressed: () async {
              await Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const AddProductScreen()),
              );

              if (!context.mounted) return;

              provider.loadProducts();
            },
          ),
        ],
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: DropdownButton<int>(
                    value: selectedCategory,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(value: 0, child: Text("All Categories")),

                      DropdownMenuItem(value: 1, child: Text("Beverage")),

                      DropdownMenuItem(value: 2, child: Text("Snack")),

                      DropdownMenuItem(value: 3, child: Text("Instant Food")),

                      DropdownMenuItem(value: 4, child: Text("Personal Care")),
                    ],
                    onChanged: (value) async {
                      if (value == null) return;

                      setState(() {
                        selectedCategory = value;
                      });

                      if (value == 0) {
                        await provider.loadProducts();
                      } else {
                        await provider.filterCategory(value);
                      }
                    },
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.products.length,

                    itemBuilder: (context, index) {
                      final product = provider.products[index];

                      return Card(
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          title: Text(product.productName),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text("Barcode : ${product.barcode}"),

                              Text("Category : ${product.category}"),

                              Text("Price : ${product.basePrice}"),

                              Text(product.isActive ? "ACTIVE" : "INACTIVE"),
                            ],
                          ),

                          trailing: SizedBox(
                            width: 60,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit),

                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            EditProductScreen(product: product),
                                      ),
                                    );

                                    if (!context.mounted) return;

                                    provider.loadProducts();
                                  },
                                ),

                                Transform.scale(
                                  scale: 0.8,
                                  child: Switch(
                                    value: product.isActive,

                                    onChanged: (value) {
                                      provider.updateStatus(
                                        product.productId,
                                        value,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
