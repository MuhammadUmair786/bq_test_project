import 'package:flutter/material.dart';

/// Lesson 02 — AssetImage vs NetworkImage
class ImagesScreen extends StatelessWidget {
  const ImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('02 · Asset vs Network Images')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Asset image — bundled with the app (pubspec.yaml → assets/)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/banu_qabil.png',
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Text('Asset missing — check pubspec assets/'),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Network image — loaded from a URL at runtime',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://i.pravatar.cc/300?u=flutter',
              height: 180,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return SizedBox(
                  height: 180,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: progress.expectedTotalBytes != null
                          ? progress.cumulativeBytesLoaded /
                              progress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Text('Failed to load network image'),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Tip: Image.asset(...) ≈ AssetImage; Image.network(...) ≈ NetworkImage.',
          ),
        ],
      ),
    );
  }
}
