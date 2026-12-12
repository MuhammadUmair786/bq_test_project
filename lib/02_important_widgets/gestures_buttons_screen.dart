import 'package:flutter/material.dart';

/// Lesson 02 — GestureDetector, InkWell, buttons
class GesturesButtonsScreen extends StatelessWidget {
  const GesturesButtonsScreen({super.key});

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('02 · Gestures & Buttons')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('GestureDetector — tap / double / long-press',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _toast(context, 'onTap'),
            onDoubleTap: () => _toast(context, 'onDoubleTap'),
            onLongPress: () => _toast(context, 'onLongPress'),
            child: Container(
              height: 80,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.indigo.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Try tap · double-tap · long-press'),
            ),
          ),
          const SizedBox(height: 24),
          const Text('InkWell — Material ripple on tap',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Material(
            color: Colors.teal.shade100,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _toast(context, 'InkWell tapped'),
              child: const SizedBox(
                height: 80,
                child: Center(child: Text('Tap for ripple')),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Common buttons',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              ElevatedButton(
                onPressed: () => _toast(context, 'ElevatedButton'),
                child: const Text('Elevated'),
              ),
              FilledButton(
                onPressed: () => _toast(context, 'FilledButton'),
                child: const Text('Filled'),
              ),
              OutlinedButton(
                onPressed: () => _toast(context, 'OutlinedButton'),
                child: const Text('Outlined'),
              ),
              TextButton(
                onPressed: () => _toast(context, 'TextButton'),
                child: const Text('Text'),
              ),
              IconButton(
                onPressed: () => _toast(context, 'IconButton'),
                icon: const Icon(Icons.favorite),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
