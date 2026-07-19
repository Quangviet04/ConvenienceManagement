import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/manager_report_provider.dart';

class ManagerReportScreen extends StatefulWidget {
  const ManagerReportScreen({super.key});

  @override
  State<ManagerReportScreen> createState() => _ManagerReportScreenState();
}

class _ManagerReportScreenState extends State<ManagerReportScreen> {
  final TextEditingController searchController = TextEditingController();

  final FocusNode searchFocus = FocusNode();

  Timer? _debounce;

  int selectedStore = 0;

  String selectedType = "ALL";

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final provider = context.read<ManagerReportProvider>();

      await provider.loadStores();

      await provider.loadReports();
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
    final provider = context.watch<ManagerReportProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Inventory Reports")),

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
                      hintText: "Search Report",

                      prefixIcon: const Icon(Icons.search),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),

                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),

                        onPressed: () async {
                          searchController.clear();

                          selectedStore = 0;

                          selectedType = "ALL";

                          await provider.loadReports();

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
                            await provider.loadReports();
                          } else {
                            await provider.searchReport(value.trim());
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
                        await provider.loadReports();
                      } else {
                        await provider.filterStore(value);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),

                  child: DropdownButtonFormField<String>(
                    value: selectedType,

                    decoration: const InputDecoration(
                      labelText: "Filter Type",

                      border: OutlineInputBorder(),
                    ),

                    items: const [
                      DropdownMenuItem(value: "ALL", child: Text("All")),

                      DropdownMenuItem(
                        value: "Damaged",

                        child: Text("Damaged"),
                      ),

                      DropdownMenuItem(
                        value: "Expired",

                        child: Text("Expired"),
                      ),

                      DropdownMenuItem(
                        value: "Reconciliation",

                        child: Text("Reconciliation"),
                      ),
                    ],

                    onChanged: (value) async {
                      if (value == null) return;

                      setState(() {
                        selectedType = value;
                      });

                      if (value == "ALL") {
                        await provider.loadReports();
                      } else {
                        await provider.filterType(value);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.reports.length,

                    itemBuilder: (context, index) {
                      final report = provider.reports[index];

                      return Card(
                        margin: const EdgeInsets.all(10),

                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(report.quantity.toString()),
                          ),

                          title: Text(report.productName),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text("Store : ${report.storeName}"),

                              Text("Staff : ${report.staffName}"),

                              Text("Type : ${report.reportType}"),

                              Text("Created : ${report.createdAt}"),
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
