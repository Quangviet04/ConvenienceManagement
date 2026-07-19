import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/inventory/screen/edit_inventory_screen.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../provider/manager_inventory_provider.dart';

class ManagerInventoryScreen extends StatefulWidget {
  const ManagerInventoryScreen({super.key});

  @override
  State<ManagerInventoryScreen> createState() => _ManagerInventoryScreenState();
}

class _ManagerInventoryScreenState extends State<ManagerInventoryScreen> {
  int selectedStore = 0;
  bool lowStockOnly = false;
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocus = FocusNode();
  Timer? _debounce;
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final provider = context.read<ManagerInventoryProvider>();

      await provider.loadStores();

      await provider.loadInventories();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    searchController.dispose();
    searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ManagerInventoryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Inventory Management")),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),

                  child: TextField(
                    controller: searchController,
                    focusNode: searchFocus,

                    decoration: InputDecoration(
                      hintText: "Search Product",
                      prefixIcon: const Icon(Icons.search),

                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),

                        onPressed: () async {
                          searchController.clear();

                          await provider.loadInventories();
                        },
                      ),
                    ),

                    onChanged: (value) {
                      if (_debounce?.isActive ?? false) {
                        _debounce!.cancel();
                      }

                      _debounce = Timer(
                        const Duration(milliseconds: 500),
                        () async {
                          if (!mounted) return;

                          if (value.trim().isEmpty) {
                            await provider.loadInventories();
                          } else {
                            await provider.searchInventory(value.trim());
                          }
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),

                  child: DropdownButtonFormField<int>(
                    value: selectedStore,

                    decoration: const InputDecoration(
                      labelText: "Store",
                      border: OutlineInputBorder(),
                    ),

                    items: [
                      const DropdownMenuItem(
                        value: 0,
                        child: Text("All Stores"),
                      ),

                      ...provider.stores.map(
                        (store) => DropdownMenuItem(
                          value: store.storeId,
                          child: Text(store.storeName),
                        ),
                      ),
                    ],

                    onChanged: (value) async {
                      if (value == null) return;

                      setState(() {
                        selectedStore = value;
                      });

                      if (value == 0) {
                        await provider.loadInventories();
                      } else {
                        await provider.filterStore(value);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text("Low Stock Only"),
                  value: lowStockOnly,
                  onChanged: (value) async {
                    setState(() {
                      lowStockOnly = value;
                    });

                    if (value) {
                      await provider.loadLowStock();
                    } else {
                      if (selectedStore == 0) {
                        await provider.loadInventories();
                      } else {
                        await provider.filterStore(selectedStore);
                      }
                    }
                  },
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.inventories.length,

                    itemBuilder: (context, index) {
                      final inventory = provider.inventories[index];

                      return Card(
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          title: Text(inventory.productName),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Store : ${inventory.storeName}"),
                              Text("Quantity : ${inventory.quantity}"),
                              Text("Minimum : ${inventory.minimumThreshold}"),
                              Text(inventory.inventoryStatus),
                            ],
                          ),

                          trailing: IconButton(
                            icon: const Icon(Icons.edit),

                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      EditInventoryScreen(inventory: inventory),
                                ),
                              );

                              if (!context.mounted) return;

                              provider.loadInventories();
                            },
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
