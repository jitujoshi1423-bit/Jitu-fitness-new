import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JituFitnessApp());
}

class JituFitnessApp extends StatelessWidget {
  const JituFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JITU FITNESS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  bool hindi = true;
  int water = 0;
  int workouts = 0;
  int sleep = 8;
  String meals = '';
  final weightController = TextEditingController();
  List<double> weights = [];
  final pinController = TextEditingController();

  String tr(String en, String hi) => hindi ? hi : en;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      water = p.getInt('water') ?? 0;
      workouts = p.getInt('workouts') ?? 0;
      sleep = p.getInt('sleep') ?? 8;
      meals = p.getString('meals') ?? '';
      weights = (p.getStringList('weights') ?? [])
          .map((e) => double.tryParse(e) ?? 0)
          .where((e) => e > 0)
          .toList();
    });
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('water', water);
    await p.setInt('workouts', workouts);
    await p.setInt('sleep', sleep);
    await p.setString('meals', meals);
    await p.setStringList('weights', weights.map((e) => e.toString()).toList());
  }

  @override
  void dispose() {
    weightController.dispose();
    pinController.dispose();
    super.dispose();
  }

  Widget _card({required String title, required Widget child, IconData? icon}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (icon != null) ...[Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 8)],
            Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
          ]),
          const SizedBox(height: 12),
          child,
        ]),
      ),
    );
  }

  Widget _home() => ListView(padding: const EdgeInsets.all(16), children: [
    Text(tr('Welcome to JITU FITNESS', 'JITU FITNESS में आपका स्वागत है'),
      style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    Text(tr('Small steps, healthy habits.', 'छोटे कदम, अच्छी सेहत।'),
      style: TextStyle(color: Colors.grey.shade700)),
    const SizedBox(height: 18),
    _card(title: tr('Today at a glance', 'आज की जानकारी'), icon: Icons.today,
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _stat(Icons.water_drop, '$water', tr('Glasses', 'गिलास')),
        _stat(Icons.fitness_center, '$workouts', tr('Workouts', 'वर्कआउट')),
        _stat(Icons.bedtime, '$sleep h', tr('Sleep', 'नींद')),
      ])),
    _card(title: tr('Quick tip', 'आज की सलाह'), icon: Icons.lightbulb_outline,
      child: Text(tr('Stay consistent, drink water, move regularly and get enough rest.',
        'नियमित रहें, पानी पिएँ, रोज़ थोड़ा चलें-फिरें और पर्याप्त आराम करें।'))),
  ]);

  Widget _stat(IconData icon, String value, String label) => Column(children: [
    Icon(icon, size: 26, color: Theme.of(context).colorScheme.primary),
    const SizedBox(height: 5),
    Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
    Text(label, style: const TextStyle(fontSize: 12)),
  ]);

  Widget _water() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Water tracker', 'पानी ट्रैकर'), icon: Icons.water_drop,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Glasses recorded today: $water', 'आज दर्ज गिलास: $water')),
        const SizedBox(height: 12),
        Wrap(spacing: 10, children: [
          FilledButton.icon(onPressed: () { setState(() => water++); _save(); },
            icon: const Icon(Icons.add), label: Text(tr('Add a glass', 'एक गिलास जोड़ें'))),
          OutlinedButton(onPressed: water == 0 ? null : () { setState(() => water--); _save(); },
            child: Text(tr('Undo', 'कम करें'))),
          TextButton(onPressed: () { setState(() => water = 0); _save(); },
            child: Text(tr('Reset today', 'आज रीसेट करें'))),
        ]),
      ])),
    _card(title: tr('Reminder note', 'याद रखने की बात'),
      child: Text(tr('Take regular water breaks. Your needs depend on activity, weather and health.',
        'समय-समय पर पानी पीना याद रखें। पानी की ज़रूरत गतिविधि, मौसम और स्वास्थ्य पर निर्भर करती है।'))),
  ]);

  Widget _workout() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Workout tracker', 'वर्कआउट ट्रैकर'), icon: Icons.fitness_center,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Sessions completed today: $workouts', 'आज पूरे किए वर्कआउट: $workouts')),
        const SizedBox(height: 12),
        FilledButton.icon(onPressed: () { setState(() => workouts++); _save(); },
          icon: const Icon(Icons.check), label: Text(tr('Mark session complete', 'सेशन पूरा हुआ'))),
        TextButton(onPressed: workouts == 0 ? null : () { setState(() => workouts--); _save(); },
          child: Text(tr('Undo last', 'आखिरी हटाएँ'))),
      ])),
    _card(title: tr('Safety', 'सुरक्षा'), child: Text(tr(
      'Choose activity that feels comfortable. Stop if you feel unwell and ask a trusted adult or health professional for guidance.',
      'ऐसी गतिविधि चुनें जिसमें आराम महसूस हो। तबीयत ठीक न लगे तो रुकें और किसी भरोसेमंद बड़े या स्वास्थ्य विशेषज्ञ से सलाह लें।'))),
  ]);

  Widget _meals() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Meal notes', 'खाने का रिकॉर्ड'), icon: Icons.restaurant,
      child: Column(children: [
        TextField(maxLines: 5, decoration: InputDecoration(
          hintText: tr('Write what you ate today...', 'आज आपने क्या खाया, लिखें...'),
          border: const OutlineInputBorder()),
          onChanged: (v) { meals = v; _save(); }),
        const SizedBox(height: 8),
        Align(alignment: Alignment.centerRight, child: TextButton.icon(
          onPressed: () { setState(() => meals = ''); _save(); },
          icon: const Icon(Icons.delete_outline), label: Text(tr('Clear notes', 'नोट हटाएँ')))),
      ])),
    _card(title: tr('Balanced habits', 'संतुलित आदतें'), child: Text(tr(
      'Try to include a variety of foods. Avoid skipping meals or following restrictive diets.',
      'अलग-अलग तरह के पौष्टिक भोजन शामिल करें। खाना छोड़ने या बहुत सख्त डाइट से बचें।'))),
  ]);

  Widget _sleep() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Sleep tracker', 'नींद ट्रैकर'), icon: Icons.bedtime,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Hours recorded: $sleep', 'दर्ज घंटे: $sleep')),
        Slider(value: sleep.toDouble(), min: 0, max: 14, divisions: 14,
          label: '$sleep', onChanged: (v) { setState(() => sleep = v.round()); _save(); }),
        Text(tr('Record your sleep duration as a simple daily note.',
          'अपनी नींद का समय रोज़ एक साधारण रिकॉर्ड के रूप में लिखें।')),
      ])),
  ]);

  Widget _weight() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Weight log (optional)', 'वज़न रिकॉर्ड (वैकल्पिक)'), icon: Icons.show_chart,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(tr('Use this only if tracking is appropriate for you. Health is more than a number.',
          'इसे तभी इस्तेमाल करें जब यह आपके लिए उचित हो। स्वास्थ्य केवल एक नंबर नहीं है।')),
        const SizedBox(height: 12),
        TextField(controller: weightController, keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: tr('Enter a value', 'मान दर्ज करें'), border: const OutlineInputBorder())),
        const SizedBox(height: 8),
        FilledButton(onPressed: () {
          final v = double.tryParse(weightController.text.trim());
          if (v == null || v <= 0) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr('Enter a valid number', 'सही संख्या लिखें'))));
            return;
          }
          setState(() { weights.add(v); if (weights.length > 7) weights.removeAt(0); });
          weightController.clear(); _save();
        }, child: Text(tr('Save entry', 'सेव करें'))),
        const SizedBox(height: 10),
        if (weights.isEmpty) Text(tr('No entries yet.', 'अभी कोई रिकॉर्ड नहीं है।')),
        ...weights.reversed.map((v) => ListTile(dense: true, leading: const Icon(Icons.circle, size: 9), title: Text(v.toString()), subtitle: Text(tr('Recent entry', 'हाल का रिकॉर्ड')))),
        if (weights.isNotEmpty) TextButton(onPressed: () { setState(() => weights.clear()); _save(); },
          child: Text(tr('Clear history', 'इतिहास हटाएँ'))),
      ])),
  ]);

  Widget _settings() => ListView(padding: const EdgeInsets.all(16), children: [
    _card(title: tr('Settings', 'सेटिंग्स'), icon: Icons.settings,
      child: SwitchListTile(contentPadding: EdgeInsets.zero,
        title: Text(tr('Hindi language', 'हिंदी भाषा')),
        subtitle: Text(tr('Turn off for English', 'English के लिए बंद करें')),
        value: hindi, onChanged: (v) => setState(() => hindi = v))),
    _card(title: tr('Your data', 'आपका डेटा'), child: Text(tr(
      'Your tracker entries are stored on this device using local app storage. Uninstalling the app or clearing its data may erase them. This starter version does not yet include cloud backup, account sync, PIN lock, biometrics or scheduled reminders.',
      'आपकी एंट्री इस डिवाइस में सेव होती हैं। ऐप हटाने या डेटा साफ़ करने पर वे मिट सकती हैं। इस शुरुआती संस्करण में अभी क्लाउड बैकअप, अकाउंट सिंक, PIN लॉक, फिंगरप्रिंट लॉक या तय समय के रिमाइंडर शामिल नहीं हैं।'))),
  ]);

  @override
  Widget build(BuildContext context) {
    final pages = [_home(), _water(), _workout(), _meals(), _sleep(), _weight(), _settings()];
    final labels = [
      tr('Home', 'होम'), tr('Water', 'पानी'), tr('Workout', 'वर्कआउट'),
      tr('Meals', 'भोजन'), tr('Sleep', 'नींद'), tr('Weight', 'वज़न'), tr('Settings', 'सेटिंग्स')
    ];
    final icons = [Icons.home, Icons.water_drop, Icons.fitness_center, Icons.restaurant, Icons.bedtime, Icons.show_chart, Icons.settings];
    return Scaffold(
      appBar: AppBar(title: const Text('JITU FITNESS'), centerTitle: true,
        actions: [IconButton(tooltip: 'Language', onPressed: () => setState(() => hindi = !hindi),
          icon: const Icon(Icons.language))]),
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: List.generate(labels.length, (i) =>
          NavigationDestination(icon: Icon(icons[i]), label: labels[i]))),
    );
  }
}
