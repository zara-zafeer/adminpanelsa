import 'package:flutter/material.dart';

class Discount {
  final String name;
  final String code;
  final String type; // "Percentage" or "Fixed Amount"
  final String appliesTo; // "Product", "Category", "All Products"
  final DateTime startDate;
  final DateTime endDate;

  Discount({
    required this.name,
    required this.code,
    required this.type,
    required this.appliesTo,
    required this.startDate,
    required this.endDate,
  });
}

class DiscountManagementScreen extends StatefulWidget {
  const DiscountManagementScreen({super.key});

  @override
  State<DiscountManagementScreen> createState() =>
      _DiscountManagementScreenState();
}

class _DiscountManagementScreenState extends State<DiscountManagementScreen> {
  List<Discount> discounts = []; // Mock data

  void _addDiscount(Discount discount) {
    setState(() {
      discounts.add(discount);
    });
  }

  void _deleteDiscount(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Delete"),
        content:
        Text("Are you sure you want to delete ${discounts[index].name}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                discounts.removeAt(index);
              });
              Navigator.of(ctx).pop();
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openAddDiscountForm() async {
    final result = await showDialog<Discount>(
      context: context,
      builder: (ctx) {
        final _nameController = TextEditingController();
        final _codeController = TextEditingController();
        String _type = "Percentage";
        String _appliesTo = "All Products";
        DateTime _startDate = DateTime.now();
        DateTime _endDate = DateTime.now().add(const Duration(days: 7));

        return AlertDialog(
          title: const Text("Add Discount"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: "Discount Name"),
                ),
                TextField(
                  controller: _codeController,
                  decoration: const InputDecoration(labelText: "Discount Code"),
                ),
                DropdownButtonFormField<String>(
                  value: _type,
                  items: ["Percentage", "Fixed Amount"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) => _type = val!,
                  decoration: const InputDecoration(labelText: "Discount Type"),
                ),
                DropdownButtonFormField<String>(
                  value: _appliesTo,
                  items: ["Product", "Category", "All Products"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) => _appliesTo = val!,
                  decoration: const InputDecoration(labelText: "Applies To"),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Text("Start Date: "),
                    TextButton(
                      child: Text(
                          "${_startDate.year}-${_startDate.month}-${_startDate.day}"),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: _startDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) _startDate = picked;
                      },
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Text("End Date: "),
                    TextButton(
                      child: Text(
                          "${_endDate.year}-${_endDate.month}-${_endDate.day}"),
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: _endDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) _endDate = picked;
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final discount = Discount(
                  name: _nameController.text,
                  code: _codeController.text,
                  type: _type,
                  appliesTo: _appliesTo,
                  startDate: _startDate,
                  endDate: _endDate,
                );
                Navigator.of(ctx).pop(discount);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );

    if (result != null) _addDiscount(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Discount Management"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: _openAddDiscountForm,
              child: const Text("Add Discount"),
            ),
          ),
          const Divider(),
          Expanded(
            child: discounts.isEmpty
                ? const Center(
              child: Text("No discounts available."),
            )
                : ListView.builder(
              itemCount: discounts.length,
              itemBuilder: (context, index) {
                final discount = discounts[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(discount.name),
                    subtitle: Text(
                        "${discount.type} | ${discount.appliesTo}\n${discount.startDate.toLocal().toString().split(' ')[0]} - ${discount.endDate.toLocal().toString().split(' ')[0]}"),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteDiscount(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
