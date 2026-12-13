import 'package:bq_test_project/04_navigation_basics/nav_end_screen.dart';
import 'package:flutter/material.dart';

/// Lesson 04 — Basic navigation (push / pop, no data)
class NavStartScreen extends StatelessWidget {
  const NavStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('04 · Start Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This screen only navigates.\nNo data is passed yet.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                // push = open a new screen on top of the stack
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NavEndScreen(),
                  ),
                );
              },
              child: const Text('Go to End Screen (push)'),
            ),
          ],
        ),
      ),
    );
  }
}
