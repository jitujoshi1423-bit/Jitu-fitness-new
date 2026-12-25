import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fitness_provider.dart'; // अपने पाथ के अनुसार बदलें
import 'settings_screen.dart';

class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fitnessProvider = Provider.of<FitnessProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.water_drop, size: 64),
            const SizedBox(height: 16),
            Text(
              'Provider connected: ${fitnessProvider.runtimeType}',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                // अपने FitnessProvider के मेथड से जोड़ें, जैसे:
                // Provider.of<FitnessProvider>(context, listen: false).addWater(250);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Water'),
            ),
          ],
        ),
      ),
    );
  }
}
