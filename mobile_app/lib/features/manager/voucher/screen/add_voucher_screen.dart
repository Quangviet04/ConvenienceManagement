import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/create_voucher_request.dart';
import '../provider/manager_voucher_provider.dart';

class AddVoucherScreen extends StatefulWidget {
  const AddVoucherScreen({super.key});

  @override
  State<AddVoucherScreen> createState() => _AddVoucherScreenState();
}

class _AddVoucherScreenState extends State<AddVoucherScreen> {
  final _formKey = GlobalKey<FormState>();

  final codeController = TextEditingController();

  final discountController = TextEditingController();

  final minOrderController = TextEditingController();

  DateTime? startDate;

  DateTime? endDate;

  Future<void> pickStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        startDate = date;
      });
    }
  }

  Future<void> pickEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: startDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        endDate = date;
      });
    }
  }

  String formatDate(DateTime? date) {
    if (date == null) return "Select Date";

    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Voucher")),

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
                    return "Enter voucher code";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: discountController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Discount Amount",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter discount";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: minOrderController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Minimum Order Value",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter minimum order";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),

                  side: const BorderSide(),
                ),

                title: const Text("Start Date"),

                subtitle: Text(formatDate(startDate)),

                trailing: const Icon(Icons.calendar_month),

                onTap: pickStartDate,
              ),

              const SizedBox(height: 20),

              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),

                  side: const BorderSide(),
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

                    if (startDate == null || endDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please choose start and end date"),
                        ),
                      );

                      return;
                    }

                    await context.read<ManagerVoucherProvider>().createVoucher(
                      CreateVoucherRequest(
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

                  child: const Text("Create Voucher"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
