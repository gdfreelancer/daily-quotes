import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../widgets/settings_widgets.dart';

class AvatarSelectionScreen extends StatefulWidget {
  const AvatarSelectionScreen({super.key});
  @override
  State<AvatarSelectionScreen> createState() => _AvatarSelectionScreenState();
}

class _AvatarSelectionScreenState extends State<AvatarSelectionScreen> {
  String selected = '🧭';
  final avatars = ['🧭','🦊','🐼','🦁','🐯','🐸','🐨','🦉','🐻','🐱','🐶','🐲','🦄','🐙','🦋','🐢','🦖','🐧'];

  @override
  void initState() {
    super.initState();
    OnboardingStorage.readProfile().then((profile) {
      if (mounted) setState(() => selected = profile['avatar'] as String);
    });
  }

  Future<void> _save() async {
    final profile = await OnboardingStorage.readProfile();
    await OnboardingStorage.saveProfile(name: profile['name'] as String, avatar: selected);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => SettingsPage(
    title: 'Choose avatar',
    subtitle: 'Choose a friendly face for your adventure.',
    child: Column(
      children: [
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: avatars.map((avatar) => InkWell(
            onTap: () => setState(() => selected = avatar),
            borderRadius: BorderRadius.circular(17),
            child: Container(
              decoration: BoxDecoration(
                color: selected == avatar ? const Color(0xFFE7F4EC) : Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: selected == avatar ? const Color(0xFF21865B) : const Color(0xFFE7ECE8),
                  width: selected == avatar ? 2 : 1,
                ),
              ),
              child: Center(child: Text(avatar, style: const TextStyle(fontSize: 34))),
            ),
          )).toList(),
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: _save, child: const Text('Save avatar')),
      ],
    ),
  );
}
