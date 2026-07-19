import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/manager_voucher_model.dart';
import '../model/update_voucher_request.dart';
import '../provider/manager_voucher_provider.dart';

class EditVoucherScreen extends StatefulWidget {
  final ManagerVoucherModel voucher;

  const EditVoucherScreen({super.key, required this.voucher});

  @override
  State<EditVoucherScreen> createState() => _EditVoucherScreenState();
}

class _EditVoucherScreenState extends State<EditVoucherScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController codeController;

  late TextEditingController discountController;

  late TextEditingController minOrderController;

  late DateTime startDate;

  late DateTime endDate;

  @override
  void initState() {
    super.initState();

    codeController = TextEditingController(text: widget.voucher.voucherCode);

    discountController = TextEditingController(
      text: widget.voucher.discountAmount.toString(),
    );

    minOrderController = TextEditingController(
      text: widget.voucher.minOrderValue.toString(),
    );

    startDate = DateTime.parse(widget.voucher.startDate);

    endDate = DateTime.parse(widget.voucher.endDate);
  }

  Future<void> pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        startDate = picked;
      });
    }
  }

  Future<void> pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: endDate,
      firstDate: startDate,
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        endDate = picked;
      });
    }
  }

  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Voucher")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [
              TextFormField(
                controller: codeController,

                decoration: const InputDecoration(
                  labelText: "Voucher Code",

                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Required";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: discountController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Discount",

                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Required";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: minOrderController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Minimum Order",

                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Required";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(),

                  borderRadius: BorderRadius.circular(10),
                ),

                title: const Text("Start Date"),

                subtitle: Text(formatDate(startDate)),

                trailing: const Icon(Icons.calendar_month),

                onTap: pickStartDate,
              ),

              const SizedBox(height: 20),

              ListTile(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(),

                  borderRadius: BorderRadius.circular(10),
                ),

                title: const Text("End Date"),

                subtitle: Text(formatDate(endDate)),

                trailing: const Icon(Icons.calendar_month),

                onTap: pickEndDate,
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,

                height: 50,

                child: ElevatedButton(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    await context.read<ManagerVoucherProvider>().updateVoucher(
                      widget.voucher.voucherId,

                      UpdateVoucherRequest(
                        voucherCode: codeController.text,

                        discountAmount: double.parse(discountController.text),

                        minOrderValue: double.parse(minOrderController.text),

                        startDate: "${formatDate(startDate)}T00:00:00",

                        endDate: "${formatDate(endDate)}T23:59:59",
                      ),
                    );

                    if (!context.mounted) return;

                    Navigator.pop(context);
                  },

                  child: const Text("Update Voucher"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
