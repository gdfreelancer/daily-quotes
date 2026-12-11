import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';

class AchievementDetailsScreen extends StatelessWidget {
  const AchievementDetailsScreen({super.key, required this.achievement, required this.unlocked});
  final Achievement achievement;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievement details')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          RewardCard(
            child: Column(
              children: [
                Text(unlocked ? achievement.emoji : '🔒', style: const TextStyle(fontSize: 68)),
                const SizedBox(height: 12),
                Text(achievement.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 7),
                Text(achievement.description, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 15),
                Text(achievement.requirement, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                Text('+ ${achievement.rewardXp} XP reward', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text(unlocked ? 'Achievement unlocked' : 'Not unlocked yet', style: TextStyle(color: unlocked ? AppColors.green : AppColors.muted, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
