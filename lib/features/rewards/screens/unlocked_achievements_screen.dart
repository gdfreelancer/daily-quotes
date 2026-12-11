import 'package:flutter/material.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';
import 'achievement_details_screen.dart';

class UnlockedAchievementsScreen extends StatefulWidget {
  const UnlockedAchievementsScreen({super.key});
  @override
  State<UnlockedAchievementsScreen> createState() => _UnlockedAchievementsScreenState();
}

class _UnlockedAchievementsScreenState extends State<UnlockedAchievementsScreen> {
  List<String> ids = [];
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final value = await ProgressionStorage.unlockedIds();
    if (mounted) setState(() => ids = value);
  }

  @override
  Widget build(BuildContext context) {
    final items = ProgressionStorage.achievements.where((item) => ids.contains(item.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Unlocked achievements')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: items.isEmpty
          ? [const RewardCard(child: Text('Your first achievement is waiting. Complete a quest or habit check-in!', style: TextStyle(color: Color(0xFF7B8982))))]
          : items.map((item) => RewardRow(
              emoji: item.emoji,
              title: item.title,
              subtitle: item.description,
              trailing: '+${item.rewardXp} XP',
              onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                builder: (_) => AchievementDetailsScreen(achievement: item, unlocked: true),
              )),
            )).toList(),
      ),
    );
  }
}
