import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 🌈 Root Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Cycle Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blueAccent,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      home: const ListCyclePage(),
    );
  }
}

// 🧩 Parent Widget — Main Page
class ListCyclePage extends StatefulWidget {
  const ListCyclePage({super.key});

  @override
  _ListCyclePageState createState() => _ListCyclePageState();
}

class _ListCyclePageState extends State<ListCyclePage> {
  List<String> items = ["Product Life Cycle Tracker", "Order Processing Cycle", "Payment Approval Cycle"];

  // 🪄 Functions passed as parameters
  void _editItem(String item) {
    final controller = TextEditingController(text: item);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Edit Item",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: "Enter new name",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("Save"),
              onPressed: () {
                setState(() {
                  int index = items.indexOf(item);
                  if (index != -1) items[index] = controller.text;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Item renamed to ${controller.text}")),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _deleteItem(String item) {
    setState(() {
      items.remove(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$item deleted"),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _nextItem(String item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Proceeding to next phase for $item"),
        backgroundColor: Colors.green,
      ),
    );
  }

  // 🧠 Build UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Cycle Activity"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Container(
        color: Colors.grey.shade100,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        child: items.isEmpty
            ? const Center(
                child: Text(
                  "No items yet. Tap + to add one!",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ListCycleItemWidget(
                    item: items[index],
                    onEdit: _editItem,
                    onDelete: _deleteItem,
                    onNext: _nextItem,
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            items.add("Item ${items.length + 1}");
          });
        },
        icon: const Icon(Icons.add),
        label: const Text("Add Item"),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}

// 🎨 Custom Widget — Reusable List Item
class ListCycleItemWidget extends StatelessWidget {
  final String item;
  final void Function(String) onEdit;
  final void Function(String) onDelete;
  final void Function(String) onNext;

  const ListCycleItemWidget({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent,
          child: Text(
            item.substring(0, 1),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          item,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        subtitle: const Text(
          "Tap an action below:",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blueAccent),
              tooltip: "Edit",
              onPressed: () => onEdit(item),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              tooltip: "Delete",
              onPressed: () => onDelete(item),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.green),
              tooltip: "Next",
              onPressed: () => onNext(item),
            ),
          ],
        ),
      ),
    );
  }
}
