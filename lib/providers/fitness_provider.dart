import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_strings.dart';
import '../models/fitness_models.dart';

class FitnessProvider extends ChangeNotifier {
  late SharedPreferences _prefs;

  String userName = 'Champion';
  bool isHindi = false;

  int waterMl = 0;
  int waterGoalMl = 3000;
  int calorieGoal = 2200;
  int workoutGoalMin = 45;
  double targetWeightKg = 70.0;

  List<WorkoutEntry> workouts = [];
  List<MealEntry> meals = [];
  List<SleepEntry> sleepLogs = [];
  List<WeightEntry> weightLogs = [];
  List<int> weeklyActivityMinutes = [35, 50, 20, 60, 45, 30, 0];

  AppStrings get s => AppStrings(isHindi);

  Future<void> loadData() async {
    _prefs = await SharedPreferences.getInstance();
    userName = _prefs.getString('userName') ?? 'Champion';
    isHindi = _prefs.getBool('isHindi') ?? false;
    waterMl = _prefs.getInt('waterMl') ?? 1250;
    waterGoalMl = _prefs.getInt('waterGoalMl') ?? 3000;
    calorieGoal = _prefs.getInt('calorieGoal') ?? 2200;
    workoutGoalMin = _prefs.getInt('workoutGoalMin') ?? 45;
    targetWeightKg = _prefs.getDouble('targetWeightKg') ?? 70.0;

    final wJson = _prefs.getStringList('workouts') ?? [];
    workouts = wJson.map((e) => WorkoutEntry.fromJson(jsonDecode(e))).toList();

    final mJson = _prefs.getStringList('meals') ?? [];
    meals = mJson.map((e) => MealEntry.fromJson(jsonDecode(e))).toList();

    final sJson = _prefs.getStringList('sleepLogs') ?? [];
    sleepLogs = sJson.map((e) => SleepEntry.fromJson(jsonDecode(e))).toList();

    final wtJson = _prefs.getStringList('weightLogs') ?? [];
    weightLogs = wtJson.map((e) => WeightEntry.fromJson(jsonDecode(e))).toList();

    if (weightLogs.isEmpty) {
      weightLogs = [
        WeightEntry(weightKg: 74.5, date: DateTime.now().subtract(const Duration(days: 6))),
        WeightEntry(weightKg: 73.8, date: DateTime.now().subtract(const Duration(days: 3))),
        WeightEntry(weightKg: 73.2, date: DateTime.now()),
      ];
    }

    final weekly = _prefs.getStringList('weeklyActivityMinutes');
    if (weekly != null && weekly.length == 7) {
      weeklyActivityMinutes = weekly.map(int.parse).toList();
    }
    _syncTodayWeeklyBar();
    notifyListeners();
  }

  Future<void> _saveAll() async {
    await _prefs.setString('userName', userName);
    await _prefs.setBool('isHindi', isHindi);
    await _prefs.setInt('waterMl', waterMl);
    await _prefs.setInt('waterGoalMl', waterGoalMl);
    await _prefs.setInt('calorieGoal', calorieGoal);
    await _prefs.setInt('workoutGoalMin', workoutGoalMin);
    await _prefs.setDouble('targetWeightKg', targetWeightKg);
    await _prefs.setStringList('workouts', workouts.map((e) => jsonEncode(e.toJson())).toList());
    await _prefs.setStringList('meals', meals.map((e) => jsonEncode(e.toJson())).toList());
    await _prefs.setStringList('sleepLogs', sleepLogs.map((e) => jsonEncode(e.toJson())).toList());
    await _prefs.setStringList('weightLogs', weightLogs.map((e) => jsonEncode(e.toJson())).toList());
    await _prefs.setStringList(
      'weeklyActivityMinutes',
      weeklyActivityMinutes.map((e) => e.toString()).toList(),
    );
  }

  void _syncTodayWeeklyBar() {
    weeklyActivityMinutes[6] = todayWorkoutMinutes;
  }

