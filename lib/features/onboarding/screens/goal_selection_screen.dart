import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/selection_tile.dart';
import '../../../core/widgets/setup_progress.dart';
import 'interest_selection_screen.dart';

class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});
  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}
class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  final Set<String> _selected = {};
  final _options = const [
    ('Fitness & energy', 'Feel stronger and healthier', '💪'), ('Productivity', 'Make focused progress every day', '🚀'),
    ('Learning', 'Grow knowledge and new skills', '📚'), ('Discipline', 'Build consistency and focus', '🧠'),
    ('Mental wellness', 'Find more calm and balance', '🌿'), ('Healthy lifestyle', 'Create better everyday routines', '☀️'),
  ];
  Future<void> _continue() async {
    if (_selected.isEmpty) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Choose at least one goal.'))); return; }
    await OnboardingStorage.saveGoals(_selected.toList());
    if (!mounted) return;
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const InterestSelectionScreen()));
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(leading: const BackButton()),
    body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SetupProgress(step: 2), const SizedBox(height: 28),
        const Text('What would you\nlike to improve?', style: TextStyle(fontSize: 31, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 9), const Text('Pick the goals that matter most. You can change these later.', style: TextStyle(color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 18),
        Expanded(child: ListView.separated(itemCount: _options.length, separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) { final o = _options[i]; return SelectionTile(title: o.$1, subtitle: o.$2, emoji: o.$3,
            selected: _selected.contains(o.$1), onTap: () => setState(() => _selected.contains(o.$1) ? _selected.remove(o.$1) : _selected.add(o.$1))); })),
        PrimaryButton(label: 'Continue (${_selected.length})', onPressed: _continue),
      ]),
    )));
}