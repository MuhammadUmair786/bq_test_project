import 'package:flutter/material.dart';

import 'model.dart';

class CounterScreen extends StatefulWidget {
  final Tasbeeh tasbeeh;
  const CounterScreen({super.key, required this.tasbeeh});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.tasbeeh.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${widget.tasbeeh.count}",
              style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
            ),
            Text("Goal: ${widget.tasbeeh.target}"),
            const SizedBox(height: 50),
            GestureDetector(
              onTap: () {
                setState(() {
                  if (widget.tasbeeh.count < widget.tasbeeh.target) {
                    widget.tasbeeh.count++;
                  }
                });
              },
              child: Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: widget.tasbeeh.count < widget.tasbeeh.target
                      ? Colors.green
                      : Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    "TAP",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
