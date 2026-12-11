import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../widgets/settings_widgets.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _name = TextEditingController();
  String _avatar = '🧭';

  @override
  void initState() {
    super.initState();
    OnboardingStorage.readProfile().then((profile) {
      if (!mounted) return;
      _name.text = profile['name'] as String;
      setState(() => _avatar = profile['avatar'] as String);
    });
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a player name.')),
      );
      return;
    }
    await OnboardingStorage.saveProfile(name: name, avatar: _avatar);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => SettingsPage(
    title: 'Edit profile',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('PLAYER NAME'),
        const SizedBox(height: 8),
        TextField(
          controller: _name,
          maxLength: 20,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Your name'),
        ),
        const SizedBox(height: 14),
        const Text('AVATAR'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: ['🧭','🦊','🐼','🦁','🐯','🐸','🐨','🦉','🐻','🐱','🐶','🐲']
              .map((emoji) => ChoiceChip(
                label: Text(emoji, style: const TextStyle(fontSize: 23)),
                selected: _avatar == emoji,
                onSelected: (_) => setState(() => _avatar = emoji),
              ))
              .toList(),
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: _save, child: const Text('Save profile')),
      ],
    ),
  );
}
