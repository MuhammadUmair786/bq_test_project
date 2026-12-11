import 'package:bq_test_project/flutter_builder_example.dart';
import 'package:bq_test_project/life_cycle_demo.dart';
import 'package:bq_test_project/product_gallery_screen.dart';
import 'package:bq_test_project/registration_form.dart';
import 'package:bq_test_project/setting_screen.dart';
import 'package:bq_test_project/test.dart';
import 'package:bq_test_project/user_list_screen.dart';
import 'package:bq_test_project/validation_form_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'api_integration/api_inetgration_screen.dart';
import 'firebase/auth_login_firebase_auth.dart';
import 'firebase/events_home_firestore_streambuilder.dart';
import 'local_storage/get_storage.dart';
import 'local_storage/shared_preference.dart';
import 'smart_home_provider/home_screen.dart';
import 'tasbeeh_app/dashboard.dart';
import 'tasbeeh_provider/dashboard.dart';

/// This is very first screen.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              children: [
                // Product Gallery
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProductGallery(),
                      ),
                    );
                  },
                  child: const Text('Product Gallery'),
                ),
                const SizedBox(height: 12),

                // Registration Form
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegistrationForm(),
                      ),
                    );
                  },
                  child: const Text('Registration Form'),
                ),
                const SizedBox(height: 12),

                // Validation Form
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ValidationFormScreen(),
                      ),
                    );
                  },
                  child: const Text('Validation Form'),
                ),
                const SizedBox(height: 12),

                // User List
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const UserListScreen(),
                      ),
                    );
                  },
                  child: const Text('User List'),
                ),
                const SizedBox(height: 12),

                // Lifecycle Demo
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LifecycleDemo(),
                      ),
                    );
                  },
                  child: const Text('Lifecycle Demo'),
                ),
                const SizedBox(height: 12),

                // Settings
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsScreen(),
                      ),
                    );
                  },
                  child: const Text('Settings'),
                ),
                const SizedBox(height: 12),

                // Test Screen
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TestScreen(),
                      ),
                    );
                  },
                  child: const Text('Test Screen'),
                ),
                const SizedBox(height: 12),

                // Tasbeeh Screen
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TasbeehDashboard(),
                      ),
                    );
                  },
                  child: const Text('Tasbeeh Screen'),
                ),
                const SizedBox(height: 12),

                // Tasbeeh With Providers
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.lightGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const TasbeehDashboardWithProviderScreen(),
                      ),
                    );
                  },
                  child: const Text('Tasbeeh With Providers'),
                ),
                const SizedBox(height: 12),

                // Smart Home
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SmartHomeScreen(),
                      ),
                    );
                  },
                  child: const Text('Smart Home'),
                ),
                const SizedBox(height: 12),

                // Builders
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FlutterBuilderExample(),
                      ),
                    );
                  },
                  child: const Text('Builders'),
                ),
                const SizedBox(height: 12),

                // API Integration
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ApiIntegrationScreen(),
                      ),
                    );
                  },
                  child: const Text('API Integration'),
                ),
                const SizedBox(height: 12),

                // Shared Preferences
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.brown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SharedPrefsDemo(),
                      ),
                    );
                  },
                  child: const Text('Shared Preferences'),
                ),
                const SizedBox(height: 12),

                // Get Storage
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GetStorageDemo(),
                      ),
                    );
                  },
                  child: const Text('Get Storage'),
                ),
                const SizedBox(height: 12),

                // Firebase Events
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  onPressed: () {
                    final user = FirebaseAuth.instance.currentUser;
                    if (user != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const EventsHomeFirestoreStreamBuilder(),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AuthLoginFirebaseAuth(),
                        ),
                      );
                    }
                  },
                  child: const Text('Firebase Events'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
