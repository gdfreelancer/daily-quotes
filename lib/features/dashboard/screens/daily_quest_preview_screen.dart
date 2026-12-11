import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/daily_quest.dart';
import '../widgets/dashboard_components.dart';
class DailyQuestPreviewScreen extends StatelessWidget {
  const DailyQuestPreviewScreen({super.key, required this.quests}); final List<DailyQuest> quests;
  @override Widget build(BuildContext context) => DetailScaffold(title: 'Today’s quests', subtitle: 'Your personal list of small actions for today. Check them off from the home dashboard as you complete them.', child: Column(children: [
    DashboardCard(child: Row(children: [const Text('🎯', style: TextStyle(fontSize: 30)), const SizedBox(width: 12), Expanded(child: Text('${quests.length} quests planned', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))), Text('${quests.where((q)=>q.isCompleted).length} done', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w800))])),
    const SizedBox(height: 14), ...quests.map((q)=>Padding(padding: const EdgeInsets.only(bottom: 9), child: DashboardCard(child: Row(children: [Text(q.emoji, style: const TextStyle(fontSize: 25)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(q.title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text('${q.category} • +${q.xp} XP', style: const TextStyle(color: AppColors.muted, fontSize: 11))])), if(q.isCompleted) const Text('✓', style: TextStyle(color: AppColors.green, fontSize: 22, fontWeight: FontWeight.w900))]))))
  ]));
}