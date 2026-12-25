class AppStrings {
  final bool isHindi;
  const AppStrings(this.isHindi);

  String get appName => 'JITU FITNESS';
  String get tagline => isHindi ? 'अपना सर्वश्रेष्ठ रूप बनाएं' : 'BUILD YOUR BEST SELF';

  String get greeting => isHindi ? 'नमस्ते' : 'Good Day';
  String get navHome => isHindi ? 'होम' : 'Home';
  String get navWorkout => isHindi ? 'वर्कआउट' : 'Workout';
  String get navMeals => isHindi ? 'भोजन' : 'Meals';
  String get navSleep => isHindi ? 'नींद' : 'Sleep';
  String get navWeight => isHindi ? 'वजन' : 'Weight';

  String get dailyProgress => isHindi ? 'दैनिक प्रगति' : 'Daily Progress';
  String get water => isHindi ? 'पानी' : 'Water';
  String get workout => isHindi ? 'वर्कआउट' : 'Workout';
  String get calories => isHindi ? 'कैलोरी' : 'Calories';
  String get sleep => isHindi ? 'नींद' : 'Sleep';
  String get weight => isHindi ? 'वजन' : 'Weight';
  String get weeklyActivity => isHindi ? 'साप्ताहिक गतिविधि' : 'Weekly Activity';
  String get quickActions => isHindi ? 'त्वरित कार्य' : 'Quick Actions';
  String get addWater => isHindi ? '+250 मि.ली.' : '+250 ml';
  String get logWorkout => isHindi ? 'वर्कआउट जोड़ें' : 'Log Workout';
  String get logMeal => isHindi ? 'भोजन जोड़ें' : 'Log Meal';
  String get logSleep => isHindi ? 'नींद जोड़ें' : 'Log Sleep';

  String get waterTracker => isHindi ? 'पानी ट्रैकर' : 'Water Tracker';
  String get dailyGoal => isHindi ? 'दैनिक लक्ष्य' : 'Daily Goal';
  String get resetToday => isHindi ? 'आज रीसेट करें' : 'Reset Today';
  String get workoutTracker => isHindi ? 'वर्कआउट ट्रैकर' : 'Workout Tracker';
  String get addWorkoutTitle => isHindi ? 'नया वर्कआउट जोड़ें' : 'Add New Workout';
  String get workoutName => isHindi ? 'वर्कआउट का नाम' : 'Workout Name';
  String get durationMin => isHindi ? 'अवधि (मिनट)' : 'Duration (min)';
  String get caloriesBurned => isHindi ? 'कैलोरी बर्न' : 'Calories Burned';
  String get noWorkouts => isHindi
      ? 'आज कोई वर्कआउट दर्ज नहीं है। शुरुआत करें!'
      : 'No workouts logged yet. Start crushing it!';

  String get mealsTracker => isHindi ? 'भोजन ट्रैकर' : 'Meals Tracker';
  String get addMealTitle => isHindi ? 'भोजन जोड़ें' : 'Add Meal';
  String get mealName => isHindi ? 'भोजन का नाम' : 'Meal Name';
  String get protein => isHindi ? 'प्रोटीन (g)' : 'Protein (g)';
  String get carbs => isHindi ? 'कार्ब्स (g)' : 'Carbs (g)';
  String get noMeals => isHindi
      ? 'आज कोई भोजन दर्ज नहीं है।'
      : 'No meals logged today yet.';

  String get sleepTracker => isHindi ? 'नींद ट्रैकर' : 'Sleep Tracker';
  String get hoursSlept => isHindi ? 'नींद के घंटे' : 'Hours Slept';
  String get sleepQuality => isHindi ? 'नींद की गुणवत्ता' : 'Sleep Quality';
  String get saveSleep => isHindi ? 'नींद सेव करें' : 'Save Sleep Log';

  String get weightTracker => isHindi ? 'वजन ट्रैकर' : 'Weight Tracker';
  String get currentWeight => isHindi ? 'वर्तमान वजन' : 'Current Weight';
  String get targetWeight => isHindi ? 'लक्ष्य वजन' : 'Target Weight';
  String get logWeight => isHindi ? 'वजन अपडेट करें' : 'Update Weight';

  String get settings => isHindi ? 'सेटिंग्स' : 'Settings';
  String get profileName => isHindi ? 'आपका नाम' : 'Your Name';
  String get language => isHindi ? 'भाषा (Language)' : 'Language';
  String get waterGoalMl => isHindi ? 'पानी का लक्ष्य (ml)' : 'Water Goal (ml)';
  String get calorieGoal => isHindi ? 'कैलोरी लक्ष्य' : 'Calorie Goal';
  String get save => isHindi ? 'सेव करें' : 'Save';
  String get cancel => isHindi ? 'रद्द करें' : 'Cancel';
  String get clearData => isHindi ? 'सारा डेटा मिटाएं' : 'Reset All Data';
}
