import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/setup_progress.dart';
import 'goal_selection_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});
  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _name = TextEditingController();
  final _avatars = ['🧭', '🦊', '🐼', '🦁', '🐯', '🐸', '🐨', '🦉'];
  String _avatar = '🧭';

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    final value = _name.text.trim();
    if (value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a player name to continue.')));
      return;
    }
    await OnboardingStorage.saveProfile(name: value, avatar: _avatar);
    if (!mounted) return;
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const GoalSelectionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SetupProgress(step: 1),
            const SizedBox(height: 30),
            const Text('First, meet\nyour adventurer.', style: TextStyle(fontSize: 32, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
            const SizedBox(height: 10),
            const Text('Choose a name and an avatar for your journey.', style: TextStyle(color: AppColors.muted, height: 1.5)),
            const SizedBox(height: 28),
            const Text('YOUR AVATAR', style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: AppColors.muted)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _avatars.map((avatar) {
                return GestureDetector(
                  onTap: () => setState(() => _avatar = avatar),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      color: _avatar == avatar ? AppColors.mint : AppColors.card,
                      borderRadius: BorderRadius.circular(19),
                      border: Border.all(color: _avatar == avatar ? AppColors.green : AppColors.border, width: _avatar == avatar ? 2 : 1),
                    ),
                    child: Center(child: Text(avatar, style: const TextStyle(fontSize: 30))),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            const Text('PLAYER NAME', style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: AppColors.muted)),
            const SizedBox(height: 10),
            TextField(controller: _name, textCapitalization: TextCapitalization.words, maxLength: 20, decoration: const InputDecoration(hintText: 'Enter your name', counterText: '')),
            const Spacer(),
            PrimaryButton(label: 'Continue', onPressed: _continue),
          ]),
        ),
      ),
    );
  }
}