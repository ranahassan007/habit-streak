import 'package:flutter/material.dart';

import 'screens/habits_screen.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  runApp(const HabitStreakApp());
}

class HabitStreakApp extends StatelessWidget {
  const HabitStreakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Habit Streak',
      debugShowCheckedModeBanner: false,
      theme: buildHabitTheme(),
      home: const HabitsScreen(),
    );
  }
}
