import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'tasbeeh_provider.dart';

class TasbeehCounterWithProviderScreen extends StatelessWidget {
  final int index;
  const TasbeehCounterWithProviderScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TasbeehProvider>();
    final item = provider.allTasbeehs[index];

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${item.count}", style: const TextStyle(fontSize: 100)),
            ElevatedButton(
              onPressed: () =>
                  context.read<TasbeehProvider>().incrementCount(index),
              child: const Text("COUNT"),
            ),
            TextButton.icon(
              onPressed: () =>
                  context.read<TasbeehProvider>().resetCount(index),
              icon: const Icon(Icons.refresh),
              label: const Text("Reset Counter"),
            ),
          ],
        ),
      ),
    );
  }
}
