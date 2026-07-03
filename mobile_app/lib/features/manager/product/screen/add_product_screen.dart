import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/create_product_request.dart';
import '../provider/manager_product_provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final categoryController = TextEditingController();

  final productController = TextEditingController();

  final barcodeController = TextEditingController();

  final priceController = TextEditingController();

  final imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: categoryController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Category ID"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: productController,
              decoration: const InputDecoration(labelText: "Product Name"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: barcodeController,
              decoration: const InputDecoration(labelText: "Barcode"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Price"),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: imageController,
              decoration: const InputDecoration(labelText: "Image Url"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () async {
                  await context.read<ManagerProductProvider>().createProduct(
                    CreateProductRequest(
                      categoryId: int.parse(categoryController.text),

                      productName: productController.text,

                      barcode: barcodeController.text,

                      basePrice: double.parse(priceController.text),

                      imageUrl: imageController.text,
                    ),
                  );

                  if (!context.mounted) return;

                  Navigator.pop(context);
                },

                child: const Text("Create Product"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
