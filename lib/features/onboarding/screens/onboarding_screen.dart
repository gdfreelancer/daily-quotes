import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import 'profile_setup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;
  final _pages = const [
    _IntroPage(emoji: '🎯', eyebrow: 'MAKE IT HAPPEN', title: 'Your goals,\none quest at a time.', description: 'Break big ambitions into small, satisfying actions you can complete every day.', accent: Color(0xFFE9F4E9)),
    _IntroPage(emoji: '⚡', eyebrow: 'KEEP THE MOMENTUM', title: 'Earn XP.\nLevel yourself up.', description: 'Every completed quest brings experience points, new levels and a reason to keep going.', accent: Color(0xFFFFF1DE)),
    _IntroPage(emoji: '🔥', eyebrow: 'SHOW UP DAILY', title: 'Build streaks.\nBecome consistent.', description: 'Celebrate your progress, build healthy routines and see how far you have come.', accent: Color(0xFFEDEBFA)),
  ];
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  void _continue() {
    if (_page < 2) {
      _controller.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    } else {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProfileSetupScreen()));
    }
  }
  void _skip() => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProfileSetupScreen()));
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(
    padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
    child: Column(children: [
      Row(children: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Back')),
        const Spacer(), Text('${_page + 1} / 3', style: const TextStyle(color: AppColors.muted, fontWeight: FontWeight.w700)),
        const SizedBox(width: 8), TextButton(onPressed: _skip, child: const Text('Skip'))]),
      Expanded(child: PageView(controller: _controller, onPageChanged: (v) => setState(() => _page = v), children: _pages)),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => AnimatedContainer(
        duration: const Duration(milliseconds: 220), margin: const EdgeInsets.symmetric(horizontal: 4), width: _page == i ? 24 : 7, height: 7,
        decoration: BoxDecoration(color: _page == i ? AppColors.green : AppColors.border, borderRadius: BorderRadius.circular(10))))),
      const SizedBox(height: 24),
      PrimaryButton(label: _page == 2 ? 'Set up my profile' : 'Continue', onPressed: _continue),
    ]),
  )));
}
class _IntroPage extends StatelessWidget {
  const _IntroPage({required this.emoji, required this.eyebrow, required this.title, required this.description, required this.accent});
  final String emoji, eyebrow, title, description; final Color accent;
  @override
  Widget build(BuildContext context) => Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Container(width: 248, height: 248, decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
      child: Center(child: Text(emoji, style: const TextStyle(fontSize: 104)))),
    const SizedBox(height: 42),
    Text(eyebrow, style: const TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 2)),
    const SizedBox(height: 14),
    Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 35, height: 1.13, fontWeight: FontWeight.w800, letterSpacing: -1.2)),
    const SizedBox(height: 16),
    Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15, height: 1.6, color: AppColors.muted)),
  ]);
}