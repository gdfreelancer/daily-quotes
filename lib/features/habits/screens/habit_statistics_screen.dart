import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';

class HabitStatisticsScreen extends StatefulWidget {
  const HabitStatisticsScreen({super.key, this.habit});
  final Habit? habit;
  @override
  State<HabitStatisticsScreen> createState() => _HabitStatisticsScreenState();
}

class _HabitStatisticsScreenState extends State<HabitStatisticsScreen> {
  List<Habit> habits = [];
  Map<String, double> rates = {};
  Map<String, int> counts = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = widget.habit == null ? await HabitStorage.getHabits() : [widget.habit!];
    final completionRates = <String, double>{};
    final completedCounts = <String, int>{};
    for (final habit in items) {
      completionRates[habit.id] = await HabitStorage.completionRate(habit.id);
      completedCounts[habit.id] = (await HabitStorage.datesFor(habit.id)).length;
    }
    if (mounted) {
      setState(() {
        habits = items;
        rates = completionRates;
        counts = completedCounts;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final average = rates.isEmpty ? 0.0 : rates.values.reduce((a, b) => a + b) / rates.length;
    final total = counts.values.fold<int>(0, (a, b) => a + b);
    return Scaffold(
      appBar: AppBar(title: const Text('Habit statistics', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Row(children: [
          Expanded(child: _summary('📈', '${(average * 100).round()}%', 'Average 30-day rate')),
          const SizedBox(width: 10),
          Expanded(child: _summary('✅', '$total', 'Total check-ins')),
        ]),
        const SizedBox(height: 18),
        const HabitSectionTitle('Your habits • last 30 days'),
        ...habits.map((habit) {
          final rate = rates[habit.id] ?? 0.0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: HabitCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(habit.emoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 8),
                Expanded(child: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.w800))),
                Text('${(rate * 100).round()}%', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w900)),
              ]),
              const SizedBox(height: 11),
              ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: rate, minHeight: 9, backgroundColor: AppColors.mint, color: AppColors.green)),
              const SizedBox(height: 7),
              Text('${counts[habit.id] ?? 0} total completed days • Target ${habit.targetPerWeek} days/week', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
            ])),
          );
        }),
      ]),
    );
  }

  Widget _summary(String emoji, String value, String label) {
    return HabitCard(child: Column(children: [
      Text(emoji, style: const TextStyle(fontSize: 23)),
      const SizedBox(height: 6),
      Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
    ]));
  }
}