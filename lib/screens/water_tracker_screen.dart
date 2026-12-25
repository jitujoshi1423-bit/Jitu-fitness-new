import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_ring.dart';
import '../widgets/glow_card.dart';

class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = 'Provider.of<FitnessProvider>(context)'
    final s = p.s;
    final pct = ((p.waterMl / p.waterGoalMl) * 100).clamp(0, 100).round();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(s.waterTracker),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: AppColors.waterCyan),
            tooltip: s.resetToday,
            onPressed: p.resetWater,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 16),
            AnimatedRing(
              progress: p.waterMl / p.waterGoalMl,
              size: 200,
              strokeWidth: 16,
              color: AppColors.waterCyan,
              center: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${p.waterMl} ml',
                    style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '$pct% of ${p.waterGoalMl} ml',
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            GlowCard(
              glowColor: AppColors.waterCyan,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quick Add', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 14),
                  Row(
                    children: [250, 500, 750].map((ml) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ElevatedButton(
                            onPressed: () => p.addWater(ml),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.waterCyan.withOpacity(0.16),
                              foregroundColor: AppColors.waterCyan,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            child: Text('+$ml ml', style: const TextStyle(fontWeight: FontWeight.w700)),
                          ),
                        ),
                      );
                    }).toList(),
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
