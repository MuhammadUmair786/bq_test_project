import 'dart:async';
import 'package:flutter/material.dart';

class LifecycleDemoScreen extends StatefulWidget {
  const LifecycleDemoScreen({super.key});

  @override
  State<LifecycleDemoScreen> createState() => _LifecycleDemoScreenState();
}

class _LifecycleDemoScreenState extends State<LifecycleDemoScreen> {
  int _counter = 0;
  late Timer _timer;
  Color _bgColor = Colors.white;

  // 1. initState(): Called EXACTLY once when the widget is created.
  // Best for: Initializing variables, starting timers, or API calls.
  @override
  void initState() {
    super.initState();
    print("Step 1: initState() - The widget is being born!");

    // Auto-increment counter every 5 seconds
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      _incrementCounter();
    });
  }

  // 2. didChangeDependencies(): Called immediately after initState.
  // Best for: Accessing InheritedWidgets like Theme.of(context).
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("Step 2: didChangeDependencies() - Context is now available.");
  }

  void _incrementCounter() {
    // 3. setState(): Tells Flutter the data changed.
    // This triggers the build() method again.
    setState(() {
      _counter++;
      _bgColor = (_counter % 2 == 0)
          ? Colors.blue.shade50
          : Colors.green.shade50;
    });
    print("Step 3: setState() - Data changed, UI will rebuild.");
  }

  // 4. build(): Called every time the UI needs to be redrawn.
  @override
  Widget build(BuildContext context) {
    print("Step 4: build() - Drawing the UI pixels.");
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(title: const Text("Stateful Lifecycle")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You have pressed the button this many times:"),
            Text('$_counter', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: const Text("Add +1"),
            ),
          ],
        ),
      ),
    );
  }

  // 5. dispose(): Called when the widget is removed from the tree FOREVER.
  // Best for: Cancelling timers, closing controllers to avoid MEMORY LEAKS.
  @override
  void dispose() {
    print("Step 5: dispose() - Cleaning up before destruction.");
    _timer.cancel(); // Stop the timer to save battery/memory
    super.dispose();
  }
}
