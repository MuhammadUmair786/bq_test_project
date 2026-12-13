import 'package:flutter/material.dart';

class SettingsSetStateScreen extends StatefulWidget {
  const SettingsSetStateScreen({super.key});

  @override
  State<SettingsSetStateScreen> createState() => _SettingsSetStateScreenState();
}

class _SettingsSetStateScreenState extends State<SettingsSetStateScreen> {
  // 1. Define the Boolean States
  bool _isWifiOn = false;
  bool _isNotificationsEnabled = true;
  bool _isTaskCompleted = false;
  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Settings")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Basic Widgets",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Divider(),

            // --- Basic Row with Switch ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Wi-Fi Connection"),
                Switch(
                  value: _isWifiOn,
                  onChanged: (value) {
                    setState(() => _isWifiOn = value);
                  },
                ),
              ],
            ),

            // --- Basic Row with Checkbox ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Complete Assignment"),
                Checkbox(
                  value: _isTaskCompleted,
                  onChanged: (value) {
                    setState(() => _isTaskCompleted = value!);
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),
            const Text(
              "ListTile Widgets (Recommended)",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Divider(),

            // --- SwitchListTile: Best for Settings ---
            SwitchListTile(
              title: const Text("Push Notifications"),
              subtitle: const Text("Receive alerts for new messages"),
              secondary: const Icon(Icons.notifications_active),
              value: _isNotificationsEnabled,
              onChanged: (value) {
                setState(() => _isNotificationsEnabled = value);
              },
            ),

            // --- CheckboxListTile: Best for Forms/Terms ---
            CheckboxListTile(
              title: const Text("Accept Terms & Conditions"),
              subtitle: const Text("Read the privacy policy carefully"),
              secondary: const Icon(Icons.verified_user),
              controlAffinity: ListTileControlAffinity.platform,

              // Moves checkbox to the left
              value: _acceptTerms,
              onChanged: (value) {
                setState(() => _acceptTerms = value!);
              },
            ),
          ],
        ),
      ),
    );
  }
}
