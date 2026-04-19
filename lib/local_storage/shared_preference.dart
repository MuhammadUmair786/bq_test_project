import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsDemo extends StatefulWidget {
  const SharedPrefsDemo({super.key});

  @override
  State<SharedPrefsDemo> createState() => _SharedPrefsDemoState();
}

class _SharedPrefsDemoState extends State<SharedPrefsDemo> {
  // Controller to get text from the input field
  final TextEditingController _nameController = TextEditingController();
  String _savedName = "No data found";

  @override
  void initState() {
    super.initState();
    // Load data as soon as the app starts
    _loadName();
  }

  // LOAD DATA: This reads the value from the phone's memory
  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // If 'user_name' doesn't exist, it returns null
      _savedName = prefs.getString('user_name') ?? "No data saved yet";
    });
  }

  // SAVE DATA: This writes the value to the phone's memory
  Future<void> _saveName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', _nameController.text);

    // Refresh the UI to show the new saved name
    _loadName();
    _nameController.clear();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data Saved to Local Storage!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shared Preferences")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Stored Value: $_savedName",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter your name",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveName,
              child: const Text("Save & Restart App to Test"),
            ),
          ],
        ),
      ),
    );
  }
}
