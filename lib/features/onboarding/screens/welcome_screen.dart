import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import 'onboarding_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(26, 28, 26, 24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Row(children: [Text('✦', style: TextStyle(color: AppColors.green, fontSize: 25)), SizedBox(width: 8),
        Text('DAILY QUESTS', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.4, fontSize: 13))]),
      const Spacer(),
      Center(child: Container(width: 260, height: 260,
        decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFFE2F2E7), Color(0xFFF5F8EE)])),
        child: const Center(child: Text('🧭', style: TextStyle(fontSize: 112))))),
      const SizedBox(height: 38),
      const Text('Small quests.\nBig changes.', style: TextStyle(fontSize: 38, height: 1.12, fontWeight: FontWeight.w800, letterSpacing: -1.5)),
      const SizedBox(height: 14),
      const Text('Turn the things you want to do into daily quests. Build momentum, earn XP and become a little better every day.',
        style: TextStyle(fontSize: 15, height: 1.6, color: AppColors.muted)),
      const Spacer(),
      PrimaryButton(label: 'Start your adventure', onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()))),
      const SizedBox(height: 14),
      const Center(child: Text('Your journey is yours. Works offline.', style: TextStyle(fontSize: 12, color: AppColors.muted))),
    ]),
  )));
}