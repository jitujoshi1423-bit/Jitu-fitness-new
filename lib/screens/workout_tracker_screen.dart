import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glow_card.dart';

class WorkoutTrackerScreen extends StatelessWidget {
  const WorkoutTrackerScreen({super.key});

  void _showAddWorkoutDialog(BuildContext context) {
    final p = context.read<FitnessProvider>();
    final s = p.s;
    final nameCtrl = TextEditingController();
    final minCtrl = TextEditingController(text: '30');
    final calCtrl = TextEditingController(text: '250');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(s.addWorkoutTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(hintText: s.workoutName)),
            const SizedBox(height: 10),
            TextField(
              controller: minCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: s.durationMin),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: calCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: s.caloriesBurned),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.emerald, foregroundColor: Colors.black),
            onPressed: () {
              final name = nameCtrl.text.trim().isEmpty ? 'Workout' : nameCtrl.text.trim();
              final mins = int.tryParse(minCtrl.text) ?? 30;
              final cals = int.tryParse(calCtrl.text) ?? 200;
              p.addWorkout(name, mins, cals);
              Navigator.pop(context);
            },
            child: Text(s.save),
          ),
        ],
      ),
    );
  }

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(s.workoutTracker, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
                FloatingActionButton.small(
                  backgroundColor: AppColors.emerald,
                  foregroundColor: Colors.black,
                  onPressed: () => _showAddWorkoutDialog(context),
                  child: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GlowCard(
              glowColor: AppColors.emerald,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _Stat(label: 'Minutes', value: '${p.todayWorkoutMinutes}'),
                  _Stat(label: 'Burned', value: '${p.todayCaloriesBurned} kcal'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: p.workouts.isEmpty
                  ? Center(child: Text(s.noWorkouts, style: const TextStyle(color: AppColors.textMuted)))
                  : ListView.separated(
                      itemCount: p.workouts.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final w = p.workouts[i];
                        return GlowCard(
                          child: Row(
                            children: [
                              const Icon(Icons.fitness_center_rounded, color: AppColors.neonGreen),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(w.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                    Text('${w.minutes} min • ${w.calories} kcal',
                                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: AppColors.textMuted, size: 20),
                                onPressed: () => p.deleteWorkout(w.id),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.neonGreen)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
