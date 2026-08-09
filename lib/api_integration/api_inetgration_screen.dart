import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiIntegrationScreen extends StatefulWidget {
  const ApiIntegrationScreen({super.key});

  @override
  State<ApiIntegrationScreen> createState() => _ApiIntegrationScreenState();
}

class _ApiIntegrationScreenState extends State<ApiIntegrationScreen> {
  // We will store the data we get from the internet here
  List<dynamic> _posts = [];
  bool _isLoading = false;

  // ==========================================
  // 1. GET REQUEST (Fetching Data)
  // ==========================================
  Future<void> _fetchData() async {
    setState(() => _isLoading = true);

    // The URL we are getting data from
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

    try {
      // Sending the GET request
      final response = await http.get(url);

      // Status Code 200 means "OK" / Success
      if (response.statusCode == 200) {
        // We must decode the String response body into a Dart List/Map
        final List<dynamic> decodedData = jsonDecode(response.body);

        log("Fetched ${response.body}");

        setState(() {
          // Let's just take the first 10 posts so the screen isn't too long
          _posts = decodedData.take(10).toList();
        });

        log("✅ GET Request Successful!");
      } else {
        log("❌ GET Failed with status: ${response.statusCode}");
      }
    } catch (error) {
      log("❌ Error during GET: $error");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ==========================================
  // 2. POST REQUEST (Sending Data)
  // ==========================================
  Future<void> _sendData() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

    // The new data we want to send to the server
    final Map<String, dynamic> newPostData = {
      'title': 'Bano Qabil Flutter Class',
      'body': 'We are learning API Integration today!',
      'userId': 1,
    };

    try {
      // Sending the POST request
      final response = await http.post(
        url,
        // We have to tell the server we are sending JSON data
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        // We must encode our Dart Map back into a JSON String
        body: json.encode(newPostData),
      );

      // Status Code 201 means "Created" successfully
      if (response.statusCode == 201) {
        log("✅ POST Request Successful!");
        log("Server answered with: ${response.body}");

        _posts.add(jsonDecode(response.body)); // Add the new post to our list

        // Show a success message to the user
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Success! Post created on the server."),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        log("❌ POST Failed with status: ${response.statusCode}");
      }
    } catch (error) {
      log("❌ Error during POST: $error");
    }
  }

  // ==========================================
  // UI CODE
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API Integration Demo"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _fetchData,
                  icon: const Icon(Icons.download),
                  label: const Text("GET Data"),
                ),
                ElevatedButton.icon(
                  onPressed: _sendData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade100,
                  ),
                  icon: const Icon(Icons.upload),
                  label: const Text("POST Data"),
                ),
              ],
            ),
            const Divider(height: 30),

            const Text(
              "Fetched Posts:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Displaying the List
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    ) // Show spinner while loading
                  : _posts.isEmpty
                  ? const Center(child: Text("No data yet. Click 'GET Data'."))
                  : ListView.builder(
                      itemCount: _posts.length,
                      itemBuilder: (context, index) {
                        final post = _posts[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text(post['id'].toString()),
                            ),
                            title: Text(
                              post['title'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              post['body'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
