import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../dashboard/screens/home_dashboard_screen.dart';

class SetupCompleteScreen extends StatelessWidget {
  const SetupCompleteScreen({super.key});
  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, Object>>(future: OnboardingStorage.readProfile(),
    builder: (context, snapshot) {
      final data = snapshot.data ?? const <String, Object>{'name': 'Adventurer', 'avatar': '🧭'};
      final name = data['name'] as String; final avatar = data['avatar'] as String;
      return Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(26, 30, 26, 24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 210, height: 210, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.mint),
            child: Center(child: Text(avatar, style: const TextStyle(fontSize: 100)))),
          const SizedBox(height: 34),
          const Text('YOUR JOURNEY BEGINS', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 2)),
          const SizedBox(height: 14),
          Text('You’re all set, $name!', textAlign: TextAlign.center, style: const TextStyle(fontSize: 31, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
          const SizedBox(height: 12),
          const Text('Your profile is ready. Every meaningful change starts with one small step. Let’s make today count.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, fontSize: 15, height: 1.6)),
          const SizedBox(height: 32),
          Container(width: double.infinity, padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
            child: const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _MiniReward(emoji: '⚡', label: 'Earn XP'), _MiniReward(emoji: '🔥', label: 'Build streaks'), _MiniReward(emoji: '🏆', label: 'Level up'),
            ])),
          const SizedBox(height: 30),
          PrimaryButton(label: 'Let’s go', onPressed: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute<void>(builder: (_) => const HomeDashboardScreen()), (route) => false)),
        ]),
      )));
    });
}
class _MiniReward extends StatelessWidget {
  const _MiniReward({required this.emoji, required this.label});
  final String emoji, label;
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(emoji, style: const TextStyle(fontSize: 25)), const SizedBox(height: 7),
    Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted)),
  ]);
}