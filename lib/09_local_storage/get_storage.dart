import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class GetStorageDemo extends StatefulWidget {
  const GetStorageDemo({super.key});

  @override
  State<GetStorageDemo> createState() => _GetStorageDemoState();
}

class _GetStorageDemoState extends State<GetStorageDemo> {
  // Initialize GetStorage box
  final GetStorage box = GetStorage();

  // Variables to display
  String _savedEmail = "Unknown";
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    // In GetStorage, reading is synchronous (no 'await' needed usually)
    _loadSettings();
  }

  void _loadSettings() {
    setState(() {
      // .read(key) looks for the data
      _savedEmail = box.read('email') ?? "No Email Saved";
      _isDarkMode = box.read('dark_mode') ?? false;
    });
  }

  void _saveSettings() {
    // .write(key, value) saves it instantly
    box.write('email', 'student@banoqabil.com');
    box.write('dark_mode', !_isDarkMode);

    _loadSettings(); // Refresh UI
  }

  void _clearData() {
    // Removes everything in storage
    box.erase();
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Get Storage Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.storage, size: 80, color: Colors.orange),
            const SizedBox(height: 20),
            Text("Saved Email: $_savedEmail"),
            Text("Mode: ${_isDarkMode ? 'Dark' : 'Light'}"),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _saveSettings,
              child: const Text("Toggle Settings & Save"),
            ),
            TextButton(
              onPressed: _clearData,
              child: const Text(
                "Erase All Data",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
