import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';

class HabitCalendarScreen extends StatefulWidget {
  const HabitCalendarScreen({super.key, this.habit});
  final Habit? habit;
  @override
  State<HabitCalendarScreen> createState() => _HabitCalendarScreenState();
}

class _HabitCalendarScreenState extends State<HabitCalendarScreen> {
  DateTime month = DateTime(DateTime.now().year, DateTime.now().month);
  Set<String> done = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final habits = widget.habit == null ? await HabitStorage.getHabits() : [widget.habit!];
    final completed = <String>{};
    for (final habit in habits) {
      for (final date in await HabitStorage.datesFor(habit.id)) {
        completed.add(HabitStorage.dayKey(date));
      }
    }
    if (mounted) setState(() => done = completed);
  }

  @override
  Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month, 1);
    final dayCount = DateTime(month.year, month.month + 1, 0).day;
    final today = DateTime.now();
    final cells = <Widget>[];
    for (var i = 1; i < first.weekday; i++) {
      cells.add(const SizedBox());
    }
    for (var day = 1; day <= dayCount; day++) {
      final date = DateTime(month.year, month.month, day);
      final isDone = done.contains(HabitStorage.dayKey(date));
      final isToday = HabitStorage.dayKey(date) == HabitStorage.dayKey();
      final isMissed = date.isBefore(DateTime(today.year, today.month, today.day)) && !isDone;
      cells.add(Container(
        decoration: BoxDecoration(
          color: isDone ? AppColors.mint : isMissed ? const Color(0xFFFFF1E8) : null,
          borderRadius: BorderRadius.circular(10),
          border: isToday ? Border.all(color: AppColors.green) : null,
        ),
        alignment: Alignment.center,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('$day', style: TextStyle(
            fontWeight: isDone || isMissed ? FontWeight.w900 : FontWeight.w500,
            color: isDone ? AppColors.green : isMissed ? AppColors.orange : AppColors.ink,
          )),
          if (isDone) const Text('✓', style: TextStyle(fontSize: 10, color: AppColors.green))
          else if (isMissed) const Text('–', style: TextStyle(fontSize: 10, color: AppColors.orange)),
        ]),
      ));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Habit calendar', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          HabitCard(child: Column(children: [
            Row(children: [
              IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month - 1)), icon: const Text('‹', style: TextStyle(fontSize: 28))),
              Expanded(child: Text('${month.year} • ${month.month.toString().padLeft(2, '0')}', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17))),
              IconButton(onPressed: () => setState(() => month = DateTime(month.year, month.month + 1)), icon: const Text('›', style: TextStyle(fontSize: 28))),
            ]),
            const SizedBox(height: 12),
            Row(children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((label) =>
              Expanded(child: Center(child: Text(label, style: const TextStyle(fontSize: 10, color: AppColors.muted))))
            ).toList()),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 5,
              crossAxisSpacing: 5,
              children: cells,
            ),
          ])),
          const SizedBox(height: 12),
          const Row(children: [
            Text('✓', style: TextStyle(fontSize: 11, color: AppColors.green)),
            SizedBox(width: 5),
            Text('Completed', style: TextStyle(fontSize: 10, color: AppColors.muted)),
            SizedBox(width: 14),
            Text('–', style: TextStyle(fontSize: 11, color: AppColors.orange)),
            SizedBox(width: 5),
            Text('Missed', style: TextStyle(fontSize: 10, color: AppColors.muted)),
          ]),
        ],
      ),
    );
  }
}
