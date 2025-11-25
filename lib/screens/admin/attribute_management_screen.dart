import 'package:flutter/material.dart';

class AttributeManagementScreen extends StatefulWidget {
  const AttributeManagementScreen({super.key});

  @override
  State<AttributeManagementScreen> createState() => _AttributeManagementScreenState();
}

class _AttributeManagementScreenState extends State<AttributeManagementScreen> {
  List<String> attributes = ["Color", "Size"]; // Mock Data
  final TextEditingController _controller = TextEditingController();

  void _addAttribute() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        attributes.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  void _editAttribute(int index) {
    _controller.text = attributes[index];
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Attribute"),
        content: TextField(controller: _controller),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                attributes[index] = _controller.text.trim();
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

  void _deleteAttribute(int index) {
    setState(() => attributes.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attribute Management")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(controller: _controller, decoration: const InputDecoration(labelText: "New Attribute")),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: _addAttribute, child: const Text("Add")),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: attributes.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(attributes[index]),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit), onPressed: () => _editAttribute(index)),
                      IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteAttribute(index)),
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
