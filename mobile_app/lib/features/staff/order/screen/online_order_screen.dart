import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/staff_order_provider.dart';

class OnlineOrderScreen extends StatefulWidget {
  const OnlineOrderScreen({super.key});

  @override
  State<OnlineOrderScreen> createState() => _OnlineOrderScreenState();
}

class _OnlineOrderScreenState extends State<OnlineOrderScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<StaffOrderProvider>().loadOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StaffOrderProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Online Orders")),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.orders.isEmpty
          ? const Center(child: Text("No Pending Orders"))
          : RefreshIndicator(
              onRefresh: () async {
                await provider.loadOrders();
              },

              child: ListView.builder(
                itemCount: provider.orders.length,

                itemBuilder: (context, index) {
                  final order = provider.orders[index];

                  return Card(
                    margin: const EdgeInsets.all(10),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Order #${order.orderId}",

                            style: const TextStyle(
                              fontSize: 20,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text("Customer : ${order.customerName}"),

                          Text("Total : ${order.totalAmount}"),

                          Text("Payment : ${order.paymentStatus}"),

                          Text("Status : ${order.orderStatus}"),

                          const SizedBox(height: 16),

                          Row(
                            children: [
                              if (order.orderStatus == "Pending")
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await provider.acceptOrder(order.orderId);

                                      if (!context.mounted) {
                                        return;
                                      }

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text("Order Accepted"),
                                        ),
                                      );
                                    },

                                    child: const Text("Accept"),
                                  ),
                                ),

                              if (order.orderStatus == "Preparing")
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await provider.completeOrder(
                                        order.orderId,
                                      );

                                      if (!context.mounted) {
                                        return;
                                      }

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text("Order Completed"),
                                        ),
                                      );
                                    },

                                    child: const Text("Complete"),
                                  ),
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
    );
  }
}
