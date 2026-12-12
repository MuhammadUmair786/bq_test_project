import 'package:bq_test_project/02_important_widgets/reusable_user_card.dart';
import 'package:flutter/material.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String img;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.img,
  });
}

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // 2. The Initial List of User Objects
  final List<User> _users = [
    User(
      id: "1",
      name: "Ali Ahmed",
      email: "ali@email.com",
      img: "https://i.pravatar.cc/150?u=1",
    ),
    User(
      id: "2",
      name: "Sara Khan",
      email: "sara@email.com",
      img: "https://i.pravatar.cc/150?u=2",
    ),
  ];

  // Function to Add a User
  void _addNewUser() {
    setState(() {
      // Create a unique ID based on current time
      String newId = DateTime.now().millisecondsSinceEpoch.toString();
      _users.add(
        User(
          id: newId,
          name: "New User $newId",
          email: "user$newId@test.com",
          img: "https://i.pravatar.cc/150?u=$newId",
        ),
      );
    });
  }

  // Function to Delete a User
  // void _deleteUser(String id) {
  //   setState(() {
  //     _users.removeWhere((user) => user.id == id);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Directory"),
        actions: [
          IconButton(
            onPressed: _addNewUser,
            icon: const Icon(Icons.add_circle),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: _users.map((user) {
            return UserCard(email: user.email, name: user.name, img: user.img);

            // 3. Using ListTile for a professional look
            // return Card(
            //   margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            //   child: ListTile(
            //     leading: CircleAvatar(backgroundImage: NetworkImage(user.img)),
            //     title: Text(
            //       user.name,
            //       style: const TextStyle(fontWeight: FontWeight.bold),
            //     ),
            //     subtitle: Text(user.email),
            //     trailing: IconButton(
            //       icon: const Icon(Icons.delete, color: Colors.redAccent),
            //       onPressed: () => _deleteUser(user.id), // Delete by ID
            //     ),
            //   ),
            // );
          }).toList(), // Convert map back to a List for the Column
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewUser,
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
