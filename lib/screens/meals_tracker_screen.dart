import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glow_card.dart';

class MealsTrackerScreen extends StatelessWidget {
  const MealsTrackerScreen({super.key});

  void _showAddMealDialog(BuildContext context) {
    final p = context.read<FitnessProvider>();
    final s = p.s;
    final nameCtrl = TextEditingController();
    final calCtrl = TextEditingController(text: '350');
    final proCtrl = TextEditingController(text: '20');
    final carbCtrl = TextEditingController(text: '40');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(s.addMealTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(hintText: s.mealName)),
            const SizedBox(height: 10),
            TextField(controller: calCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: s.calories)),
            const SizedBox(height: 10),
            TextField(controller: proCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: s.protein)),
            const SizedBox(height: 10),
            TextField(controller: carbCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: s.carbs)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.calorieAmber, foregroundColor: Colors.black),
            onPressed: () {
              p.addMeal(
                nameCtrl.text.trim().isEmpty ? 'Meal' : nameCtrl.text.trim(),
                int.tryParse(calCtrl.text) ?? 300,
                int.tryParse(proCtrl.text) ?? 15,
                int.tryParse(carbCtrl.text) ?? 35,
                'Meal',
              );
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
                Text(s.mealsTracker, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
                FloatingActionButton.small(
                  backgroundColor: AppColors.calorieAmber,
                  foregroundColor: Colors.black,
                  onPressed: () => _showAddMealDialog(context),
                  child: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GlowCard(
              glowColor: AppColors.calorieAmber,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text('${p.todayCaloriesConsumed} kcal', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.calorieAmber)),
                  Text('P: ${p.todayProtein}g', style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text('C: ${p.todayCarbs}g', style: const TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: p.meals.isEmpty
                  ? Center(child: Text(s.noMeals, style: const TextStyle(color: AppColors.textMuted)))
                  : ListView.separated(
                      itemCount: p.meals.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final m = p.meals[i];
                        return GlowCard(
                          child: Row(
                            children: [
                              const Icon(Icons.restaurant_rounded, color: AppColors.calorieAmber),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(m.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                                    Text('${m.calories} kcal • P ${m.protein}g • C ${m.carbs}g',
                                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: AppColors.textMuted, size: 20),
                                onPressed: () => p.deleteMeal(m.id),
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
