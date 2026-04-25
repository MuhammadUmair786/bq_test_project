import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  AuthWrapper
//  Listens to FirebaseAuth.authStateChanges() stream.
//  → User logged in  : shows HomeScreen
//  → User logged out : shows LoginScreen
//  No manual navigation needed — the stream drives it automatically.
// ─────────────────────────────────────────────────────────────────────────────

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = context.read<AuthService>();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        // While Firebase checks the auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // User is signed in
        if (snapshot.hasData && snapshot.data != null) {
          return HomeScreen(user: snapshot.data!);
        }

        // User is signed out
        return const LoginScreen();
      },
    );
  }
}
