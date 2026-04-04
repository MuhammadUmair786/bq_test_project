import 'package:bq_test_project/home.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: const Text("User Dashboard")),
      body: Center(
        child: Container(
          // Using Container for padding, margins, and decoration
          margin: const EdgeInsets.all(20.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Takes minimum vertical space
            children: [
              // Using Stack to layer an Image and a Badge
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: Colors.blueAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),

                  const CircleAvatar(
                    backgroundColor: Colors.green,
                    radius: 12,
                    child: Icon(Icons.check, size: 15, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 15), // Spacing between widgets
              const Text(
                "BanuQabil Student",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Mobile App Developer",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              // Row inside a Column for horizontal info
              Row(
                spacing: 10,
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: const [
                      Text("12", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Projects"),
                    ],
                  ),
                  Column(
                    children: const [
                      Text(
                        "1.2k",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Followers"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // A Button represented by a styled Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  "View Portfolio",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const HomeScreen(),
                    ),
                  );
                },
                child: Text("Button"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
