import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/selection_tile.dart';
import '../../../core/widgets/setup_progress.dart';
import 'daily_target_screen.dart';

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});
  @override
  State<InterestSelectionScreen> createState() => _InterestSelectionScreenState();
}
class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
  final Set<String> _selected = {};
  final _options = const [
    ('Movement', 'Walking, workouts and sports', '🏃'), ('Reading', 'Books, articles and ideas', '📖'),
    ('Mindfulness', 'Meditation and reflection', '🧘'), ('Creativity', 'Writing, art and making things', '🎨'),
    ('Relationships', 'Family, friends and community', '🤝'), ('Daily routines', 'Planning and life organization', '🗓️'),
    ('Nutrition', 'Water, food and healthy choices', '🥑'), ('Career', 'Work skills and professional growth', '💼'),
  ];
  Future<void> _continue() async {
    await OnboardingStorage.saveInterests(_selected.toList());
    if (!mounted) return;
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const DailyTargetScreen()));
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(leading: const BackButton()),
    body: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SetupProgress(step: 3), const SizedBox(height: 28),
        const Text('What do you\nenjoy doing?', style: TextStyle(fontSize: 31, height: 1.15, fontWeight: FontWeight.w800, letterSpacing: -1)),
        const SizedBox(height: 9), const Text('Choose interests to help shape your quest suggestions. This step is optional.', style: TextStyle(color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 18),
        Expanded(child: ListView.separated(itemCount: _options.length, separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) { final o = _options[i]; return SelectionTile(title: o.$1, subtitle: o.$2, emoji: o.$3,
            selected: _selected.contains(o.$1), onTap: () => setState(() => _selected.contains(o.$1) ? _selected.remove(o.$1) : _selected.add(o.$1))); })),
        PrimaryButton(label: 'Continue', onPressed: _continue),
      ]),
    )));
}