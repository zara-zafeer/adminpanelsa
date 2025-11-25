import 'package:flutter/material.dart';

class ManufacturerManagementScreen extends StatefulWidget {
  const ManufacturerManagementScreen({super.key});

  @override
  State<ManufacturerManagementScreen> createState() => _ManufacturerManagementScreenState();
}

class _ManufacturerManagementScreenState extends State<ManufacturerManagementScreen> {
  List<String> manufacturers = ["Default Manufacturer", "Brand A"]; // Mock Data
  final TextEditingController _controller = TextEditingController();

  void _addManufacturer() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        manufacturers.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  void _editManufacturer(int index) {
    _controller.text = manufacturers[index];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Manufacturer"),
        content: TextField(controller: _controller),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                manufacturers[index] = _controller.text.trim();
                _controller.clear();
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _deleteManufacturer(int index) {
    setState(() => manufacturers.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manufacturer Management")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(controller: _controller, decoration: const InputDecoration(labelText: "New Manufacturer")),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: _addManufacturer, child: const Text("Add")),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: manufacturers.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(manufacturers[index]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit), onPressed: () => _editManufacturer(index)),
                      IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteManufacturer(index)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
