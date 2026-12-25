import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_ring.dart';
import '../widgets/glow_card.dart';
import '../widgets/weekly_bar_chart.dart';
import 'settings_screen.dart';
import 'water_tracker_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<FitnessProvider>();
    final s = p.s;
    final todayStr = DateFormat('EEEE, d MMM yyyy').format(DateTime.now());
    final overallPct = (p.overallDailyProgress * 100).round();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${s.greeting}, ${p.userName} 👋',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 2),
                    Text(todayStr, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.settings_rounded, color: AppColors.neonGreen, size: 22),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            GlowCard(
              glowColor: AppColors.emerald,
              child: Row(
                children: [
                  AnimatedRing(
                    progress: p.overallDailyProgress,
                    size: 92,
                    strokeWidth: 9,
                    color: AppColors.neonGreen,
                    center: Text(
                      '$overallPct%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.dailyProgress,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${p.todayCaloriesBurned} kcal burned • ${p.todayWorkoutMinutes} min active',
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: p.overallDailyProgress,
                            minHeight: 6,
                            backgroundColor: Colors.white10,
                            color: AppColors.neonGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: GlowCard(
                    glowColor: AppColors.waterCyan,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WaterTrackerScreen()),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(s.water, style: const TextStyle(fontWeight: FontWeight.w600)),
                            const Icon(Icons.water_drop_rounded, color: AppColors.waterCyan, size: 20),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: AnimatedRing(
                            progress: p.waterMl / p.waterGoalMl,
                            size: 74,
                            strokeWidth: 7,
                            color: AppColors.waterCyan,
                            center: Text(
                              '${(p.waterMl / 1000).toStringAsFixed(1)}L',
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            'Goal ${(p.waterGoalMl / 1000).toStringAsFixed(1)}L',
                            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GlowCard(
                    glowColor: AppColors.calorieAmber,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(s.calories, style: const TextStyle(fontWeight: FontWeight.w600)),
                            const Icon(Icons.local_fire_department_rounded, color: AppColors.calorieAmber, size: 20),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '${p.todayCaloriesConsumed}',
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '/ ${p.calorieGoal} kcal',
                          style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'P: ${p.todayProtein}g  •  C: ${p.todayCarbs}g',
                          style: const TextStyle(fontSize: 11, color: AppColors.calorieAmber, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            GlowCard(
              glowColor: AppColors.sleepViolet,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.sleepViolet.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.bedtime_rounded, color: AppColors.sleepViolet, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.sleep, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text(
                          '${p.latestSleepHours.toStringAsFixed(1)} hrs  •  Quality ${p.latestSleepQuality}/5',
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${p.latestWeightKg.toStringAsFixed(1)} kg',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.neonGreen,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(s.quickActions, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => p.addWater(250),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(s.addWater),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.waterCyan.withOpacity(0.16),
                      foregroundColor: AppColors.waterCyan,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WaterTrackerScreen()),
                    ),
                    icon: const Icon(Icons.water_drop_outlined, size: 18),
                    label: Text(s.waterTracker),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.emerald.withOpacity(0.18),
                      foregroundColor: AppColors.neonGreen,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GlowCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.weeklyActivity, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  WeeklyBarChart(minutes: p.weeklyActivityMinutes),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
