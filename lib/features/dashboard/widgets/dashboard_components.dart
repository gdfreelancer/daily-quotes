import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard({super.key, required this.child, this.padding = const EdgeInsets.all(18)});
  final Widget child; final EdgeInsets padding;
  @override Widget build(BuildContext context) => Container(width: double.infinity, padding: padding,
    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.border)),
    child: child);
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onTap});
  final String title; final String? action; final VoidCallback? onTap;
  @override Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.ink))),
    if (action != null) TextButton(onPressed: onTap, child: Text(action!, style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w700))),
  ]);
}

class DetailScaffold extends StatelessWidget {
  const DetailScaffold({super.key, required this.title, required this.subtitle, required this.child});
  final String title; final String subtitle; final Widget child;
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800))),
    body: SafeArea(child: ListView(padding: const EdgeInsets.all(22), children: [
      Text(subtitle, style: const TextStyle(color: AppColors.muted, height: 1.5)),
      const SizedBox(height: 20), child,
    ])));
}