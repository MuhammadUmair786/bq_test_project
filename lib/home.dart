import 'package:bq_test_project/01_ui_basics/container_stack_screen.dart';
import 'package:bq_test_project/01_ui_basics/expanded_flexible_screen.dart';
import 'package:bq_test_project/01_ui_basics/layout_alignment_screen.dart';
import 'package:bq_test_project/02_important_widgets/gestures_buttons_screen.dart';
import 'package:bq_test_project/02_important_widgets/images_screen.dart';
import 'package:bq_test_project/02_important_widgets/list_tile_wrap_screen.dart';
import 'package:bq_test_project/03_stateless_stateful/lifecycle_demo_screen.dart';
import 'package:bq_test_project/03_stateless_stateful/settings_setstate_screen.dart';
import 'package:bq_test_project/04_navigation_basics/nav_start_screen.dart';
import 'package:bq_test_project/05_navigation_with_data/product_gallery_screen.dart';
import 'package:bq_test_project/06_forms/registration_form_screen.dart';
import 'package:bq_test_project/06_forms/validation_form_screen.dart';
import 'package:bq_test_project/07_lists/user_list_screen.dart';
import 'package:bq_test_project/08_builders/builders_demo_screen.dart';
import 'package:bq_test_project/09_local_storage/get_storage_demo.dart';
import 'package:bq_test_project/09_local_storage/shared_preferences_demo.dart';
import 'package:bq_test_project/10_setstate_mini_app/tasbeeh_app/tasbeeh_dashboard_screen.dart';
import 'package:bq_test_project/11_provider/smart_home_provider/smart_home_screen.dart';
import 'package:bq_test_project/11_provider/tasbeeh_provider/tasbeeh_dashboard_screen.dart';
import 'package:bq_test_project/12_api_integration/api_integration_screen.dart';
import 'package:bq_test_project/13_firebase/auth_login_firebase_auth.dart';
import 'package:bq_test_project/13_firebase/events_home_firestore_streambuilder.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Home menu — open Flutter lessons in order (01 → 13).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Lessons')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            _section('01 · UI Basics'),
            _lesson(context, 'Layout Alignment', const LayoutAlignmentScreen()),
            _lesson(
              context,
              'Expanded vs Flexible',
              const ExpandedFlexibleScreen(),
            ),
            _lesson(context, 'Container & Stack', const ContainerStackScreen()),

            _section('02 · Important Widgets'),
            _lesson(context, 'ListTile & Wrap', const ListTileWrapScreen()),
            _lesson(context, 'Asset vs Network Images', const ImagesScreen()),
            _lesson(
              context,
              'Gestures & Buttons',
              const GesturesButtonsScreen(),
            ),

            _section('03 · Stateless / Stateful · setState'),
            _lesson(context, 'Settings (setState)', const SettingsSetStateScreen()),
            _lesson(context, 'Lifecycle Demo', const LifecycleDemoScreen()),

            _section('04 · Navigation Basics'),
            _lesson(context, 'Push / Pop (no data)', const NavStartScreen()),

            _section('05 · Navigation with Data'),
            _lesson(
              context,
              'Product Gallery → Detail',
              const ProductGalleryScreen(),
            ),

            _section('06 · Forms'),
            _lesson(context, 'Registration Form', const RegistrationFormScreen()),
            _lesson(context, 'Validation Form', const ValidationFormScreen()),

            _section('07 · Lists'),
            _lesson(context, 'User List', const UserListScreen()),

            _section('08 · Builders'),
            _lesson(context, 'Builder / Future / Stateful', const BuildersDemoScreen()),

            _section('09 · Local Storage'),
            _lesson(context, 'Shared Preferences', const SharedPrefsDemo()),
            _lesson(context, 'Get Storage', const GetStorageDemo()),

            _section('10 · setState Mini App'),
            _lesson(context, 'Tasbeeh (setState)', const TasbeehDashboardScreen()),

            _section('11 · Provider'),
            _lesson(
              context,
              'Tasbeeh with Provider',
              const TasbeehDashboardWithProviderScreen(),
            ),
            _lesson(context, 'Smart Home', const SmartHomeScreen()),

            _section('12 · API Integration'),
            _lesson(context, 'API Integration', const ApiIntegrationScreen()),

            _section('13 · Firebase'),
            _lesson(
              context,
              'Firebase Auth / Events',
              null,
              onPressed: () {
                final user = FirebaseAuth.instance.currentUser;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => user != null
                        ? const EventsHomeFirestoreStreamBuilder()
                        : const AuthLoginFirebaseAuth(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _lesson(
    BuildContext context,
    String label,
    Widget? screen, {
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FilledButton(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          alignment: Alignment.centerLeft,
        ),
        onPressed: onPressed ??
            () {
              if (screen == null) return;
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => screen),
              );
            },
        child: Text(label),
      ),
    );
  }
}
