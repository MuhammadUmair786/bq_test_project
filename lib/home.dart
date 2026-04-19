import 'package:bq_test_project/flutter_builder_example.dart';
import 'package:bq_test_project/life_cycle_demo.dart';
import 'package:bq_test_project/product_gallery_screen.dart';
import 'package:bq_test_project/registration_form.dart';
import 'package:bq_test_project/setting_screen.dart';
import 'package:bq_test_project/test.dart';
import 'package:bq_test_project/user_list_screen.dart';
import 'package:flutter/material.dart';

import 'api_integration/api_inetgration_screen.dart';
import 'local_storage/get_storage.dart';
import 'local_storage/shared_preference.dart';
import 'smart_home_provider/home_screen.dart';
import 'tasbeeh_app/dashboard.dart';
import 'tasbeeh_provider/dashboard.dart';

/// This is very first screen.
/// Okay
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductGallery(),
                    ),
                  );
                },
                child: Text(
                  "Go to Product Gallery",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegistrationForm(),
                    ),
                  );
                },
                child: Text(
                  "Go to Registration Form",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const UserListScreen(),
                    ),
                  );
                },
                child: Text(
                  "Go to User List",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LifecycleDemo(),
                    ),
                  );
                },
                child: Text(
                  "Go to Lifecycle Demo",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsScreen(),
                    ),
                  );
                },
                child: Text(
                  "Settings",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TestScreen()),
                  );
                },
                child: Text(
                  "Test SCreen",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TasbeehDashboard(),
                    ),
                  );
                },
                child: Text(
                  "Tasbeeh SCreen",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TasbeehDashboardWithProviderScreen(),
                    ),
                  );
                },
                child: Text(
                  "Tasbeeh With Providers",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SmartHomeScreen(),
                    ),
                  );
                },
                child: Text(
                  "Smart Home",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FlutterBuilderExample(),
                    ),
                  );
                },
                child: Text(
                  "Builders",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ApiIntegrationScreen(),
                    ),
                  );
                },
                child: Text(
                  "API Integration Example",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SharedPrefsDemo(),
                    ),
                  );
                },
                child: Text(
                  "Shared Preferences Example",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GetStorageDemo(),
                    ),
                  );
                },
                child: Text(
                  "Get Storage Example",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
