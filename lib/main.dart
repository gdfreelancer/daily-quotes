import 'package:flutter/material.dart';
import 'app.dart';
import 'core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
