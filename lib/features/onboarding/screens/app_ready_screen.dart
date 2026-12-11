import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';

class AppReadyScreen extends StatelessWidget {
  const AppReadyScreen({super.key});
  @override
  Widget build(BuildContext context) => FutureBuilder<Map<String, Object>>(future: OnboardingStorage.readProfile(),
    builder: (context, snapshot) {
      final data = snapshot.data ?? const <String, Object>{'name': 'Adventurer', 'avatar': '🧭', 'target': 3};
      final name = data['name'] as String; final avatar = data['avatar'] as String; final target = data['target'] as int;
      return Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 12),
          Row(children: [Text(avatar, style: const TextStyle(fontSize: 35)), const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('READY FOR TODAY?', style: TextStyle(fontSize: 10, letterSpacing: 1.3, color: AppColors.muted, fontWeight: FontWeight.w800)),
              Text('Hey, $name 👋', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            ])), const Text('✦', style: TextStyle(color: AppColors.green, fontSize: 28))]),
          const SizedBox(height: 34),
          Container(width: double.infinity, padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(26), gradient: const LinearGradient(colors: [Color(0xFF1F8056), Color(0xFF145E42)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('YOUR NEXT CHAPTER', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
              SizedBox(height: 12), Text('Make today\ncount.', style: TextStyle(color: Colors.white, fontSize: 34, height: 1.12, fontWeight: FontWeight.w800)),
              SizedBox(height: 12), Text('Small actions become great adventures.', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ])),
          const SizedBox(height: 22),
          const Text('YOUR DAILY INTENTION', style: TextStyle(fontSize: 11, letterSpacing: 1.3, color: AppColors.muted, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
            child: Row(children: [const Text('🎯', style: TextStyle(fontSize: 30)), const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('$target quests each day', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 4), const Text('A steady pace is better than perfection.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
              ]))])),
          const Spacer(),
          Container(width: double.infinity, padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppColors.mint, borderRadius: BorderRadius.circular(18)),
            child: const Text('Your onboarding is complete. The quest dashboard, daily missions and progress systems will arrive in the next development phase.',
              style: TextStyle(color: AppColors.greenDark, fontSize: 13, height: 1.5, fontWeight: FontWeight.w600))),
          const SizedBox(height: 16),
        ]),
      )));
    });
}