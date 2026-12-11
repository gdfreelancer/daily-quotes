import 'package:flutter/material.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';
import 'achievement_details_screen.dart';

class AchievementScreen extends StatefulWidget {
  const AchievementScreen({super.key});
  @override
  State<AchievementScreen> createState() => _AchievementScreenState();
}

class _AchievementScreenState extends State<AchievementScreen> {
  List<String> unlocked = [];
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final value = await ProgressionStorage.unlockedIds();
    if (mounted) setState(() => unlocked = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RewardCard(child: Text('${unlocked.length} of ${ProgressionStorage.achievements.length} achievements unlocked', style: const TextStyle(fontWeight: FontWeight.w900))),
          const SizedBox(height: 15),
          ...ProgressionStorage.achievements.map((achievement) {
            final isUnlocked = unlocked.contains(achievement.id);
            return RewardRow(
              emoji: isUnlocked ? achievement.emoji : '🔒',
              title: achievement.title,
              subtitle: achievement.requirement,
              trailing: isUnlocked ? 'UNLOCKED' : '${achievement.rewardXp} XP',
              onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                builder: (_) => AchievementDetailsScreen(achievement: achievement, unlocked: isUnlocked),
              )),
            );
          }),
        ],
      ),
    );
  }
}
