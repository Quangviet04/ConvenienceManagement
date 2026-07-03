import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/voucher_provider.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key});

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() => context.read<VoucherProvider>().loadVouchers());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VoucherProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Vouchers")),

      body: ListView.builder(
        itemCount: provider.vouchers.length,
        itemBuilder: (context, index) {
          final voucher = provider.vouchers[index];

          return Card(
            child: ListTile(
              title: Text(voucher.voucherCode),

              subtitle: Text("Discount: ${voucher.discountAmount}"),

              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, voucher.voucherCode);
                },
                child: const Text("Apply"),
              ),
            ),
          );
        },
      ),
    );
  }
}
