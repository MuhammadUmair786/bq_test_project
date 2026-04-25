import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_service.dart';
import 'firebase_badge.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  ProfileScreen
//  Shows: user object fields, update display name, change password,
//         send verification email, sign out, delete account
// ─────────────────────────────────────────────────────────────────────────────

class ProfileScreen extends StatefulWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl.text = widget.user.displayName ?? '';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _updateName() async {
    setState(() => _saving = true);
    try {
      await context
          .read<AuthService>()
          .updateProfile(displayName: _nameCtrl.text.trim());
      _showSnack('Display name updated');
    } finally {
      setState(() => _saving = false);
    }
  }

  Future<void> _sendVerification() async {
    await widget.user.sendEmailVerification();
    _showSnack('Verification email sent to ${widget.user.email}');
  }

  Future<void> _signOut() async {
    await context.read<AuthService>().signOut();
  }

  Future<void> _deleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text(
            'This action is permanent and cannot be undone. All your data will be lost.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete account'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    // NOTE: You may need to re-authenticate first for this to work.
    await context.read<AuthService>().deleteAccount();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final user = widget.user;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const FirebaseBadge(label: 'firebase_auth · User object'),
        const SizedBox(height: 16),

        // ── User info card ─────────────────────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: cs.primaryContainer,
                      backgroundImage: user.photoURL != null
                          ? NetworkImage(user.photoURL!)
                          : null,
                      child: user.photoURL == null
                          ? Text(
                              (user.displayName ?? user.email ?? '?')[0]
                                  .toUpperCase(),
                              style: TextStyle(
                                  fontSize: 22,
                                  color: cs.onPrimaryContainer,
                                  fontWeight: FontWeight.w600))
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.displayName ?? 'No display name',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 16)),
                          Text(user.email ?? '-',
                              style: TextStyle(
                                  color: cs.onSurfaceVariant, fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                _InfoRow('uid', user.uid),
                _InfoRow('email', user.email ?? '-'),
                _InfoRow('displayName', user.displayName ?? 'null'),
                _InfoRow('photoURL', user.photoURL ?? 'null'),
                _InfoRow('emailVerified', user.emailVerified.toString()),
                _InfoRow(
                    'provider',
                    user.providerData.isNotEmpty
                        ? user.providerData.first.providerId
                        : '-'),
                _InfoRow('creationTime',
                    user.metadata.creationTime?.toLocal().toString() ?? '-'),
                _InfoRow('lastSignIn',
                    user.metadata.lastSignInTime?.toLocal().toString() ?? '-'),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ── Update profile card ────────────────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Update profile',
                    style:
                        TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Display name',
                      prefixIcon: Icon(Icons.person_outline)),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _saving ? null : _updateName,
                    child: Text(_saving ? 'Saving…' : 'updateProfile()'),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ── Actions ────────────────────────────────────────────────────────
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.mark_email_read_outlined),
                title: const Text('sendEmailVerification()'),
                subtitle: Text(user.emailVerified
                    ? 'Already verified'
                    : 'Email not yet verified'),
                trailing: const Icon(Icons.chevron_right),
                enabled: !user.emailVerified,
                onTap: _sendVerification,
              ),
              const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.lock_reset_outlined),
                title: const Text('sendPasswordResetEmail()'),
                subtitle: const Text('Sends reset link to your email'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await context
                      .read<AuthService>()
                      .sendPasswordReset(user.email!);
                  _showSnack('Reset email sent');
                },
              ),
              const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.logout_outlined),
                title: const Text('signOut()'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _signOut,
              ),
              const Divider(height: 0),
              ListTile(
                leading: Icon(Icons.delete_forever_outlined, color: cs.error),
                title: Text('deleteUser()', style: TextStyle(color: cs.error)),
                subtitle: const Text('Permanently delete account'),
                trailing: const Icon(Icons.chevron_right),
                onTap: _deleteAccount,
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // ── onAuthStateChanged concept ─────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            '// AuthWrapper listens to this stream:\n'
            'FirebaseAuth.instance.authStateChanges()\n'
            '\n'
            '// Fires on: sign in, sign out, token refresh\n'
            '// Returns: User? (null = signed out)\n'
            '\n'
            '// Current user (sync, may be null):\n'
            'FirebaseAuth.instance.currentUser',
            style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: Colors.black87,
                height: 1.6),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String keyy;
  final String value;
  const _InfoRow(this.keyy, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(keyy,
                style: const TextStyle(
                    fontFamily: 'monospace', fontSize: 12, color: Colors.grey)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
