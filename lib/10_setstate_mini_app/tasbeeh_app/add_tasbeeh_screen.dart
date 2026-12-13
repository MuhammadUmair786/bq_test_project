import 'package:flutter/material.dart';

import 'package:bq_test_project/models/tasbeeh_model.dart';

class AddTasbeehScreen extends StatefulWidget {
  const AddTasbeehScreen({super.key});

  @override
  State<AddTasbeehScreen> createState() => _AddTasbeehScreenState();
}

class _AddTasbeehScreenState extends State<AddTasbeehScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final Tasbeeh newItem = Tasbeeh(
      name: _nameController.text.trim(),
      target: int.parse(_targetController.text.trim()),
    );
    Navigator.pop(context, newItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add New Zikar")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: "Zikar Name",
                  hintText: "e.g. SubhanAllah",
                  prefixIcon: Icon(Icons.menu_book),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a zikar name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _targetController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submitForm(),
                decoration: const InputDecoration(
                  labelText: "Target",
                  hintText: "e.g. 33",
                  prefixIcon: Icon(Icons.flag),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a target";
                  }
                  final target = int.tryParse(value.trim());
                  if (target == null) {
                    return "Target must be a number";
                  }
                  if (target <= 0) {
                    return "Target must be greater than 0";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _submitForm,
                child: const Text("Save Tasbeeh"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
