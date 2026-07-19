import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/staff/screen/edit_staff_screen.dart';
import 'package:provider/provider.dart';

import '../provider/manager_staff_provider.dart';

class ManagerStaffScreen extends StatefulWidget {
  const ManagerStaffScreen({super.key});

  @override
  State<ManagerStaffScreen> createState() => _ManagerStaffScreenState();
}

class _ManagerStaffScreenState extends State<ManagerStaffScreen> {
  int selectedStore = 0;
  final TextEditingController searchController = TextEditingController();

  final FocusNode searchFocus = FocusNode();

  Timer? _debounce;
  @override
  void dispose() {
    _debounce?.cancel();

    searchController.dispose();

    searchFocus.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final provider = context.read<ManagerStaffProvider>();

      await provider.loadStores();

      await provider.loadStaffs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ManagerStaffProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Staff Management")),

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
                      hintText: "Search Staff",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () async {
                          searchController.clear();

                          selectedStore = 0;

                          await provider.loadStaffs();

                          if (mounted) {
                            setState(() {});
                          }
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
                            await provider.loadStaffs();
                          } else {
                            await provider.searchStaff(value.trim());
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
                      labelText: "Filter Store",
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
                        await provider.loadStaffs();
                      } else {
                        await provider.filterByStore(value);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.staffs.length,
                    itemBuilder: (context, index) {
                      final staff = provider.staffs[index];

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          title: Text(staff.fullName),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Phone : ${staff.phoneNumber}"),
                              Text("Position : ${staff.position}"),
                              Text("Store : ${staff.storeName}"),
                              Text("Status : ${staff.status}"),
                            ],
                          ),

                          trailing: PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == "EDIT") {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditStaffScreen(staff: staff),
                                  ),
                                );

                                if (!context.mounted) return;

                                provider.loadStaffs();

                                return;
                              }

                              await provider.updateStatus(staff.staffId, value);
                            },

                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "EDIT",
                                child: Text("✏ Edit"),
                              ),

                              const PopupMenuDivider(),

                              const PopupMenuItem(
                                value: "Active",
                                child: Text("🟢 Active"),
                              ),

                              const PopupMenuItem(
                                value: "Inactive",
                                child: Text("🔴 Inactive"),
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
