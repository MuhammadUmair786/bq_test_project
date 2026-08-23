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
      body: ListView.builder(
        itemCount: tasbeehList.length,
        itemBuilder: (context, index) {
          Tasbeeh tasbeeh = tasbeehList[index];

          return ListTile(
            title: Text(tasbeeh.name),
            subtitle: Text("Progress: ${tasbeeh.count}/${tasbeeh.target}"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () async {
              // Passing the specific item to the counter screen
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CounterScreen(tasbeeh: tasbeeh),
                ),
              );
              setState(() {}); // Refresh list when coming back
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
