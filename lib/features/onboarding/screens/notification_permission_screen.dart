import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../app.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/setup_progress.dart';

class NotificationPermissionScreen extends StatefulWidget {
  const NotificationPermissionScreen({super.key});
  @override
  State<NotificationPermissionScreen> createState() => _NotificationPermissionScreenState();
}
class _NotificationPermissionScreenState extends State<NotificationPermissionScreen> {
  bool _busy = false;
  Future<void> _finish(bool ask) async {
    setState(() => _busy = true);
    var granted = false;
    if (ask) { final status = await Permission.notification.request(); granted = status.isGranted; }
    await OnboardingStorage.saveNotificationPreference(granted);
    await OnboardingStorage.complete();
    if (!mounted) return;
    AppRoutes.finishSetup(context);
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(leading: const BackButton()),
    body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SetupProgress(step: 5), const SizedBox(height: 32),
        Center(child: Container(width: 190, height: 190, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFFF1DE)),
          child: const Center(child: Text('🔔', style: TextStyle(fontSize: 88))))),
        const SizedBox(height: 34),
        const Text('A little nudge\ncan go a long way.', style: TextStyle(fontSize: 32, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 12),
        const Text('Allow notifications to receive quest reminders and encouragement. You can change this later in settings.', style: TextStyle(color: AppColors.muted, height: 1.6)),
        const SizedBox(height: 18),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
          child: const Row(children: [Text('🔒', style: TextStyle(fontSize: 22)), SizedBox(width: 12),
            Expanded(child: Text('Reminders are scheduled on your device. No account or server is needed.', style: TextStyle(fontSize: 13, height: 1.45, color: AppColors.muted)))])),
        const Spacer(),
        PrimaryButton(label: _busy ? 'Please wait…' : 'Enable notifications', onPressed: _busy ? null : () => _finish(true), enabled: !_busy),
        const SizedBox(height: 10),
        SizedBox(width: double.infinity, child: TextButton(onPressed: _busy ? null : () => _finish(false),
          child: const Text('Maybe later', style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w700)))),
      ]),
    )));
}