import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit_challenge.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';
import '../../rewards/services/progression_storage.dart';
import '../../rewards/screens/level_up_screen.dart';

class ChallengeCompletionScreen extends StatefulWidget {
  const ChallengeCompletionScreen({super.key, required this.challenge});
  final HabitChallenge challenge;
  @override
  State<ChallengeCompletionScreen> createState() => _ChallengeCompletionScreenState();
}

class _ChallengeCompletionScreenState extends State<ChallengeCompletionScreen> {
  bool claimed = false, loading = true;
  @override
  void initState() { super.initState(); _claim(); }

  Future<void> _claim() async {
    final before = await ProgressionStorage.totalXp();
    final result = await HabitStorage.claim(widget.challenge);
    if (result) await ProgressionStorage.unlockedIds();
    final after = await ProgressionStorage.totalXp();
    if (!mounted) return;
    setState(() { claimed = result; loading = false; });
    if (result && ProgressionStorage.levelForXp(after) > ProgressionStorage.levelForXp(before)) {
      await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => LevelUpScreen(level: ProgressionStorage.levelForXp(after))));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: loading
            ? const CircularProgressIndicator(color: AppColors.green)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🏆', style: TextStyle(fontSize: 76)),
                  const SizedBox(height: 18),
                  Text(claimed ? 'Challenge completed!' : 'Reward already collected', style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
                  const SizedBox(height: 9),
                  Text(claimed ? 'You showed up and earned your reward.' : 'This challenge reward has already been claimed.', style: const TextStyle(color: AppColors.muted), textAlign: TextAlign.center),
                  const SizedBox(height: 22),
                  HabitCard(child: Column(children: [
                    Text('+ ${widget.challenge.rewardXp} XP', style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.green)),
                    const Text('Added to your adventure total', style: TextStyle(color: AppColors.muted, fontSize: 11)),
                  ])),
                  const SizedBox(height: 24),
                  FilledButton(onPressed: () => Navigator.pop(context), style: FilledButton.styleFrom(backgroundColor: AppColors.green, padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15)), child: const Text('Continue')),
                ],
              ),
        ),
      ),
    ),
  );
}
