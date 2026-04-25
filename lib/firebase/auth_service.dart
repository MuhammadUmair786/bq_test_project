import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  AuthService
//  - Wraps FirebaseAuth and exposes methods + streams to the UI.
//  - Extends ChangeNotifier so Provider rebuilds widgets on auth state change.
// ─────────────────────────────────────────────────────────────────────────────

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ── Current user (null when logged out) ──────────────────────────────────
  User? get currentUser => _auth.currentUser;

  // ── Stream that emits every time auth state changes ──────────────────────
  // Attach this to StreamBuilder in AuthWrapper to auto-navigate.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── Sign up ───────────────────────────────────────────────────────────────
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    // 1. Create account
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 2. Set the display name on the profile
    await credential.user!.updateDisplayName(displayName);

    // 3. Optionally send email verification
    await credential.user!.sendEmailVerification();

    notifyListeners();
    return credential;
  }

  // ── Sign in ───────────────────────────────────────────────────────────────
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    notifyListeners();
    return credential;
  }

  // ── Sign out ──────────────────────────────────────────────────────────────
  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }

  // ── Password reset email ──────────────────────────────────────────────────
  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // ── Update profile ────────────────────────────────────────────────────────
  Future<void> updateProfile({String? displayName, String? photoURL}) async {
    await _auth.currentUser!.updateDisplayName(displayName);
    if (photoURL != null) await _auth.currentUser!.updatePhotoURL(photoURL);
    notifyListeners();
  }

  // ── Re-authenticate (needed before sensitive changes) ────────────────────
  Future<void> reauthenticate(String password) async {
    final credential = EmailAuthProvider.credential(
      email: _auth.currentUser!.email!,
      password: password,
    );
    await _auth.currentUser!.reauthenticateWithCredential(credential);
  }

  // ── Delete account ────────────────────────────────────────────────────────
  Future<void> deleteAccount() async {
    await _auth.currentUser!.delete();
    notifyListeners();
  }
}
