import 'package:flutter/material.dart';

/// Lesson 01 — Expanded vs Flexible
class ExpandedFlexibleScreen extends StatelessWidget {
  const ExpandedFlexibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('01 · Expanded vs Flexible')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Expanded → fills remaining space (flex: 1 by default).\n'
              'Flexible → can take less than remaining space (fit: loose).',
            ),
            const SizedBox(height: 20),
            const Text('Row with Expanded',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SizedBox(
              height: 60,
              child: Row(
                children: [
                  Container(
                    width: 60,
                    color: Colors.red,
                    child: const Center(
                      child: Text('fixed', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.green,
                      child: const Center(
                        child: Text('Expanded',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Container(
                    width: 60,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('fixed', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Row with Flexible (child smaller than free space)',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SizedBox(
              height: 60,
              child: Row(
                children: [
                  Container(
                    width: 60,
                    color: Colors.red,
                    child: const Center(
                      child: Text('fixed', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  Flexible(
                    child: Container(
                      // Without width, Flexible still lays out child loosely
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      color: Colors.orange,
                      child: const Center(
                        child: Text('Flexible',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Container(
                    width: 60,
                    color: Colors.blue,
                    child: const Center(
                      child: Text('fixed', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Two Expanded with different flex',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SizedBox(
              height: 60,
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.purple,
                      child: const Center(
                        child: Text('flex: 1',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.teal,
                      child: const Center(
                        child: Text('flex: 2',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
