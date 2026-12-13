import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get_storage/get_storage.dart';

class GetStorageDemo extends StatefulWidget {
  const GetStorageDemo({super.key});

  @override
  State<GetStorageDemo> createState() => _GetStorageDemoState();
}

class _GetStorageDemoState extends State<GetStorageDemo> {
  static const Duration _animFast = Duration(milliseconds: 200);
  static const Duration _animNormal = Duration(milliseconds: 400);

  static const Color _accent = Color(0xFFEA580C);
  static const Color _accentSoftLight = Color(0xFFFFEDD5);
  static const Color _accentSoftDark = Color(0xFF431407);

  final GetStorage box = GetStorage();

  String _savedEmail = '';
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    setState(() {
      _savedEmail = box.read('email') ?? '';
      _isDarkMode = box.read('dark_mode') ?? false;
    });
  }

  void _saveSettings() {
    box.write('email', 'student@banoqabil.com');
    box.write('dark_mode', !_isDarkMode);
    _loadSettings();
    HapticFeedback.lightImpact();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _isDarkMode
            ? const Color(0xFFEA580C)
            : const Color(0xFF0F172A),
        content: Text(
          _isDarkMode ? 'Dark mode saved' : 'Light mode saved',
        ),
      ),
    );
  }

  void _clearData() {
    box.erase();
    _loadSettings();
    HapticFeedback.mediumImpact();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('GetStorage erased'),
      ),
    );
  }

  bool get _hasEmail => _savedEmail.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final Color canvas =
        _isDarkMode ? const Color(0xFF0B1220) : const Color(0xFFF8FAFC);
    final Color surface =
        _isDarkMode ? const Color(0xFF152033) : Colors.white;
    final Color ink =
        _isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final Color muted =
        _isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final Color accentSoft =
        _isDarkMode ? _accentSoftDark : _accentSoftLight;
    final Color border =
        _isDarkMode ? const Color(0xFF243044) : const Color(0xFFE2E8F0);

    return AnimatedContainer(
      duration: _animNormal,
      curve: Curves.easeOutCubic,
      color: canvas,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: ink,
          title: Text(
            'Get Storage',
            style: TextStyle(
              color: ink,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _VaultHeader(
                  isDarkMode: _isDarkMode,
                  ink: ink,
                  muted: muted,
                  surface: surface,
                  border: border,
                  accentSoft: accentSoft,
                )
                    .animate()
                    .fadeIn(duration: _animNormal)
                    .slideY(
                      begin: 0.08,
                      end: 0,
                      duration: _animNormal,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: 24),
                Text(
                  'Reads are sync — no await. Toggle below writes email + theme instantly.',
                  style: TextStyle(
                    color: muted,
                    fontSize: 15,
                    height: 1.45,
                  ),
                ).animate().fadeIn(
                      delay: _animFast,
                      duration: _animNormal,
                    ),
                const SizedBox(height: 20),
                _SettingTile(
                  surface: surface,
                  border: border,
                  ink: ink,
                  muted: muted,
                  accentSoft: accentSoft,
                  icon: Icons.mail_outline_rounded,
                  label: 'Saved email',
                  value: _hasEmail ? _savedEmail : 'Not saved yet',
                  valueMuted: !_hasEmail,
                ).animate().fadeIn(
                      delay: const Duration(milliseconds: 100),
                      duration: _animNormal,
                    ),
                const SizedBox(height: 12),
                _SettingTile(
                  surface: surface,
                  border: border,
                  ink: ink,
                  muted: muted,
                  accentSoft: accentSoft,
                  icon: _isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  label: 'Appearance',
                  value: _isDarkMode ? 'Dark' : 'Light',
                  trailing: Switch.adaptive(
                    value: _isDarkMode,
                    activeThumbColor: Colors.white,
                    activeTrackColor: _accent,
                    onChanged: (_) => _saveSettings(),
                  ),
                ).animate().fadeIn(
                      delay: const Duration(milliseconds: 160),
                      duration: _animNormal,
                    ),
                const SizedBox(height: 28),
                FilledButton.icon(
                  onPressed: _saveSettings,
                  icon: const Icon(Icons.sync_rounded),
                  label: const Text('Toggle & save settings'),
                  style: FilledButton.styleFrom(
                    backgroundColor: _accent,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ).animate().fadeIn(
                      delay: const Duration(milliseconds: 200),
                      duration: _animNormal,
                    ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _clearData,
                  icon: const Icon(Icons.delete_forever_outlined),
                  label: const Text('Erase all data'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFDC2626),
                    side: BorderSide(
                      color: const Color(0xFFDC2626).withValues(alpha: 0.35),
                    ),
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ).animate().fadeIn(
                      delay: const Duration(milliseconds: 240),
                      duration: _animNormal,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VaultHeader extends StatelessWidget {
  const _VaultHeader({
    required this.isDarkMode,
    required this.ink,
    required this.muted,
    required this.surface,
    required this.border,
    required this.accentSoft,
  });

  final bool isDarkMode;
  final Color ink;
  final Color muted;
  final Color surface;
  final Color border;
  final Color accentSoft;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEA580C).withValues(alpha: 0.10),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: accentSoft,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.inventory_2_rounded,
              color: isDarkMode
                  ? const Color(0xFFFB923C)
                  : const Color(0xFFEA580C),
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Local vault',
                  style: TextStyle(
                    color: ink,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Key-value storage that feels like a Map',
                  style: TextStyle(
                    color: muted,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.surface,
    required this.border,
    required this.ink,
    required this.muted,
    required this.accentSoft,
    required this.icon,
    required this.label,
    required this.value,
    this.valueMuted = false,
    this.trailing,
  });

  final Color surface;
  final Color border;
  final Color ink;
  final Color muted;
  final Color accentSoft;
  final IconData icon;
  final String label;
  final String value;
  final bool valueMuted;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accentSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFEA580C),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    color: valueMuted ? muted : ink,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
