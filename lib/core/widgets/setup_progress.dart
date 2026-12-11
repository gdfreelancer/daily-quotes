import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SetupProgress extends StatelessWidget {
  const SetupProgress({required this.step, this.total = 5, super.key});
  final int step; final int total;
  @override
  Widget build(BuildContext context) => Row(children: List.generate(total, (i) => Expanded(child: AnimatedContainer(
    duration: const Duration(milliseconds: 250), height: 5, margin: EdgeInsets.only(right: i == total - 1 ? 0 : 7),
    decoration: BoxDecoration(color: i < step ? AppColors.green : AppColors.border, borderRadius: BorderRadius.circular(10))))));
}
