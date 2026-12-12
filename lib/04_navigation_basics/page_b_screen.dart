import 'package:flutter/material.dart';

/// Lesson 04 — Destination screen; pop goes back
class PageBScreen extends StatelessWidget {
  const PageBScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('04 · Page B')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You are on Page B.'),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () {
                // pop = remove this screen and return to Page A
                Navigator.pop(context);
              },
              child: const Text('Go back (pop)'),
            ),
          ],
        ),
      ),
    );
  }
}
