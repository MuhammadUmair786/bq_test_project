import 'package:flutter/material.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int x = 0;

  MainAxisAlignment align = MainAxisAlignment.center;

  @override
  Widget build(BuildContext context) {
    print("Build ");
    return Scaffold(
      appBar: AppBar(
        title: Text("Test Screen"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.dangerous)),

          IconButton(onPressed: () {}, icon: Icon(Icons.abc)),
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: align,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 20,
            children: [
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
              Container(width: 100, height: 50, color: Colors.black),
            ],
          ),
          Text(x.toString(), textScaler: TextScaler.linear(2)),
          ElevatedButton(
            onPressed: () {
              print(x);
            },
            child: Text("Print"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                align = MainAxisAlignment.end;
              });
            },
            child: Text("Change alun"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          setState(() {
            x++;
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
