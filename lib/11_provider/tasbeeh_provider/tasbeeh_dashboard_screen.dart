import 'package:bq_test_project/11_provider/tasbeeh_provider/tasbeeh_counter_with_provider_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'add_tasbeeh_with_provider_screen.dart';
import 'tasbeeh_provider.dart';

class TasbeehDashboardWithProviderScreen extends StatelessWidget {
  const TasbeehDashboardWithProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Accessing the provider
    final TasbeehProvider provider = context.watch<TasbeehProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Tasbeeh Pro")),
      body: ListView.builder(
        itemCount: provider.allTasbeehs.length,
        itemBuilder: (context, index) {
          final item = provider.allTasbeehs[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text("${item.count} / ${item.target}"),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    TasbeehCounterWithProviderScreen(index: index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AddTasbeehWithProviderScreen(),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
