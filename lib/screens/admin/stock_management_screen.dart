import 'package:flutter/material.dart';
import '../../models/stock_model.dart';

class StockManagementScreen extends StatefulWidget {
  final List<String>? productNames;

  const StockManagementScreen({super.key, this.productNames});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  final _formKey = GlobalKey<FormState>();
  List<String> mockProducts = [
    'Classic T-Shirt',
    'Matte Lipstick',
    'Running Shoes',
    'Sunglasses',
  ];

  List<Stock> stocks = [];

  String? selectedProduct;
  final TextEditingController attributeController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  String? editingId;

  @override
  void initState() {
    super.initState();
    if (widget.productNames != null && widget.productNames!.isNotEmpty) {
      mockProducts = List.from(widget.productNames!);
    }

    // Preload some stock (optional)
    stocks = [
      Stock(id: UniqueKey().toString(), productName: mockProducts[0], attribute: 'Red', quantity: 10),
      Stock(id: UniqueKey().toString(), productName: mockProducts[1], attribute: null, quantity: 25),
    ];
  }

  void _clearForm() {
    setState(() {
      selectedProduct = null;
      attributeController.clear();
      qtyController.clear();
      editingId = null;
    });
  }

  void _saveStock() {
    if (!_formKey.currentState!.validate()) return;

    final prod = selectedProduct!;
    final attr = attributeController.text.trim().isEmpty ? null : attributeController.text.trim();
    final qty = int.tryParse(qtyController.text.trim()) ?? 0;

    if (editingId != null) {
      final idx = stocks.indexWhere((s) => s.id == editingId);
      if (idx != -1) {
        setState(() {
          stocks[idx].productName = prod;
          stocks[idx].attribute = attr;
          stocks[idx].updateQuantity(qty);
        });
      }
    } else {
      final newStock = Stock(
        id: UniqueKey().toString(),
        productName: prod,
        attribute: attr,
        quantity: qty,
      );
      setState(() => stocks.add(newStock));
    }

    _clearForm();
  }

  void _editStock(Stock s) {
    setState(() {
      editingId = s.id;
      selectedProduct = s.productName;
      attributeController.text = s.attribute ?? '';
      qtyController.text = s.quantity.toString();
    });
  }

  void _deleteStock(String id) {
    setState(() => stocks.removeWhere((s) => s.id == id));
  }

  void _increaseStock(Stock s) {
    setState(() {
      s.updateQuantity(s.quantity + 1);
    });
  }

  void _decreaseStock(Stock s) {
    setState(() {
      final newQty = (s.quantity - 1).clamp(0, 1000000);
      s.updateQuantity(newQty);
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = mockProducts;

    return Scaffold(
      appBar: AppBar(title: const Text('Stock Management')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // FORM (Add / Edit)
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 10),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      DropdownButtonFormField<String>(
                        value: selectedProduct,
                        decoration: const InputDecoration(
                          labelText: 'Product',
                          border: OutlineInputBorder(),
                        ),
                        items: products.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                        onChanged: (val) => setState(() => selectedProduct = val),
                        validator: (v) => v == null || v.isEmpty ? 'Select product' : null,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: attributeController,
                        decoration: const InputDecoration(
                          labelText: 'Attribute (optional - e.g. Color/Size)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: qtyController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Quantity',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          final n = int.tryParse(v ?? '');
                          if (n == null) return 'Enter valid number';
                          if (n < 0) return 'Quantity cannot be negative';
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: _saveStock,
                            child: Text(editingId != null ? 'Update Stock' : 'Add Stock'),
                          ),
                          const SizedBox(width: 10),
                          TextButton(onPressed: _clearForm, child: const Text('Clear')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // STOCK LIST HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Expanded(child: Text('Product', style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 10),
                Expanded(child: Text('Attribute', style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 10),
                Expanded(child: Text('Quantity', style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 10),
                Text('Actions', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(),

            // STOCK LIST
            Expanded(
              child: ListView.builder(
                itemCount: stocks.length,
                itemBuilder: (context, index) {
                  final s = stocks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      title: Text(s.productName),
                      subtitle: Text(s.attribute ?? 'No attribute'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () => _decreaseStock(s),
                          ),
                          Text(s.quantity.toString()),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () => _increaseStock(s),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _editStock(s),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteStock(s.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
