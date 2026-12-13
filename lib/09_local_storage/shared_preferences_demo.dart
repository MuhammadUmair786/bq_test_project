import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsDemo extends StatefulWidget {
  const SharedPrefsDemo({super.key});

  @override
  State<SharedPrefsDemo> createState() => _SharedPrefsDemoState();
}

class _SharedPrefsDemoState extends State<SharedPrefsDemo> {
  static const Duration _animFast = Duration(milliseconds: 200);
  static const Duration _animNormal = Duration(milliseconds: 400);

  static const Color _ink = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _canvas = Color(0xFFF1F5F9);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _accent = Color(0xFF0F766E);

  final TextEditingController _nameController = TextEditingController();
  String _savedName = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _savedName = prefs.getString('user_name') ?? '';
      _isLoading = false;
    });
  }

  Future<void> _saveName() async {
    final String trimmed = _nameController.text.trim();
    if (trimmed.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: _ink,
          content: const Text('Enter a name before saving'),
        ),
      );
      return;
    }

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', trimmed);

    await _loadName();
    _nameController.clear();

    if (!mounted) return;
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _accent,
        content: const Text('Saved to SharedPreferences'),
      ),
    );
  }

  Future<void> _clearName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_name');
    await _loadName();
    if (!mounted) return;
    HapticFeedback.selectionClick();
  }

  bool get _hasSavedName => _savedName.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _canvas,
      appBar: AppBar(
        backgroundColor: _canvas,
        elevation: 0,
        foregroundColor: _ink,
        title: const Text(
          'Shared Preferences',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: -0.3),
        ),
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: _accent))
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _StoredValueHero(
                      savedName: _savedName,
                      hasValue: _hasSavedName,
                      onClear: _hasSavedName ? _clearName : null,
                    )
                        .animate()
                        .fadeIn(duration: _animNormal)
                        .slideY(
                          begin: 0.08,
                          end: 0,
                          duration: _animNormal,
                          curve: Curves.easeOutCubic,
                        ),
                    const SizedBox(height: 28),
                    Text(
                      'Write a name, save it, then restart the app — '
                      'it should still be here.',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 15,
                        height: 1.45,
                      ),
                    ).animate().fadeIn(
                          delay: _animFast,
                          duration: _animNormal,
                        ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _nameController,
                      textInputAction: TextInputAction.done,
                      textCapitalization: TextCapitalization.words,
                      onSubmitted: (_) => _saveName(),
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: _surface,
                        labelText: 'Your name',
                        hintText: 'e.g. Ayesha',
                        prefixIcon: const Icon(
                          Icons.badge_outlined,
                          color: _accent,
                        ),
                        labelStyle: const TextStyle(color: _muted),
                        hintStyle: TextStyle(
                          color: _muted.withValues(alpha: 0.7),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: _ink.withValues(alpha: 0.08),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: _accent,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ).animate().fadeIn(
                          delay: const Duration(milliseconds: 120),
                          duration: _animNormal,
                        ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _saveName,
                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Save to device',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ).animate().fadeIn(
                          delay: const Duration(milliseconds: 180),
                          duration: _animNormal,
                        ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _StoredValueHero extends StatelessWidget {
  const _StoredValueHero({
    required this.savedName,
    required this.hasValue,
    this.onClear,
  });

  final String savedName;
  final bool hasValue;
  final VoidCallback? onClear;

  static const Color _ink = Color(0xFF0F172A);
  static const Color _muted = Color(0xFF64748B);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _accent = Color(0xFF0F766E);
  static const Color _accentSoft = Color(0xFFCCFBF1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _ink.withValues(alpha: 0.06)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F766E).withValues(alpha: 0.08),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _accentSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  hasValue ? Icons.sd_storage_rounded : Icons.inbox_outlined,
                  color: _accent,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hasValue ? 'On this device' : 'Nothing stored yet',
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasValue ? 'user_name' : 'key waiting',
                      style: TextStyle(
                        color: _ink.withValues(alpha: 0.45),
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
              if (onClear != null)
                IconButton(
                  onPressed: onClear,
                  tooltip: 'Clear saved name',
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: const Color(0xFFB91C1C),
                ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            hasValue ? savedName : '—',
            style: TextStyle(
              color: hasValue ? _ink : _muted.withValues(alpha: 0.5),
              fontSize: 34,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.2,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hasValue
                ? 'Survives app restarts via SharedPreferences'
                : 'Save a name below to persist it locally',
            style: const TextStyle(
              color: _muted,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
