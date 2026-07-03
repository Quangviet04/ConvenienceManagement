import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/order_provider.dart';
import 'order_detail_screen.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => context.read<OrderProvider>().loadHistory());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Order History")),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.histories.length,
              itemBuilder: (context, index) {
                final order = provider.histories[index];

                return Card(
                  child: ListTile(
                    title: Text("Order #${order.orderId}"),
                    subtitle: Text("Status: ${order.orderStatus}"),
                    trailing: Text("${order.totalAmount}"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              OrderDetailScreen(orderId: order.orderId),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
