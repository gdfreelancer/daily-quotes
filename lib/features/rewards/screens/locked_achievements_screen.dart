import 'package:flutter/material.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';
import 'achievement_details_screen.dart';

class LockedAchievementsScreen extends StatefulWidget {
  const LockedAchievementsScreen({super.key});
  @override
  State<LockedAchievementsScreen> createState() => _LockedAchievementsScreenState();
}

class _LockedAchievementsScreenState extends State<LockedAchievementsScreen> {
  List<String> ids = [];
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final value = await ProgressionStorage.unlockedIds();
    if (mounted) setState(() => ids = value);
  }

  @override
  Widget build(BuildContext context) {
    final items = ProgressionStorage.achievements.where((item) => !ids.contains(item.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Locked achievements')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: items.map((item) => RewardRow(
          emoji: '🔒',
          title: item.title,
          subtitle: item.requirement,
          trailing: '${item.rewardXp} XP',
          onTap: () => Navigator.push(context, MaterialPageRoute<void>(
            builder: (_) => AchievementDetailsScreen(achievement: item, unlocked: false),
          )),
        )).toList(),
      ),
    );
  }
}
