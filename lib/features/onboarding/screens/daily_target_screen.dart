import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/setup_progress.dart';
import 'notification_permission_screen.dart';

class DailyTargetScreen extends StatefulWidget {
  const DailyTargetScreen({super.key});
  @override
  State<DailyTargetScreen> createState() => _DailyTargetScreenState();
}
class _DailyTargetScreenState extends State<DailyTargetScreen> {
  int _target = 3;
  Future<void> _continue() async {
    await OnboardingStorage.saveDailyTarget(_target);
    if (!mounted) return;
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const NotificationPermissionScreen()));
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(leading: const BackButton()),
    body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SetupProgress(step: 4), const SizedBox(height: 30),
        const Text('Set your daily\nquest target.', style: TextStyle(fontSize: 32, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 10), const Text('Choose a realistic number of quests to aim for each day. You can adjust it anytime.', style: TextStyle(color: AppColors.muted, height: 1.55)),
        const Spacer(),
        Center(child: Container(width: 190, height: 190, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.mint),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('$_target', style: const TextStyle(fontSize: 68, fontWeight: FontWeight.w800, color: AppColors.green, height: 1)),
            const SizedBox(height: 8), const Text('QUESTS / DAY', style: TextStyle(fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w800, color: AppColors.muted)),
          ]))),
        const SizedBox(height: 34),
        Slider(value: _target.toDouble(), min: 1, max: 10, divisions: 9, activeColor: AppColors.green, onChanged: (v) => setState(() => _target = v.round())),
        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Light day', style: TextStyle(color: AppColors.muted, fontSize: 12)), Text('Ambitious', style: TextStyle(color: AppColors.muted, fontSize: 12))]),
        const Spacer(), PrimaryButton(label: 'Continue', onPressed: _continue),
      ]),
    )));
}