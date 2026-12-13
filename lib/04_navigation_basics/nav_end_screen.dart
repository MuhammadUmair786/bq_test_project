import 'package:flutter/material.dart';

/// Lesson 04 — Destination screen; pop goes back
class NavEndScreen extends StatelessWidget {
  const NavEndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('04 · End Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You are on End Screen.'),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: () {
                // pop = remove this screen and return to Start Screen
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
