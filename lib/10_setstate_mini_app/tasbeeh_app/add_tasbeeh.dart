import 'package:flutter/material.dart';

import 'model.dart';

class AddTasbeehScreen extends StatelessWidget {
  const AddTasbeehScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final targetController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Add New Zikar")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Zikar Name"),
            ),
            TextField(
              controller: targetController,
              decoration: const InputDecoration(labelText: "Target (e.g. 33)"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final Tasbeeh newItem = Tasbeeh(
                  name: nameController.text,
                  target: int.parse(targetController.text),
                );
                Navigator.pop(context, newItem); // Sending data back
              },
              child: const Text("Save Tasbeeh"),
            ),
          ],
        ),
      ),
    );
  }
}
