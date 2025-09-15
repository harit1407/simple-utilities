import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Remove Ads'),
            subtitle: const Text('One-time purchase (coming in v1.1)'),
            trailing: const Icon(Icons.lock),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Remove Ads coming in v1.1')),
              );
            },
          ),
        ],
      ),
    );
  }
}
