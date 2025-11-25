import 'package:flutter/material.dart';

class CategoryManagementScreen extends StatefulWidget {
  const CategoryManagementScreen({super.key});

  @override
  State<CategoryManagementScreen> createState() => _CategoryManagementScreenState();
}

class _CategoryManagementScreenState extends State<CategoryManagementScreen> {
  List<String> categories = ["Clothes", "Make Up"]; // Mock Data
  final TextEditingController _controller = TextEditingController();

  void _addCategory() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        categories.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  void _editCategory(int index) {
    _controller.text = categories[index];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Category"),
        content: TextField(controller: _controller),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                categories[index] = _controller.text.trim();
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

  void _deleteCategory(int index) {
    setState(() => categories.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Category Management")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(controller: _controller, decoration: const InputDecoration(labelText: "New Category")),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: _addCategory, child: const Text("Add")),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(categories[index]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit), onPressed: () => _editCategory(index)),
                      IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteCategory(index)),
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
