import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/progression_storage.dart';

class LevelUpScreen extends StatelessWidget {
  const LevelUpScreen({super.key, required this.level});
  final int level;

  @override
  Widget build(BuildContext context) {
    final rank = ProgressionStorage.milestoneFor(level);
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🎉', style: TextStyle(fontSize: 75)),
                const SizedBox(height: 15),
                const Text('LEVEL UP!', style: TextStyle(fontSize: 13, letterSpacing: 2, color: AppColors.green, fontWeight: FontWeight.w900)),
                Text('Level $level', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
                if (rank != null) Text('${rank.emoji} ${rank.title}', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                const Text('Your effort is turning into progress. Keep going!', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  style: FilledButton.styleFrom(backgroundColor: AppColors.green, minimumSize: const Size.fromHeight(50)),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
