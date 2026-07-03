import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/order_provider.dart';
import '../../feedback/screen/feedback_screen.dart';

class OrderDetailScreen extends StatefulWidget {
  final int orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(
      () => context.read<OrderProvider>().loadOrderDetail(widget.orderId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Order #${widget.orderId}")),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.orderDetail == null
          ? const Center(child: Text("No Data"))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Status: ${provider.orderDetail!.orderStatus}"),

                      Text("Payment: ${provider.orderDetail!.paymentStatus}"),

                      Text(
                        "Final Amount: ${provider.orderDetail!.finalAmount}",
                      ),
                      const SizedBox(height: 12),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  FeedbackScreen(orderId: widget.orderId),
                            ),
                          );
                        },
                        child: const Text("Rate Order"),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: provider.orderDetail!.items.length,
                    itemBuilder: (context, index) {
                      final item = provider.orderDetail!.items[index];

                      return Card(
                        child: ListTile(
                          title: Text(item.productName),
                          subtitle: Text("Qty: ${item.quantity}"),
                          trailing: Text("${item.subtotal}"),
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
