import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/fitness_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/water_tracker_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<FitnessProvider>(
      create: (context) {
        return FitnessProvider()..loadData();
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'JITU FITNESS',

        theme: AppTheme.darkTheme,

        home: const SplashScreen(),

        routes: {
          '/settings': (context) => const SettingsScreen(),
          '/water': (context) => const WaterTrackerScreen(),
        },
      ),
    );
  }
}
