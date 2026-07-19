import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../inventory/model/manager_store_model.dart';
import '../model/manager_staff_model.dart';
import '../model/update_staff_request.dart';
import '../provider/manager_staff_provider.dart';

class EditStaffScreen extends StatefulWidget {
  final ManagerStaffModel staff;

  const EditStaffScreen({super.key, required this.staff});

  @override
  State<EditStaffScreen> createState() => _EditStaffScreenState();
}

class _EditStaffScreenState extends State<EditStaffScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController positionController;

  late int selectedStore;

  @override
  void initState() {
    super.initState();

    positionController = TextEditingController(text: widget.staff.position);

    selectedStore = widget.staff.storeId;

    Future.microtask(() {
      context.read<ManagerStaffProvider>().loadStores();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ManagerStaffProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Staff")),

      body: Form(
        key: _formKey,

        child: ListView(
          padding: const EdgeInsets.all(16),

          children: [
            TextFormField(
              initialValue: widget.staff.fullName,

              readOnly: true,

              decoration: const InputDecoration(
                labelText: "Full Name",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextFormField(
              initialValue: widget.staff.phoneNumber,

              readOnly: true,

              decoration: const InputDecoration(
                labelText: "Phone",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<int>(
              value: selectedStore,

              decoration: const InputDecoration(
                labelText: "Store",

                border: OutlineInputBorder(),
              ),

              items: provider.stores.map((ManagerStoreModel store) {
                return DropdownMenuItem(
                  value: store.storeId,

                  child: Text(store.storeName),
                );
              }).toList(),

              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  selectedStore = value;
                });
              },
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: positionController,

              decoration: const InputDecoration(
                labelText: "Position",

                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter position";
                }

                return null;
              },
            ),

            const SizedBox(height: 40),

            SizedBox(
              height: 50,

              child: ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }

                  await provider.updateStaff(
                    widget.staff.staffId,

                    UpdateStaffRequest(
                      storeId: selectedStore,

                      position: positionController.text,
                    ),
                  );

                  if (!context.mounted) return;

                  Navigator.pop(context);
                },

                child: const Text("Update"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
