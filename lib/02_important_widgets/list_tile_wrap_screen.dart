import 'package:flutter/material.dart';

/// Lesson 02 — ListTile + Wrap
class ListTileWrapScreen extends StatelessWidget {
  const ListTileWrapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chips = ['Flutter', 'Dart', 'Widgets', 'State', 'Navigation', 'Forms'];

    return Scaffold(
      appBar: AppBar(title: const Text('02 · ListTile & Wrap')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'ListTile — leading · title · subtitle · trailing',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: const Text('Ali Ahmed'),
            subtitle: const Text('ali@email.com'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ListTile tapped')),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            subtitle: const Text('App preferences'),
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Wrap — chips flow to the next line instead of overflowing',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: chips
                  .map(
                    (label) => Chip(
                      avatar: const Icon(Icons.tag, size: 16),
                      label: Text(label),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
