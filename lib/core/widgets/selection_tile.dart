import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SelectionTile extends StatelessWidget {
  const SelectionTile({required this.title, required this.subtitle, required this.emoji, required this.selected, required this.onTap, super.key});
  final String title, subtitle, emoji; final bool selected; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => AnimatedContainer(duration: const Duration(milliseconds: 180),
    decoration: BoxDecoration(color: selected ? AppColors.mint : AppColors.card, borderRadius: BorderRadius.circular(18),
      border: Border.all(color: selected ? AppColors.green : AppColors.border, width: selected ? 1.5 : 1)),
    child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(18), child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 27)), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 12))])),
      Container(width: 23, height: 23, decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? AppColors.green : Colors.transparent,
        border: Border.all(color: selected ? AppColors.green : AppColors.border, width: 1.5)), child: selected ? const Center(child: Text('✓', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold))) : null)
    ]))));
}
