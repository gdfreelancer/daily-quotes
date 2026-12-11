import 'package:flutter/material.dart';
import '../../../app.dart';
import '../../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 850))..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    Future<void>.delayed(const Duration(milliseconds: 1500), () { if (mounted) AppRoutes.openInitialRoute(context); });
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(body: Container(width: double.infinity,
    decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF0F8F1), Color(0xFFE2F1E7), Color(0xFFF8FAF7)])),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      ScaleTransition(scale: _scale, child: Container(width: 104, height: 104,
        decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(32),
          boxShadow: [BoxShadow(color: AppColors.green.withValues(alpha: .22), blurRadius: 30, offset: const Offset(0, 12))]),
        child: const Center(child: Text('✦', style: TextStyle(color: Colors.white, fontSize: 58))))),
      const SizedBox(height: 24),
      const Text('daily quests', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1)),
      const SizedBox(height: 8),
      const Text('Make every day an adventure.', style: TextStyle(color: AppColors.muted, fontSize: 14)),
    ])));
}