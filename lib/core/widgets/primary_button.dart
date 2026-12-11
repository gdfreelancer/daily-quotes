import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({required this.label, required this.onPressed, this.trailing = '→', this.enabled = true, super.key});
  final String label; final VoidCallback? onPressed; final String trailing; final bool enabled;
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 58,
    child: FilledButton(onPressed: enabled ? onPressed : null,
      style: FilledButton.styleFrom(backgroundColor: AppColors.green, foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.green.withValues(alpha: .35), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text(label), const SizedBox(width: 10), Text(trailing, style: const TextStyle(fontSize: 22, height: 1))])));
}
