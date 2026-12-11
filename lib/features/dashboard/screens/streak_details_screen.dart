import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/dashboard_components.dart';
class StreakDetailsScreen extends StatelessWidget {
  const StreakDetailsScreen({super.key, required this.streak}); final int streak;
  @override Widget build(BuildContext context) => DetailScaffold(title: 'Your streak', subtitle: 'Consistency is built one day at a time. Celebrate showing up, even when progress feels small.', child: Column(children: [
    DashboardCard(child: Column(children: [const Text('🔥', style: TextStyle(fontSize: 62)), Text('$streak days', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.green)), const Text('current streak', style: TextStyle(color: AppColors.muted)), const SizedBox(height: 15), const Text('Come back tomorrow to keep your momentum going.', textAlign: TextAlign.center, style: TextStyle(height: 1.5))])),
    const SizedBox(height: 14), const DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('YOUR STREAK TIPS', style: TextStyle(fontWeight: FontWeight.w900)), SizedBox(height: 12), Text('• Choose a small daily target you can maintain.'), SizedBox(height: 8), Text('• Complete your quests before the day ends.'), SizedBox(height: 8), Text('• Progress matters more than perfection.')]))
  ]));
}