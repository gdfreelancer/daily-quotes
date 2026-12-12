import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';

class HabitStreakScreen extends StatefulWidget {
  const HabitStreakScreen({super.key, this.habit});
  final Habit? habit;
  @override
  State<HabitStreakScreen> createState() => _HabitStreakScreenState();
}

class _HabitStreakScreenState extends State<HabitStreakScreen> {
  List<Habit> habits = [];
  Map<String, int> current = {};
  Map<String, int> best = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = widget.habit == null ? await HabitStorage.getHabits() : [widget.habit!];
    final currentStreaks = <String, int>{};
    final bestStreaks = <String, int>{};
    for (final habit in items) {
      currentStreaks[habit.id] = await HabitStorage.streak(habit.id);
      bestStreaks[habit.id] = await HabitStorage.bestStreak(habit.id);
    }
    if (mounted) {
      setState(() {
        habits = items;
        current = currentStreaks;
        best = bestStreaks;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habit streaks', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        HabitCard(child: Column(children: [
          const Text('🔥', style: TextStyle(fontSize: 43)),
          const Text('Consistency is your superpower', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
          const Text('Every check-in is a promise kept to yourself.', style: TextStyle(color: AppColors.muted, fontSize: 11)),
        ])),
        const SizedBox(height: 16),
        ...habits.map((habit) => Padding(
          padding: const EdgeInsets.only(bottom: 9),
          child: HabitCard(child: Row(children: [
            Text(habit.emoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 10),
            Expanded(child: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.w800))),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('🔥 ${current[habit.id] ?? 0}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.green)),
              Text('Best: ${best[habit.id] ?? 0} days', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
            ]),
          ])),
        )),
      ]),
    );
  }
}