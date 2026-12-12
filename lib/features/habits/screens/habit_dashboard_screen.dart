import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/habit.dart';
import '../services/habit_storage.dart';
import '../widgets/habit_widgets.dart';
import 'habit_form_screen.dart';
import 'habit_details_screen.dart';
import 'habit_calendar_screen.dart';
import 'habit_streak_screen.dart';
import 'habit_statistics_screen.dart';
import 'challenge_dashboard_screen.dart';

class HabitDashboardScreen extends StatefulWidget {
  const HabitDashboardScreen({super.key});
  @override
  State<HabitDashboardScreen> createState() => _HabitDashboardScreenState();
}

class _HabitDashboardScreenState extends State<HabitDashboardScreen> {
  List<Habit> _habits = [];
  Map<String, bool> _done = {};
  Map<String, int> _streaks = {};
  bool _loading = true;
  int _doneCount = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final habits = await HabitStorage.getHabits();
    final done = <String, bool>{};
    final streaks = <String, int>{};
    for (final habit in habits) {
      done[habit.id] = await HabitStorage.isDone(habit.id);
      streaks[habit.id] = await HabitStorage.streak(habit.id);
    }
    if (!mounted) return;
    setState(() {
      _habits = habits;
      _done = done;
      _streaks = streaks;
      _doneCount = done.values.where((value) => value).length;
      _loading = false;
    });
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
    await _load();
  }

  Future<void> _toggle(Habit habit) async {
    await HabitStorage.toggle(habit.id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My habits', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(onPressed: () => _open(const HabitStatisticsScreen()), icon: const Text('📈', style: TextStyle(fontSize: 21))),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _open(const HabitFormScreen()),
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        icon: const Text('＋', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
        label: const Text('New habit'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.green))
          : RefreshIndicator(
              onRefresh: _load,
              color: AppColors.green,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                children: [
                  Container(
                    padding: const EdgeInsets.all(21),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(colors: [Color(0xFF23865C), Color(0xFF145E42)]),
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('SMALL STEPS. BIG CHANGE.', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text('$_doneCount of ${_habits.length} habits done today', style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(value: _habits.isEmpty ? 0 : _doneCount / _habits.length, minHeight: 9, backgroundColor: Colors.white24, color: const Color(0xFFFFD28A)),
                      ),
                      const SizedBox(height: 8),
                      Text(_habits.isEmpty ? 'Start with one tiny habit.' : 'You are building a routine that lasts.', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  Row(children: [
                    Expanded(child: _quickLink('📅', 'Calendar', () => _open(const HabitCalendarScreen()))),
                    const SizedBox(width: 9),
                    Expanded(child: _quickLink('🔥', 'Streaks', () => _open(const HabitStreakScreen()))),
                    const SizedBox(width: 9),
                    Expanded(child: _quickLink('📊', 'Stats', () => _open(const HabitStatisticsScreen()))),
                  ]),
                  const SizedBox(height: 23),
                  const HabitSectionTitle('Your daily habits'),
                  if (_habits.isEmpty)
                    const HabitCard(child: Text('No habits yet. Add a small action you want to repeat.', style: TextStyle(color: AppColors.muted))),
                  ..._habits.map((habit) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: HabitCard(
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
                      child: Row(children: [
                        Text(habit.emoji, style: const TextStyle(fontSize: 27)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _open(HabitDetailsScreen(habit: habit)),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(habit.title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, decoration: _done[habit.id] == true ? TextDecoration.lineThrough : null)),
                              const SizedBox(height: 4),
                              Text('${habit.category}  •  🔥 ${_streaks[habit.id] ?? 0} day streak', style: const TextStyle(fontSize: 10, color: AppColors.muted)),
                            ]),
                          ),
                        ),
                        Checkbox(value: _done[habit.id] ?? false, activeColor: AppColors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)), onChanged: (_) => _toggle(habit)),
                      ]),
                    ),
                  )),
                  const SizedBox(height: 14),
                  const HabitSectionTitle('Challenges'),
                  HabitCard(child: Row(children: [
                    const Text('🏆', style: TextStyle(fontSize: 30)),
                    const SizedBox(width: 12),
                    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Daily & weekly challenges', style: TextStyle(fontWeight: FontWeight.w800)),
                      Text('Extra goals, progress and XP rewards', style: TextStyle(color: AppColors.muted, fontSize: 11)),
                    ])),
                    TextButton(onPressed: () => _open(const ChallengeDashboardScreen()), child: const Text('Explore')),
                  ])),
                ],
              ),
            ),
    );
  }

  Widget _quickLink(String emoji, String label, VoidCallback tap) {
    return GestureDetector(
      onTap: tap,
      child: HabitCard(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Column(children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }
}