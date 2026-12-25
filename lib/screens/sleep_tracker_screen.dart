import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glow_card.dart';

class SleepTrackerScreen extends StatefulWidget {
  const SleepTrackerScreen({super.key});

  @override
  State<SleepTrackerScreen> createState() => _SleepTrackerScreenState();
}

class _SleepTrackerScreenState extends State<SleepTrackerScreen> {
  double _hours = 7.5;
  int _quality = 4;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<FitnessProvider>();
    final s = p.s;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.sleepTracker, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
            const SizedBox(height: 18),
            GlowCard(
              glowColor: AppColors.sleepViolet,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(s.hoursSlept, style: const TextStyle(fontWeight: FontWeight.w600)),
                      Text(
                        '${_hours.toStringAsFixed(1)} hrs',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.sleepViolet),
                      ),
                    ],
                  ),
                  Slider(
                    value: _hours,
                    min: 1,
                    max: 12,
                    divisions: 22,
                    activeColor: AppColors.sleepViolet,
                    onChanged: (v) => setState(() => _hours = v),
                  ),
                  const SizedBox(height: 8),
                  Text(s.sleepQuality, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(5, (i) {
                      final star = i + 1;
                      return IconButton(
                        icon: Icon(
                          Icons.star_rounded,
                          size: 32,
                          color: star <= _quality ? AppColors.sleepViolet : AppColors.textMuted,
                        ),
                        onPressed: () => setState(() => _quality = star),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.sleepViolet,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        p.logSleep(_hours, _quality);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sleep log saved!')),
                        );
                      },
                      child: Text(s.saveSleep, style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlowCard(
              child: Row(
                children: [
                  const Icon(Icons.bedtime_rounded, color: AppColors.sleepViolet),
                  const SizedBox(width: 12),
                  Text(
                    'Last logged: ${p.latestSleepHours.toStringAsFixed(1)} hrs (${p.latestSleepQuality}/5)',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
