import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../models/daily_quest.dart';
import '../services/dashboard_storage.dart';
import '../../quests/models/quest.dart' as managed;
import '../../quests/services/quest_storage.dart';
import '../widgets/dashboard_components.dart';
import 'daily_progress_details_screen.dart';
import 'streak_details_screen.dart';
import 'daily_summary_screen.dart';
import '../../quests/screens/quest_management_screen.dart';
import '../../quests/screens/quest_form_screen.dart';
import '../../habits/screens/habit_dashboard_screen.dart';
import '../../habits/screens/challenge_dashboard_screen.dart';
import '../../rewards/screens/rewards_dashboard_screen.dart';
import '../../rewards/screens/level_up_screen.dart';
import '../../rewards/services/progression_storage.dart';
import '../../analytics/screens/analytics_dashboard_screen.dart';
import '../../settings/screens/player_profile_screen.dart';
import '../../settings/screens/settings_dashboard_screen.dart';
import '../../settings/services/settings_storage.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});
  @override State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}
class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  List<DailyQuest> _quests = []; String _name = 'Adventurer'; String _avatar = '🧭'; int _xp = 0; int _streak = 0; int _dailyGoal = 3; int _streakGoal = 7; bool _loading = true;
  int get _done => _quests.where((q) => q.isCompleted).length;
  double get _progress => _quests.isEmpty ? 0 : _done / _quests.length;

  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final profile = await OnboardingStorage.readProfile();
    final preferences = await SettingsStorage.read();
    final allManaged = await QuestStorage.getAll();
    await ProgressionStorage.xpHistory();
    await ProgressionStorage.unlockedIds();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final quests = allManaged.where((q) => q.status != managed.QuestStatus.missed && !DateTime(q.startDate.year, q.startDate.month, q.startDate.day).isAfter(today) && !DateTime(q.dueDate.year, q.dueDate.month, q.dueDate.day).isBefore(today)).map((q) => DailyQuest(id: q.id, title: q.title, category: q.category, emoji: q.icon, isCompleted: q.status == managed.QuestStatus.completed, xp: q.xp)).toList();
    final xp = await DashboardStorage.getTotalXp(); final streak = await DashboardStorage.getStreak();
    if (!mounted) return;
    setState(() { _name = profile['name'] as String; _avatar = profile['avatar'] as String; _quests = quests; _xp = xp; _streak = streak; _dailyGoal = preferences['dailyGoal'] as int; _streakGoal = preferences['streakGoal'] as int; _loading = false; });
  }
  Future<void> _toggle(DailyQuest quest) async { final before=await ProgressionStorage.totalXp(); if (quest.isCompleted) { await QuestStorage.restore(quest.id); } else { await QuestStorage.complete(quest.id); } await _load(); final after=await ProgressionStorage.totalXp(); if(after>before&&ProgressionStorage.levelForXp(after)>ProgressionStorage.levelForXp(before)&&mounted){await _open(LevelUpScreen(level:ProgressionStorage.levelForXp(after)));} }
  Future<void> _open(Widget page) async { await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)); await _load(); }
  String get _date { final d = DateTime.now(); const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec']; const days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun']; return '${days[d.weekday-1]}, ${months[d.month-1]} ${d.day}'; }

  @override Widget build(BuildContext context) {
    final level = (_xp ~/ 100) + 1; final levelXp = _xp % 100;
    return Scaffold(
      body: SafeArea(child: _loading ? const Center(child: CircularProgressIndicator(color: AppColors.green)) : RefreshIndicator(
        color: AppColors.green, onRefresh: _load,
        child: ListView(padding: const EdgeInsets.fromLTRB(22, 14, 22, 30), children: [
          Row(children: [
            Container(width: 50, height: 50, alignment: Alignment.center, decoration: const BoxDecoration(color: AppColors.mint, shape: BoxShape.circle), child: Text(_avatar, style: const TextStyle(fontSize: 27))),
            const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('YOUR DAILY ADVENTURE', style: TextStyle(fontSize: 9, letterSpacing: 1.3, color: AppColors.muted, fontWeight: FontWeight.w800)),
              Text('Hey, $_name 👋', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ])),
            IconButton(onPressed: () => _open(const PlayerProfileScreen()), icon: const Text('👤', style: TextStyle(fontSize: 22)), tooltip: 'Player profile'),
            IconButton(onPressed: () => _open(const SettingsDashboardScreen()), icon: const Text('⚙️', style: TextStyle(fontSize: 21)), tooltip: 'Settings'),
            IconButton(onPressed: () => _open(const DailySummaryScreen()), icon: const Text('📊', style: TextStyle(fontSize: 23)), tooltip: 'Daily summary'),
          ]),
          const SizedBox(height: 24),
          Row(children: [const Text('TODAY', style: TextStyle(fontSize: 10, letterSpacing: 1.4, color: AppColors.muted, fontWeight: FontWeight.w800)), const Spacer(), Text(_date, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600))]),
          const SizedBox(height: 13),
          GestureDetector(onTap: () => _open(const RewardsDashboardScreen()), child: Container(padding: const EdgeInsets.all(21), decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), gradient: const LinearGradient(colors: [Color(0xFF23865C), Color(0xFF145E42)], begin: Alignment.topLeft, end: Alignment.bottomRight)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [const Expanded(child: Text('YOUR ADVENTURE LEVEL', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800))), Text('LEVEL $level', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900))]),
            const SizedBox(height: 9), const Text('Every small win\nadds up.', style: TextStyle(color: Colors.white, fontSize: 26, height: 1.15, fontWeight: FontWeight.w800)),
            const SizedBox(height: 17), ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: levelXp / 100, minHeight: 8, backgroundColor: Colors.white24, color: const Color(0xFFFFD28A))),
            const SizedBox(height: 8), Row(children: [Text('$levelXp / 100 XP to next level', style: const TextStyle(color: Colors.white70, fontSize: 11)), const Spacer(), Text('$_xp total XP', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))]),
          ]))),
          const SizedBox(height: 20),
          GestureDetector(onTap: () => _open(DailyProgressDetailsScreen(quests: _quests)), child: DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [const Expanded(child: Text('TODAY’S PROGRESS', style: TextStyle(fontSize: 10, letterSpacing: 1.2, color: AppColors.muted, fontWeight: FontWeight.w800))), Text('${(_progress*100).round()}%', style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w900, fontSize: 20))]),
            const SizedBox(height: 12), ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: _progress, minHeight: 10, backgroundColor: AppColors.mint, color: AppColors.green)),
            const SizedBox(height: 12), Row(children: [Text('$_done completed', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)), const Spacer(), Text('${_quests.length-_done} remaining', style: const TextStyle(color: AppColors.muted, fontSize: 12))]),
          ]))),
          const SizedBox(height: 22),
          SectionHeading('Your daily quests', action: 'Manage all', onTap: () => _open(const QuestManagementScreen())),
          Text('Daily target: $_dailyGoal quests', style: const TextStyle(color: AppColors.muted, fontSize: 11)),
          const SizedBox(height: 8),
          ..._quests.take(3).map((q) => Padding(padding: const EdgeInsets.only(bottom: 9), child: DashboardCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13), child: Row(children: [
            Text(q.emoji, style: const TextStyle(fontSize: 25)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(q.title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, decoration: q.isCompleted ? TextDecoration.lineThrough : null, color: q.isCompleted ? AppColors.muted : AppColors.ink)),
              const SizedBox(height: 4), Text('${q.category}  •  +${q.xp} XP', style: const TextStyle(color: AppColors.muted, fontSize: 9, letterSpacing: .6)),
            ])),
            Checkbox(value: q.isCompleted, activeColor: AppColors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)), onChanged: (_) => _toggle(q)),
          ])))),
          OutlinedButton(onPressed: () => _open(const QuestFormScreen()), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('＋', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)), SizedBox(width: 8), Text('Add a quest')]), style: OutlinedButton.styleFrom(foregroundColor: AppColors.green, side: const BorderSide(color: AppColors.green), padding: const EdgeInsets.symmetric(vertical: 13), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)))), 
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: GestureDetector(onTap: () => _open(StreakDetailsScreen(streak: _streak)), child: DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('🔥', style: TextStyle(fontSize: 25)), const SizedBox(height: 8), Text('$_streak day streak', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)), const SizedBox(height: 3), const Text('Goal: $_streakGoal consecutive days', style: TextStyle(fontSize: 10, color: AppColors.muted))])))),
            const SizedBox(width: 12), Expanded(child: GestureDetector(onTap: () => _open(const ChallengeDashboardScreen()), child: DashboardCard(child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('🌟', style: TextStyle(fontSize: 25)), SizedBox(height: 8), Text('Daily challenge', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)), SizedBox(height: 3), Text('Try something extra', style: TextStyle(fontSize: 10, color: AppColors.muted))])))),
          ]),
          const SizedBox(height: 18),
          GestureDetector(onTap: () => _open(const HabitDashboardScreen()), child: DashboardCard(child: Row(children: [
            const Text('🌱', style: TextStyle(fontSize: 29)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Build better habits', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              SizedBox(height: 3),
              Text('Track routines, streaks and weekly goals', style: TextStyle(fontSize: 10, color: AppColors.muted)),
            ])),
            const Icon(Icons.chevron_right, color: AppColors.muted),
          ]))),
          const SizedBox(height: 10),
          GestureDetector(onTap: () => _open(const AnalyticsDashboardScreen()), child: DashboardCard(child: Row(children: [
            const Text('📊', style: TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Progress & analytics', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              SizedBox(height: 3),
              Text('Explore your calendar, trends and activity insights', style: TextStyle(fontSize: 10, color: AppColors.muted)),
            ])),
            const Text('›', style: TextStyle(fontSize: 25, color: AppColors.green)),
          ]))),
          const SizedBox(height: 10),
          GestureDetector(onTap: () => _open(const RewardsDashboardScreen()), child: DashboardCard(child: Row(children: [
            const Text('🏆', style: TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Rewards & achievements', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              SizedBox(height: 3),
              Text('Explore XP, levels, badges and milestones', style: TextStyle(fontSize: 10, color: AppColors.muted)),
            ])),
            const Text('›', style: TextStyle(fontSize: 25, color: AppColors.green)),
          ]))),
          const SizedBox(height: 20),
          SectionHeading('Recent wins', action: 'View summary', onTap: () => _open(const DailySummaryScreen())),
          DashboardCard(child: Row(children: [const Text('🏅', style: TextStyle(fontSize: 29)), const SizedBox(width: 12), Expanded(child: Text(_done > 0 ? 'You completed $_done quest${_done == 1 ? '' : 's'} today. That deserves a little celebration!' : 'Your next achievement is one small action away.', style: const TextStyle(fontSize: 12, height: 1.4, fontWeight: FontWeight.w600)))])),
        ]),
      )),
    );
  }
}