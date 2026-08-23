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
import 'package:flutter_animate/flutter_animate.dart';

import 'api_integration/api_inetgration_screen.dart';
import 'firebase/auth_login_firebase_auth.dart';
import 'firebase/events_home_firestore_streambuilder.dart';
import 'local_storage/get_storage.dart';
import 'local_storage/shared_preference.dart';
import 'smart_home_provider/home_screen.dart';
import 'tasbeeh_app/dashboard.dart';
import 'tasbeeh_provider/dashboard.dart';

/// This is very first screen.
/// Okay
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  /// If already logged in → events home, otherwise → login.
  void _openFirebaseEvents(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _navigate(context, const EventsHomeFirestoreStreamBuilder());
    } else {
      _navigate(context, const AuthLoginFirebaseAuth());
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttons = <({String label, Color color, Widget screen})>[
      (
        label: 'Product Gallery',
        color: Colors.indigo,
        screen: const ProductGallery(),
      ),
      (
        label: 'Registration Form',
        color: Colors.teal,
        screen: const RegistrationForm(),
      ),
      (
        label: 'Validation Form',
        color: Colors.deepPurple,
        screen: const ValidationFormScreen(),
      ),
      (label: 'User List', color: Colors.blue, screen: const UserListScreen()),
      (
        label: 'Lifecycle Demo',
        color: Colors.orange,
        screen: const LifecycleDemo(),
      ),
      (
        label: 'Settings',
        color: Colors.blueGrey,
        screen: const SettingsScreen(),
      ),
      (label: 'Test Screen', color: Colors.cyan, screen: const TestScreen()),
      (
        label: 'Tasbeeh Screen',
        color: Colors.green,
        screen: const TasbeehDashboard(),
      ),
      (
        label: 'Tasbeeh With Providers',
        color: Colors.lightGreen,
        screen: const TasbeehDashboardWithProviderScreen(),
      ),
      (
        label: 'Smart Home',
        color: Colors.amber.shade800,
        screen: const SmartHomeScreen(),
      ),
      (
        label: 'Builders',
        color: Colors.pink,
        screen: const FlutterBuilderExample(),
      ),
      (
        label: 'API Integration',
        color: Colors.deepOrange,
        screen: const ApiIntegrationScreen(),
      ),
      (
        label: 'Shared Preferences',
        color: Colors.brown,
        screen: const SharedPrefsDemo(),
      ),
      (
        label: 'Get Storage',
        color: Colors.purple,
        screen: const GetStorageDemo(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                for (final item in buttons)
                  FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: item.color,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => _navigate(context, item.screen),
                        child: Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                      .animate(key: UniqueKey())
                      .fadeIn() // uses `Animate.defaultDuration`
                      .scale() // inherits duration from fadeIn
                      .move(
                        delay: 300.ms,
                        duration: 600.ms,
                      ), // runs after the above w/new duration
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => _openFirebaseEvents(context),
                  child: const Text(
                    'Firebase Events',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