  int get todayWorkoutMinutes => workouts
      .where((w) => _isToday(w.date))
      .fold(0, (sum, w) => sum + w.minutes);

  int get todayCaloriesBurned => workouts
      .where((w) => _isToday(w.date))
      .fold(0, (sum, w) => sum + w.calories);

  int get todayCaloriesConsumed => meals
      .where((m) => _isToday(m.date))
      .fold(0, (sum, m) => sum + m.calories);

  int get todayProtein => meals
      .where((m) => _isToday(m.date))
      .fold(0, (sum, m) => sum + m.protein);

  int get todayCarbs => meals
      .where((m) => _isToday(m.date))
      .fold(0, (sum, m) => sum + m.carbs);

  double get latestSleepHours =>
      sleepLogs.isNotEmpty ? sleepLogs.last.hours : 0.0;

  int get latestSleepQuality =>
      sleepLogs.isNotEmpty ? sleepLogs.last.quality : 0;

  double get latestWeightKg =>
      weightLogs.isNotEmpty ? weightLogs.last.weightKg : 0.0;

  double get overallDailyProgress {
    final waterP = (waterMl / waterGoalMl).clamp(0.0, 1.0);
    final workP = (todayWorkoutMinutes / workoutGoalMin).clamp(0.0, 1.0);
    final sleepP = (latestSleepHours / 8.0).clamp(0.0, 1.0);
    return (waterP + workP + sleepP) / 3.0;
  }

  bool _isToday(DateTime d) {
    final now = DateTime.now();
    return d.year == now.year && d.month == now.month && d.day == now.day;
  }

  void addWater(int ml) {
    waterMl = (waterMl + ml).clamp(0, 10000);
    _saveAll();
    notifyListeners();
  }

  void resetWater() {
    waterMl = 0;
    _saveAll();
    notifyListeners();
  }

  void addWorkout(String name, int minutes, int calories) {
    workouts.insert(
      0,
      WorkoutEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        minutes: minutes,
        calories: calories,
        date: DateTime.now(),
      ),
    );
    _syncTodayWeeklyBar();
    _saveAll();
    notifyListeners();
  }

  void deleteWorkout(String id) {
    workouts.removeWhere((w) => w.id == id);
    _syncTodayWeeklyBar();
    _saveAll();
    notifyListeners();
  }

  void addMeal(String name, int calories, int protein, int carbs, String category) {
    meals.insert(
      0,
      MealEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        calories: calories,
        protein: protein,
        carbs: carbs,
        category: category,
        date: DateTime.now(),
      ),
    );
    _saveAll();
    notifyListeners();
  }

  void deleteMeal(String id) {
    meals.removeWhere((m) => m.id == id);
    _saveAll();
    notifyListeners();
  }

  void logSleep(double hours, int quality) {
    sleepLogs.add(SleepEntry(hours: hours, quality: quality, date: DateTime.now()));
    _saveAll();
    notifyListeners();
  }

  void logWeight(double weightKg) {
    weightLogs.add(WeightEntry(weightKg: weightKg, date: DateTime.now()));
    _saveAll();
    notifyListeners();
  }

  void updateSettings({
    String? name,
    bool? hindi,
    int? waterGoal,
    int? calGoal,
    double? targetWeight,
  }) {
    if (name != null && name.trim().isNotEmpty) userName = name.trim();
    if (hindi != null) isHindi = hindi;
    if (waterGoal != null && waterGoal >= 500) waterGoalMl = waterGoal;
    if (calGoal != null && calGoal >= 1000) calorieGoal = calGoal;
    if (targetWeight != null && targetWeight >= 30) targetWeightKg = targetWeight;
    _saveAll();
    notifyListeners();
  }

  Future<void> clearAllData() async {
    await _prefs.clear();
    waterMl = 0;
    workouts.clear();
    meals.clear();
    sleepLogs.clear();
    weightLogs = [WeightEntry(weightKg: 70.0, date: DateTime.now())];
    weeklyActivityMinutes = [0, 0, 0, 0, 0, 0, 0];
    notifyListeners();
  }
}
