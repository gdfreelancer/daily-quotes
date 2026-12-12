import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit_challenge.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';
import 'challenge_details_screen.dart';

class ChallengeDashboardScreen extends StatefulWidget {
  const ChallengeDashboardScreen({super.key});
  @override
  State<ChallengeDashboardScreen> createState() => _ChallengeDashboardScreenState();
}

class _ChallengeDashboardScreenState extends State<ChallengeDashboardScreen> {
  List<HabitChallenge> challenges = [];
  Map<String, int> progress = {};
  Map<String, bool> claimed = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final cs = await HabitStorage.getChallenges();
    final p = <String, int>{};
    final c = <String, bool>{};
    for (final challenge in cs) {
      p[challenge.id] = await HabitStorage.challengeProgress(challenge);
      c[challenge.id] = await HabitStorage.isClaimed(challenge.id);
    }
    if (mounted) {
      setState(() {
        challenges = cs;
        progress = p;
        claimed = c;
      });
    }
  }

  Future<void> _open(HabitChallenge challenge) async {
    await Navigator.push(context, MaterialPageRoute<void>(
      builder: (_) => ChallengeDetailsScreen(challenge: challenge),
    ));
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenges', style: TextStyle(fontWeight: FontWeight.w800))),
      body: RefreshIndicator(
        onRefresh: _load,
        color: AppColors.green,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [Color(0xFF23865C), Color(0xFF145E42)]),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('GO A LITTLE FURTHER', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Challenges turn consistency into momentum.', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
            ]),
          ),
          const SizedBox(height: 18),
          const HabitSectionTitle('Daily challenges'),
          ..._items('Daily'),
          const SizedBox(height: 14),
          const HabitSectionTitle('Weekly challenges'),
          ..._items('Weekly'),
        ]),
      ),
    );
  }

  List<Widget> _items(String type) {
    return challenges.where((challenge) => challenge.type == type).map((challenge) {
      final current = progress[challenge.id] ?? 0;
      final isDone = current >= challenge.target;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: HabitCard(
          child: InkWell(
            onTap: () => _open(challenge),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(challenge.emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(challenge.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  Text(challenge.description, style: const TextStyle(color: AppColors.muted, fontSize: 10)),
                ])),
                Text('+ ${challenge.rewardXp} XP', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w900, fontSize: 12)),
              ]),
              const SizedBox(height: 13),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(value: (current / challenge.target).clamp(0.0, 1.0), minHeight: 8, backgroundColor: AppColors.mint, color: AppColors.green),
              ),
              const SizedBox(height: 6),
              Row(children: [
                Text('$current / ${challenge.target} progress', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                const Spacer(),
                Text(claimed[challenge.id] == true ? 'Reward claimed' : isDone ? 'Ready to claim' : 'In progress',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: isDone ? AppColors.green : AppColors.muted)),
              ]),
            ]),
          ),
        ),
      );
    }).toList();
  }
}