import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'security_provider.dart';
import 'control_panel_screen.dart';

class SmartHomeScreen extends StatelessWidget {
  const SmartHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This watches the WHOLE provider. If ANYTHING changes, this whole screen rebuilds.
    final SecurityProvider security = context.watch<SecurityProvider>();

    log("❌ LOG: [Home Screen] Entire Build Method Triggered!");

    return Scaffold(
      appBar: AppBar(title: const Text("Home Status")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              security.isAlarmArmed ? Icons.shield : Icons.shield_outlined,
              size: 100,
              color: security.isAlarmArmed ? Colors.green : Colors.red,
            ),
            Text(
              "System: ${security.isAlarmArmed ? 'ARMED' : 'DISARMED'}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ControlPanelScreen()),
              ),
              child: const Text("Go to Control Panel"),
            ),
          ],
        ),
      ),
    );
  }
}
