import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/dashboard_components.dart';
class DailyChallengeDetailsScreen extends StatelessWidget {
  const DailyChallengeDetailsScreen({super.key});
  @override Widget build(BuildContext context) => const DetailScaffold(title: 'Daily challenge', subtitle: 'A little bonus challenge to help you step outside your usual routine.', child: Column(children: [
    DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Center(child: Text('🌟', style: TextStyle(fontSize: 64))), SizedBox(height: 14), Center(child: Text('THE MINDFUL MOMENT', style: TextStyle(color: AppColors.green, letterSpacing: 1.2, fontWeight: FontWeight.w900))), SizedBox(height: 12), Text('Take five minutes away from screens. Breathe, notice your surroundings, and give your mind a quiet reset.', textAlign: TextAlign.center, style: TextStyle(height: 1.6)), SizedBox(height: 18), Center(child: Text('+30 BONUS XP', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.orange))) ])),
    SizedBox(height: 14), DashboardCard(child: Text('Challenge completion will be connected to the full challenge and rewards system in a later phase.', style: TextStyle(color: AppColors.muted, height: 1.5)))
  ]));
}