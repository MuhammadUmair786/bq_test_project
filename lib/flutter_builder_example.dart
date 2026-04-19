import 'dart:developer';

import 'package:flutter/material.dart';

class FlutterBuilderExample extends StatefulWidget {
  const FlutterBuilderExample({super.key});

  @override
  State<FlutterBuilderExample> createState() => _FlutterBuilderExampleState();
}

class _FlutterBuilderExampleState extends State<FlutterBuilderExample> {
  // Mock API function for FutureBuilder
  Future<String> simulateApiCall() async {
    log("Data fetching started");
    await Future.delayed(const Duration(seconds: 2));
    return "Data Loaded from Server!";
  }

  bool isActive = false;

  late Future<String> futureData;
  @override
  void initState() {
    super.initState();
    futureData = simulateApiCall();
  }

  @override
  Widget build(BuildContext context) {
    log("rebuildd");
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Advanced Widgets Demo"),
          backgroundColor: Colors.grey, // Bano Qabil Green
          bottom: const TabBar(
            tabs: [
              Tab(text: "Builder"),
              Tab(text: "Future"),
              Tab(text: "Stateful"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // --- 1. BUILDER TAB ---
            _buildBuilderTab(),

            // --- 2. FUTUREBUILDER TAB ---
            _buildFutureTab(),

            // --- 3. STATEFULBUILDER TAB ---
            // _buildStatefulTab(context),
            Column(
              children: [
                StatefulBuilder(
                  builder: (context, switchState) {
                    log("Stateful builder");
                    return SwitchListTile(
                      title: Text("Is it active"),
                      value: isActive,
                      onChanged: (val) {
                        switchState(() {
                          isActive = val;
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 1. Builder Example: Solving the "Context" issue
  Widget _buildBuilderTab() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Builder(
            builder: (context) {
              int a = 3;
              int b = 5;
              return Text("Hi, how are you ${a + b}");
            },
          ),
          ElevatedButton(
            onPressed: () {
              // Using innerContext because it is a child of the Scaffold
              // ScaffoldMessenger.of(context).showSnackBar(
              //   const SnackBar(
              //     content: Text("I am visible because of Builder!"),
              //   ),
              // );
            },
            child: const Text("Show SnackBar (Context Fix)"),
          ),
        ],
      ),
    );
  }

  // 2. FutureBuilder Example: Handling Async Data
  Widget _buildFutureTab() {
    return Center(
      child: FutureBuilder<String>(
        future: futureData,
        builder: (context, snapshot) {
          log("Future builder");
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 50),
                Text(snapshot.data ?? "", style: const TextStyle(fontSize: 18)),
              ],
            );
          }
        },
      ),
    );
  }

  // 3. StatefulBuilder Example: Local State inside Dialog
  Widget _buildStatefulTab(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          _showDialog(context);
        },
        child: const Text("Open Dialog (StatefulBuilder)"),
      ),
    );
  }

  void _showDialog(BuildContext context) {
    bool isToggled = false; // Local variable for the dialog

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Internal State"),
          content: StatefulBuilder(
            builder: (context, setLocalState) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Update this Switch:"),
                  Switch(
                    value: isToggled,
                    onChanged: (val) {
                      // Only widgets inside THIS builder will rebuild
                      setLocalState(() {
                        isToggled = val;
                      });
                    },
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
