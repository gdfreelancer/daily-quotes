import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/dashboard_components.dart';
class PlayerLevelDetailsScreen extends StatelessWidget {
  const PlayerLevelDetailsScreen({super.key, required this.xp}); final int xp;
  @override Widget build(BuildContext context) { final level = xp ~/ 100 + 1; final progress = xp % 100;
    return DetailScaffold(title: 'Your level', subtitle: 'Every completed quest earns experience points. Keep building momentum, one action at a time.', child: Column(children: [
      DashboardCard(child: Column(children: [const Text('🏆', style: TextStyle(fontSize: 54)), const SizedBox(height: 8), Text('LEVEL $level', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.green)), Text('$xp total XP', style: const TextStyle(color: AppColors.muted)), const SizedBox(height: 20), LinearProgressIndicator(value: progress/100, minHeight: 9, color: AppColors.green, backgroundColor: AppColors.mint), const SizedBox(height: 9), Text('$progress / 100 XP to level ${level+1}', style: const TextStyle(fontWeight: FontWeight.w700))])),
      const SizedBox(height: 14), const DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('HOW TO EARN XP', style: TextStyle(fontWeight: FontWeight.w900)), SizedBox(height: 13), Text('✓  Complete a daily quest  •  15–25 XP'), SizedBox(height: 8), Text('✓  Keep a daily routine  •  build consistency'), SizedBox(height: 8), Text('✓  Try bonus challenges  •  extra progress')]))
    ])); }
}