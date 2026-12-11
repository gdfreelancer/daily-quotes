import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';

class XpHistoryScreen extends StatefulWidget {
  const XpHistoryScreen({super.key});
  @override
  State<XpHistoryScreen> createState() => _XpHistoryScreenState();
}

class _XpHistoryScreenState extends State<XpHistoryScreen> {
  List<Map<String, Object?>> items = [];
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final value = await ProgressionStorage.xpHistory();
    if (mounted) setState(() => items = value);
  }

  @override
  Widget build(BuildContext context) {
    final total = items.fold<int>(0, (sum, item) => sum + (item['amount'] as int? ?? 0));
    return Scaffold(
      appBar: AppBar(title: const Text('XP history')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RewardCard(child: Column(children: [
            const Text('⚡', style: TextStyle(fontSize: 36)),
            const Text('Every action adds up', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
            Text('$total XP recorded in this history', style: const TextStyle(color: AppColors.muted, fontSize: 11)),
          ])),
          const SizedBox(height: 16),
          const RewardHeading('Recent XP activity'),
          if (items.isEmpty)
            const RewardCard(child: Text('Your XP activity will appear here as you complete quests and challenges.', style: TextStyle(color: AppColors.muted))),
          ...items.map((item) {
            final date = DateTime.tryParse(item['date'] as String? ?? '');
            final dateLabel = date == null ? '' : date.toLocal().toString().substring(0, 16);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: RewardCard(child: Row(children: [
                const Text('⚡', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(item['description'] as String? ?? 'XP earned', style: const TextStyle(fontWeight: FontWeight.w800)),
                  Text('${item['source']} • $dateLabel', style: const TextStyle(color: AppColors.muted, fontSize: 10)),
                ])),
                Text('${(item['amount'] as int? ?? 0) >= 0 ? '+' : ''}${item['amount']} XP', style: TextStyle(color: (item['amount'] as int? ?? 0) < 0 ? AppColors.orange : AppColors.green, fontWeight: FontWeight.w900)),
              ])),
            );
          }),
        ],
      ),
    );
  }
}
