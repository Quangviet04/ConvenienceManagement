import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_app/features/manager/voucher/screen/add_voucher_screen.dart';
import 'package:mobile_app/features/manager/voucher/screen/edit_voucher_screen.dart';
import 'package:provider/provider.dart';

import '../provider/manager_voucher_provider.dart';

class ManagerVoucherScreen extends StatefulWidget {
  const ManagerVoucherScreen({super.key});

  @override
  State<ManagerVoucherScreen> createState() => _ManagerVoucherScreenState();
}

class _ManagerVoucherScreenState extends State<ManagerVoucherScreen> {
  final TextEditingController searchController = TextEditingController();

  final FocusNode searchFocus = FocusNode();

  Timer? _debounce;
  String selectedStatus = "ALL";

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ManagerVoucherProvider>().loadVouchers();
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
    final provider = context.watch<ManagerVoucherProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Voucher Management"),

        actions: [
          IconButton(
            icon: const Icon(Icons.add),

            onPressed: () async {
              await Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const AddVoucherScreen()),
              );

              if (!context.mounted) return;

              provider.loadVouchers();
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

                  child: TextField(
                    controller: searchController,

                    focusNode: searchFocus,

                    decoration: InputDecoration(
                      hintText: "Search Voucher",

                      prefixIcon: const Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),

                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),

                        onPressed: () async {
                          searchController.clear();

                          await provider.loadVouchers();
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
                            await provider.loadVouchers();
                          } else {
                            await provider.searchVoucher(value.trim());
                          }
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),

                  child: DropdownButtonFormField<String>(
                    value: selectedStatus,

                    decoration: const InputDecoration(
                      labelText: "Status",
                      border: OutlineInputBorder(),
                    ),

                    items: const [
                      DropdownMenuItem(value: "ALL", child: Text("All")),

                      DropdownMenuItem(value: "ACTIVE", child: Text("ACTIVE")),

                      DropdownMenuItem(
                        value: "INACTIVE",
                        child: Text("INACTIVE"),
                      ),

                      DropdownMenuItem(
                        value: "EXPIRED",
                        child: Text("EXPIRED"),
                      ),
                    ],

                    onChanged: (value) async {
                      if (value == null) return;

                      setState(() {
                        selectedStatus = value;
                      });

                      if (value == "ALL") {
                        await provider.loadVouchers();
                      } else {
                        await provider.filterVoucher(value);
                      }
                    },
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.vouchers.length,

                    itemBuilder: (context, index) {
                      final voucher = provider.vouchers[index];

                      return Card(
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          trailing: PopupMenuButton<String>(
                            onSelected: (value) async {
                              if (value == "EDIT") {
                                await Navigator.push(
                                  context,

                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditVoucherScreen(voucher: voucher),
                                  ),
                                );

                                if (!context.mounted) return;

                                provider.loadVouchers();

                                return;
                              }

                              await provider.updateStatus(
                                voucher.voucherId,

                                value,
                              );
                            },

                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "EDIT",

                                child: Text("✏ Edit"),
                              ),

                              const PopupMenuDivider(),

                              const PopupMenuItem(
                                value: "ACTIVE",

                                child: Text("🟢 ACTIVE"),
                              ),

                              const PopupMenuItem(
                                value: "INACTIVE",

                                child: Text("🔴 INACTIVE"),
                              ),

                              const PopupMenuItem(
                                value: "EXPIRED",

                                child: Text("⚫ EXPIRED"),
                              ),
                            ],
                          ),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(voucher.voucherCode),

                              Text("Discount : ${voucher.discountAmount}"),

                              Text("Min Order : ${voucher.minOrderValue}"),

                              Text("Start : ${voucher.startDate}"),

                              Text("End : ${voucher.endDate}"),

                              Text(voucher.status),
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
