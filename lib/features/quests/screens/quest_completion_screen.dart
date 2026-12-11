import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/quest.dart';
import '../services/quest_storage.dart';
import '../../rewards/services/progression_storage.dart';
import '../../rewards/screens/level_up_screen.dart';
import 'quest_completion_celebration_screen.dart';

class QuestCompletionScreen extends StatelessWidget {
  const QuestCompletionScreen({super.key, required this.quest});
  final Quest quest;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Complete quest')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(quest.icon, style: const TextStyle(fontSize: 70)),
          const SizedBox(height: 18),
          const Text('Ready to mark this quest complete?', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text(quest.title, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 20),
          Text('+ ${quest.xp} XP', style: const TextStyle(color: AppColors.green, fontSize: 24, fontWeight: FontWeight.w900)),
          const SizedBox(height: 26),
          FilledButton(
            onPressed: () async {
              final before = await ProgressionStorage.totalXp();
              await QuestStorage.complete(quest.id);
              await ProgressionStorage.unlockedIds();
              final after = await ProgressionStorage.totalXp();
              if (!context.mounted) return;
              if (ProgressionStorage.levelForXp(after) > ProgressionStorage.levelForXp(before)) {
                await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => LevelUpScreen(level: ProgressionStorage.levelForXp(after))));
              }
              if (context.mounted) {
                Navigator.pushReplacement(context, MaterialPageRoute<void>(builder: (_) => QuestCompletionCelebrationScreen(quest: quest)));
              }
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.green, minimumSize: const Size.fromHeight(52)),
            child: const Text('Complete quest'),
          ),
        ],
      ),
    ),
  );
}
