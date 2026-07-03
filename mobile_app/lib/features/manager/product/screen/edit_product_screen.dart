import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/manager_product_model.dart';
import '../model/update_product_request.dart';
import '../provider/manager_product_provider.dart';

class EditProductScreen extends StatefulWidget {
  final ManagerProductModel product;

  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  late TextEditingController categoryController;
  late TextEditingController productController;
  late TextEditingController barcodeController;
  late TextEditingController priceController;
  late TextEditingController imageController;

  @override
  void initState() {
    super.initState();

    categoryController = TextEditingController(text: "1");

    productController = TextEditingController(text: widget.product.productName);

    barcodeController = TextEditingController(text: widget.product.barcode);

    priceController = TextEditingController(
      text: widget.product.basePrice.toString(),
    );

    imageController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),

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
                  await context.read<ManagerProductProvider>().updateProduct(
                    widget.product.productId,

                    UpdateProductRequest(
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

                child: const Text("Update Product"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
