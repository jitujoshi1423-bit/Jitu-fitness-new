import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/fitness_provider.dart'; // अपने प्रोजेक्ट के हिसाब से पाथ चेक करें
import 'screens/settings_screen.dart';
import 'screens/water_tracker_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FitnessProvider>(
      create: (_) => FitnessProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fitness Tracker',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const WaterTrackerScreen(),
        routes: {
          '/settings': (_) => const SettingsScreen(),
          '/water': (_) => const WaterTrackerScreen(),
        },
      ),
    );
  }
}
