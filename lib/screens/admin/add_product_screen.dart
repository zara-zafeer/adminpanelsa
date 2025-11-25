import 'package:flutter/material.dart';
import '../../models/product_model.dart';

class AddProductScreen extends StatefulWidget {
  final Product? product;        // null → add mode, not null → edit mode
  final Function(Product)? onAdd;
  final Function(Product)? onUpdate;

  const AddProductScreen({
    super.key,
    this.product,
    this.onAdd,
    this.onUpdate,
  });

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController categoryController;

  @override
  void initState() {
    super.initState();

    // If editing → fill previous data
    nameController =
        TextEditingController(text: widget.product?.name ?? "");
    priceController =
        TextEditingController(text: widget.product?.price.toString() ?? "");
    categoryController =
        TextEditingController(text: widget.product?.category ?? "");
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      final newProduct = Product(
        name: nameController.text,
        price: double.parse(priceController.text),
        category: categoryController.text,
      );

      // EDIT MODE
      if (widget.product != null) {
        widget.onUpdate?.call(newProduct);
      }
      // ADD MODE
      else {
        widget.onAdd?.call(newProduct);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Product" : "Add Product"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // NAME
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Product Name"),
                validator: (value) =>
                value!.isEmpty ? "Enter product name" : null,
              ),

              // PRICE
              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                value!.isEmpty ? "Enter price" : null,
              ),

              // CATEGORY
              TextFormField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: "Category"),
                validator: (value) =>
                value!.isEmpty ? "Enter category" : null,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _saveProduct,
                child: Text(isEdit ? "Update Product" : "Add Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
