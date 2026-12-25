import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fitness_provider.dart'; // अपने पाथ के अनुसार बदलें

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fitnessProvider = Provider.of<FitnessProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.fitness_center),
            title: const Text('Fitness Provider'),
            subtitle: Text(fitnessProvider.runtimeType.toString()),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Reminders'),
            subtitle: const Text('Manage hydration & activity alerts'),
          ),
        ],
      ),
    );
  }
}
