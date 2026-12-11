import 'package:flutter/material.dart';
import 'app.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/services/settings_storage.dart';
import 'core/storage/local_store.dart';
import 'core/notifications/notification_service.dart';
import 'features/quests/services/quest_storage.dart';
import 'features/habits/services/habit_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStore.initialize();
  await NotificationService.initialize();
  await QuestStorage.markOverdueAsMissed();
  final quests = await QuestStorage.getAll();
  final habits = await HabitStorage.getHabits();
  final completedHabits = await HabitStorage.completedTodayIds();
  await NotificationService.reconcileReminders(quests, habits, completedHabitIds: completedHabits);
  final preferences = await SettingsStorage.read();
  const colors = {'green': Color(0xFF21865B), 'blue': Color(0xFF3478C8), 'purple': Color(0xFF7956B8), 'orange': Color(0xFFDA8738), 'teal': Color(0xFF218F91)};
  AppTheme.setAccent(colors[preferences['accent'] as String] ?? AppColors.green);
  runApp(const DailyQuestsApp());
}

class DailyQuestsApp extends StatelessWidget {
  const DailyQuestsApp({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Color>(valueListenable: AppTheme.accent, builder: (context, color, _) => MaterialApp(
    title: 'Daily Quests',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: const AppEntry(),
  ));
}
