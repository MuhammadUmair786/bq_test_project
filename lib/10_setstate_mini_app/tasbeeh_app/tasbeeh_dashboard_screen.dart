import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:bq_test_project/models/tasbeeh_model.dart';

import 'add_tasbeeh_screen.dart';
import 'tasbeeh_counter_screen.dart';

class TasbeehDashboardScreen extends StatefulWidget {
  const TasbeehDashboardScreen({super.key});

  @override
  State<TasbeehDashboardScreen> createState() => _TasbeehDashboardScreenState();
}

class _TasbeehDashboardScreenState extends State<TasbeehDashboardScreen> {
  final List<Tasbeeh> tasbeehList = [];

  // await Navigator.push = wait until the next screen pops a result
  // (same idea as await Future in Dart lesson 11)
  void _navigateToAddTasbeeh() async {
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
                // .then runs when the Future from push completes (screen popped)
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TasbeehCounterScreen(tasbeeh: tasbeeh),
                  ),
                ).then((_) {
                  setState(() {}); // refresh UI after coming back
                  print('Returned from TasbeehCounterScreen, ${tasbeeh.count}.');
                });

                print('Came back from TasbeehCounterScreen for ${tasbeeh.name}');
              },
            );
          }).toList(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddTasbeeh,
        child: const Icon(Icons.add),
      ),
    );
  }
}
