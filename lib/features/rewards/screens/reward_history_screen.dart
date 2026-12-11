import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';

class RewardHistoryScreen extends StatefulWidget {
  const RewardHistoryScreen({super.key});
  @override
  State<RewardHistoryScreen> createState() => _RewardHistoryScreenState();
}

class _RewardHistoryScreenState extends State<RewardHistoryScreen> {
  List<Map<String, Object?>> items = [];
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    await ProgressionStorage.unlockedIds();
    final value = await ProgressionStorage.rewardHistory();
    if (mounted) setState(() => items = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reward history')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: items.isEmpty
          ? [const RewardCard(child: Text('Your level-ups and achievement unlocks will appear here.', style: TextStyle(color: AppColors.muted)))]
          : items.map((item) {
              final date = DateTime.tryParse(item['date'] as String? ?? '');
              final dateLabel = date == null ? '' : date.toLocal().toString().substring(0, 16);
              final xp = item['xp'] as int? ?? 0;
              final label = item['type'] == 'level' ? 'LEVEL UP' : '${xp >= 0 ? '+' : ''}$xp XP';
              return Padding(
                padding: const EdgeInsets.only(bottom: 9),
                child: RewardCard(
                  child: Row(
                    children: [
                      Text(item['emoji'] as String? ?? '🎁', style: const TextStyle(fontSize: 27)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['title'] as String? ?? 'Reward', style: const TextStyle(fontWeight: FontWeight.w900)),
                            Text('${item['type']} • $dateLabel', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                          ],
                        ),
                      ),
                      Text(label, style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}
