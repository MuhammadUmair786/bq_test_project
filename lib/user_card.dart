import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  const UserCard({
    super.key,
    required this.name,
    required this.email,
    required this.img,
  });

  final String img;
  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(backgroundImage: NetworkImage(img)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(email),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.green),
          onPressed: () {}, // Delete by ID
        ),
      ),
    );
  }
}
