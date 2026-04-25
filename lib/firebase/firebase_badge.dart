import 'package:flutter/material.dart';

/// Small orange badge labeling the Firebase feature being demonstrated.
class FirebaseBadge extends StatelessWidget {
  final String label;
  const FirebaseBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFF6D00).withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_fire_department, color: Color(0xFFFF6D00), size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: Color(0xFFBF360C),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
