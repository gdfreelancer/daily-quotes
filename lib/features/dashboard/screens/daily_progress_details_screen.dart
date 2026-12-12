import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/daily_quest.dart';
import '../widgets/dashboard_components.dart';

class DailyProgressDetailsScreen extends StatelessWidget {
  const DailyProgressDetailsScreen({super.key, required this.quests});
  final List<DailyQuest> quests;

  @override
  Widget build(BuildContext context) {
    final done = quests.where((q) => q.isCompleted).length;
    final double percent = quests.isEmpty ? 0.0 : done / quests.length;
    return DetailScaffold(
      title: 'Daily progress',
      subtitle: 'A clear view of what you have completed and what is still waiting for you.',
      child: Column(children: [
        DashboardCard(child: Column(children: [
          Text('$done / ${quests.length}', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.green)),
          const Text('quests completed', style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 18),
          LinearProgressIndicator(value: percent, minHeight: 10, color: AppColors.green, backgroundColor: AppColors.mint),
          const SizedBox(height: 10),
          Text('${(percent * 100).round()}% of today’s target', style: const TextStyle(fontWeight: FontWeight.w700)),
        ])),
        const SizedBox(height: 14),
        ...quests.map((q) => Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: DashboardCard(child: Row(children: [
            Text(q.emoji, style: const TextStyle(fontSize: 25)),
            const SizedBox(width: 12),
            Expanded(child: Text(q.title, style: const TextStyle(fontWeight: FontWeight.w700))),
            Text(q.isCompleted ? 'Done ✓' : 'Pending', style: TextStyle(color: q.isCompleted ? AppColors.green : AppColors.muted, fontWeight: FontWeight.w700, fontSize: 11)),
          ])),
        )),
      ]),
    );
  }
}