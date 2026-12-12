import 'package:flutter/material.dart';

/// Lesson 01 — Column / Row alignment & mainAxisSize
class LayoutAlignmentScreen extends StatelessWidget {
  const LayoutAlignmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('01 · Layout Alignment')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'mainAxisAlignment = along the main axis\n'
            'crossAxisAlignment = along the cross axis\n'
            'mainAxisSize = min (hug) vs max (fill)',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Text('Column · MainAxisAlignment.spaceEvenly',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            height: 160,
            color: Colors.blue.shade50,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                _Box(Colors.red),
                _Box(Colors.green),
                _Box(Colors.blue),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Row · MainAxisAlignment.spaceBetween',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            height: 80,
            color: Colors.orange.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                _Box(Colors.purple),
                _Box(Colors.teal),
                _Box(Colors.amber),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Column · mainAxisSize.min (hugs children)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            color: Colors.grey.shade200,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                _Box(Colors.indigo),
                _Box(Colors.pink),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box(this.color);
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: 48, height: 48, color: color);
  }
}
