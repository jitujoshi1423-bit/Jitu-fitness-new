class WorkoutEntry {
  final String id;
  final String name;
  final int minutes;
  final int calories;
  final DateTime date;

  WorkoutEntry({
    required this.id,
    required this.name,
    required this.minutes,
    required this.calories,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'minutes': minutes,
        'calories': calories,
        'date': date.toIso8601String(),
      };

  factory WorkoutEntry.fromJson(Map<String, dynamic> json) => WorkoutEntry(
        id: json['id'] as String,
        name: json['name'] as String,
        minutes: json['minutes'] as int,
        calories: json['calories'] as int,
        date: DateTime.parse(json['date'] as String),
      );
}

class MealEntry {
  final String id;
  final String name;
  final int calories;
  final int protein;
  final int carbs;
  final String category;
  final DateTime date;

  MealEntry({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'category': category,
        'date': date.toIso8601String(),
      };

  factory MealEntry.fromJson(Map<String, dynamic> json) => MealEntry(
        id: json['id'] as String,
        name: json['name'] as String,
        calories: json['calories'] as int,
        protein: json['protein'] as int,
        carbs: json['carbs'] as int,
        category: json['category'] as String,
        date: DateTime.parse(json['date'] as String),
      );
}

class SleepEntry {
  final double hours;
  final int quality;
  final DateTime date;

  SleepEntry({
    required this.hours,
    required this.quality,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'hours': hours,
        'quality': quality,
        'date': date.toIso8601String(),
      };

  factory SleepEntry.fromJson(Map<String, dynamic> json) => SleepEntry(
        hours: (json['hours'] as num).toDouble(),
        quality: json['quality'] as int,
        date: DateTime.parse(json['date'] as String),
      );
}

class WeightEntry {
  final double weightKg;
  final DateTime date;

  WeightEntry({required this.weightKg, required this.date});

  Map<String, dynamic> toJson() => {
        'weightKg': weightKg,
        'date': date.toIso8601String(),
      };

  factory WeightEntry.fromJson(Map<String, dynamic> json) => WeightEntry(
        weightKg: (json['weightKg'] as num).toDouble(),
        date: DateTime.parse(json['date'] as String),
      );
}
