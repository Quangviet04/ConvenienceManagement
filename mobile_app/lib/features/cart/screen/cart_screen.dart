import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/cart_provider.dart';
import '../../order/provider/order_provider.dart';
import '../../order/screen/order_history_screen.dart';
import '../../voucher/screen/voucher_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String? selectedVoucher;
  @override
  void initState() {
    super.initState();

    Future.microtask(() => context.read<CartProvider>().loadCart());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.cart == null
          ? const Center(child: Text("Cart Empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.cart!.items.length,
                    itemBuilder: (context, index) {
                      final item = provider.cart!.items[index];

                      return Card(
                        child: ListTile(
                          title: Text(item.productName),
                          subtitle: Text("Qty: ${item.quantity}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("${item.subtotal}"),

                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () async {
                                  await provider.removeItem(item.cartItemId);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        "Total: ${provider.cart!.total} VNĐ",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            final voucher = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const VoucherScreen(),
                              ),
                            );

                            if (voucher != null) {
                              setState(() {
                                selectedVoucher = voucher as String;
                              });
                            }
                          },
                          child: Text(
                            selectedVoucher == null
                                ? "Select Voucher"
                                : "Voucher: $selectedVoucher",
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            await context.read<OrderProvider>().checkout(
                              voucherCode: selectedVoucher,
                            );

                            final order = context.read<OrderProvider>().order;

                            if (!context.mounted) {
                              return;
                            }

                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Order Success"),
                                content: Text(
                                  "Order ID: ${order?.orderId}\n"
                                  "Total: ${order?.finalAmount}",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const OrderHistoryScreen(),
                                        ),
                                      );
                                    },
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: const Text("Checkout"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
