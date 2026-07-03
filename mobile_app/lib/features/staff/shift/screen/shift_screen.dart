import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/shift_provider.dart';

class ShiftScreen extends StatefulWidget {
  const ShiftScreen({super.key});

  @override
  State<ShiftScreen> createState() => _ShiftScreenState();
}

class _ShiftScreenState extends State<ShiftScreen> {
  final TextEditingController startingCashController = TextEditingController();

  final TextEditingController endingCashController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ShiftProvider>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShiftProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Manage Shift")),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Text(
                    "Open Shift",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: startingCashController,

                    keyboardType: TextInputType.number,

                    decoration: const InputDecoration(
                      labelText: "Starting Cash",

                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      onPressed: () async {
                        if (startingCashController.text.isEmpty) {
                          return;
                        }

                        await provider.openShift(
                          double.parse(startingCashController.text),
                        );

                        if (!context.mounted) {
                          return;
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Shift Opened")),
                        );
                      },

                      child: const Text("Open Shift"),
                    ),
                  ),

                  const Divider(height: 40),

                  const Text(
                    "Close Shift",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    controller: endingCashController,

                    keyboardType: TextInputType.number,

                    decoration: const InputDecoration(
                      labelText: "Ending Cash",

                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      onPressed: provider.currentShift == null
                          ? null
                          : () async {
                              await provider.closeShift(
                                double.parse(endingCashController.text),
                              );

                              if (!context.mounted) {
                                return;
                              }

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Shift Closed")),
                              );
                            },

                      child: const Text("Close Shift"),
                    ),
                  ),

                  const Divider(height: 40),

                  const Text(
                    "Shift History",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  ListView.builder(
                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    itemCount: provider.histories.length,

                    itemBuilder: (context, index) {
                      final shift = provider.histories[index];

                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.work),

                          title: Text(shift.checkInTime),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text("Check Out : ${shift.checkOutTime ?? "-"}"),

                              Text("Start Cash : ${shift.startingCash}"),

                              Text("End Cash : ${shift.endingCash ?? "-"}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
