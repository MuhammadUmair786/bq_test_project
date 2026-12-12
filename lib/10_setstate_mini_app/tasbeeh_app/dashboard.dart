import 'dart:developer';

import 'package:flutter/material.dart';

import 'add_tasbeeh.dart';
import 'counter_screen.dart';
import 'model.dart';

class TasbeehDashboard extends StatefulWidget {
  const TasbeehDashboard({super.key});

  @override
  State<TasbeehDashboard> createState() => _TasbeehDashboardState();
}

class _TasbeehDashboardState extends State<TasbeehDashboard> {
  final List<Tasbeeh> tasbeehList = [];

  // Function to navigate and WAIT for the new item
  void _navigateToAddScreen() async {
    final Tasbeeh? newItem = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTasbeehScreen()),
    );

    if (newItem != null) {
      setState(() => tasbeehList.add(newItem));
    }
  }

  @override
  Widget build(BuildContext context) {
    log("rebuild");
    return Scaffold(
      appBar: AppBar(title: const Text("My Tasbeehs")),
      body: SingleChildScrollView(
        child: Column(
          children: tasbeehList.map((tasbeeh) {
            return ListTile(
              title: Text(tasbeeh.name),
              subtitle: Text(
                "Count: ${tasbeeh.count}, Target: ${tasbeeh.target}",
              ),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CounterScreen(tasbeeh: tasbeeh),
                  ),
                ).then((a) {
                  setState(() {});
                  print("Returned from CounterScreen, ${tasbeeh.count}.");
                }); // Refresh when returning

                print("Navigated to CounterScreen for ${tasbeeh.name}");
              },
            );
          }).toList(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
