import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glow_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _waterCtrl;
  late TextEditingController _calCtrl;

  @override
  void initState() {
    super.initState();
    final p = context.read<FitnessProvider>();
    _nameCtrl = TextEditingController(text: p.userName);
    _waterCtrl = TextEditingController(text: p.waterGoalMl.toString());
    _calCtrl = TextEditingController(text: p.calorieGoal.toString());
  }

  @override
  Widget build(BuildContext context) {
    final p = 'Provider.of<FitnessProvider>(context)'
    final s = p.s;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(s.settings),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.language, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('English')),
                        selected: !p.isHindi,
                        selectedColor: AppColors.emerald,
                        onSelected: (_) => p.updateSettings(hindi: false),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('हिन्दी')),
                        selected: p.isHindi,
                        selectedColor: AppColors.emerald,
                        onSelected: (_) => p.updateSettings(hindi: true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GlowCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.profileName, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(controller: _nameCtrl),
                const SizedBox(height: 14),
                Text(s.waterGoalMl, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(controller: _waterCtrl, keyboardType: TextInputType.number),
                const SizedBox(height: 14),
                Text(s.calorieGoal, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                TextField(controller: _calCtrl, keyboardType: TextInputType.number),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.emerald,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () {
                      p.updateSettings(
                        name: _nameCtrl.text,
                        waterGoal: int.tryParse(_waterCtrl.text),
                        calGoal: int.tryParse(_calCtrl.text),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Settings saved!')),
                      );
                    },
                    child: Text(s.save, style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.danger,
              side: const BorderSide(color: AppColors.danger),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.delete_forever_rounded),
            label: Text(s.clearData),
            onPressed: () => p.clearAllData(),
          ),
        ],
      ),
    );
  }
}
