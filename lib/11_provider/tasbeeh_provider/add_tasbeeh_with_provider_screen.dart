import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'tasbeeh_provider.dart';

class AddTasbeehWithProviderScreen extends StatefulWidget {
  const AddTasbeehWithProviderScreen({super.key});

  @override
  State<AddTasbeehWithProviderScreen> createState() =>
      _AddTasbeehWithProviderScreenState();
}

class _AddTasbeehWithProviderScreenState
    extends State<AddTasbeehWithProviderScreen> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';

  int _target = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Zikar")),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: TextEditingController(text: ""),
                decoration: const InputDecoration(labelText: "Name"),
                validator: (v) => v!.isEmpty ? "Enter name" : null,
                onSaved: (v) => _name = v!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Target"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Enter target" : null,
                onSaved: (v) => _target = int.parse(v!),
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // Tell Provider to add data
                    context.read<TasbeehProvider>().addZikar(_name, _target);

                    Navigator.pop(context);
                  }
                },
                child: const Text("Add"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
