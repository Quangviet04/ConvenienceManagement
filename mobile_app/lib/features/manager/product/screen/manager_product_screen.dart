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
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.productName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text("Barcode : ${product.barcode}"),

                                    Text("Category : ${product.category}"),

                                    Text("Price : ${product.basePrice}"),

                                    const SizedBox(height: 6),

                                    Text(
                                      product.isActive ? "ACTIVE" : "INACTIVE",
                                      style: TextStyle(
                                        color: product.isActive
                                            ? Colors.green
                                            : Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Column(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit),
                                    onPressed: () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => EditProductScreen(
                                            product: product,
                                          ),
                                        ),
                                      );

                                      if (!context.mounted) return;

                                      provider.loadProducts();
                                    },
                                  ),

                                  Switch(
                                    value: product.isActive,
                                    onChanged: (value) {
                                      provider.updateStatus(
                                        product.productId,
                                        value,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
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
