import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'security_provider.dart';

class ControlPanelScreen extends StatelessWidget {
  const ControlPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log("❌ LOG: [Control Panel] Entire Build Method Triggered!");

    return Scaffold(
      appBar: AppBar(title: const Text("Control Panel")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("This text is static and shouldn't rebuild."),
            const Divider(),

            // Consumer 1: Just for the Status Text
            Consumer<SecurityProvider>(
              builder: (context, securityValue, child) {
                log("🚨 LOG: [Consumer] Only Status Text Rebuilt!");
                return Text(
                  "Status: ${securityValue.isAlarmArmed ? 'ACTIVE' : 'INACTIVE'}",
                );
              },
            ),

            const SizedBox(height: 30),

            // Consumer 2: For the Button and Log Count
            Consumer<SecurityProvider>(
              builder: (context, securityValue, child) {
                log("📝 LOG: [Consumer] Only Button & Log Count Rebuilt!");
                return Column(
                  children: [
                    Text("Total Activity Logs: ${securityValue.securityLogs}"),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: securityValue.isAlarmArmed
                            ? Colors.red
                            : Colors.green,
                      ),
                      onPressed: () {
                        // Using the instance from the builder instead of context.read
                        securityValue.toggleAlarm();

                        // context.read<SecurityProvider>().toggleAlarm();
                      },
                      child: Text(
                        securityValue.isAlarmArmed
                            ? "DISARM SYSTEM"
                            : "ARM SYSTEM",
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
