import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/report_provider.dart';

class ReportScreen extends StatefulWidget {
  final int productId;
  final String productName;

  const ReportScreen({
    super.key,
    required this.productId,
    required this.productName,
  });

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController quantityController = TextEditingController();

  final TextEditingController noteController = TextEditingController();

  String reportType = "Damaged";

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ReportProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Report Product")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              widget.productName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Quantity",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: reportType,

              items: const [
                DropdownMenuItem(value: "Damaged", child: Text("Damaged")),

                DropdownMenuItem(value: "Expired", child: Text("Expired")),
              ],

              onChanged: (value) {
                setState(() {
                  reportType = value!;
                });
              },

              decoration: const InputDecoration(
                labelText: "Reason",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: noteController,

              maxLines: 3,

              decoration: const InputDecoration(
                labelText: "Note",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 50,

              child: ElevatedButton(
                onPressed: provider.isLoading
                    ? null
                    : () async {
                        if (quantityController.text.trim().isEmpty) {
                          return;
                        }

                        await provider.submitReport(
                          productId: widget.productId,

                          quantity: int.parse(quantityController.text),

                          reportType: reportType,

                          note: noteController.text,
                        );

                        if (!context.mounted) {
                          return;
                        }

                        showDialog(
                          context: context,

                          builder: (_) => AlertDialog(
                            title: const Text("Success"),

                            content: Text(
                              "${widget.productName}\n\nReported successfully.",
                            ),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);

                                  Navigator.pop(context, true);
                                },

                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        );
                      },

                child: provider.isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Submit Report"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
