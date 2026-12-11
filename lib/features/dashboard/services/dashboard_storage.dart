import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/daily_quest.dart';
import '../../../core/storage/onboarding_storage.dart';

class DashboardStorage {
  static const _questsKey = 'dashboard_quests';
  static const _dayKey = 'dashboard_day';
  static const _xpKey = 'player_total_xp';
  static const _streakKey = 'player_current_streak';
  static const _streakDayKey = 'player_last_streak_day';
  static String _today() { final d = DateTime.now(); return '${d.year}-${d.month}-${d.day}'; }

  static Future<List<DailyQuest>> _starterQuests() async {
    final profile = await OnboardingStorage.readProfile();
    final target = (profile['target'] as int).clamp(1, 10).toInt();
    const templates = [
      DailyQuest(id: 'move', title: 'Move your body for 20 minutes', category: 'HEALTH', emoji: '🏃', xp: 25),
      DailyQuest(id: 'read', title: 'Read 10 pages', category: 'LEARNING', emoji: '📚', xp: 20),
      DailyQuest(id: 'water', title: 'Drink 6 glasses of water', category: 'WELLNESS', emoji: '💧', xp: 15),
      DailyQuest(id: 'stretch', title: 'Stretch for five minutes', category: 'HEALTH', emoji: '🧘', xp: 15),
      DailyQuest(id: 'journal', title: 'Write down one thing you are grateful for', category: 'PERSONAL', emoji: '✍️', xp: 20),
      DailyQuest(id: 'tidy', title: 'Tidy one small space', category: 'PRODUCTIVITY', emoji: '🧹', xp: 20),
      DailyQuest(id: 'learn', title: 'Learn one new thing', category: 'LEARNING', emoji: '💡', xp: 20),
      DailyQuest(id: 'connect', title: 'Reach out to someone you care about', category: 'PERSONAL', emoji: '💚', xp: 20),
      DailyQuest(id: 'breathe', title: 'Take a mindful breathing break', category: 'WELLNESS', emoji: '🌿', xp: 15),
      DailyQuest(id: 'plan', title: 'Plan tomorrow’s top priority', category: 'PRODUCTIVITY', emoji: '📝', xp: 20),
    ];
    return templates.take(target).toList();
  }

  static Future<List<DailyQuest>> getQuests() async {
    final p = await SharedPreferences.getInstance();
    if (p.getString(_dayKey) != _today()) {
      await p.setString(_dayKey, _today());
      final starters = await _starterQuests();
      await p.setString(_questsKey, jsonEncode(starters.map((e) => e.toMap()).toList()));
    }
    final raw = p.getString(_questsKey);
    if (raw == null) {
      final initial = await _starterQuests();
      await _save(initial);
      return initial;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => DailyQuest.fromMap(Map<String, Object?>.from(e as Map))).toList();
  }

  static Future<void> _save(List<DailyQuest> quests) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_questsKey, jsonEncode(quests.map((e) => e.toMap()).toList()));
  }

  static Future<void> addQuest(String title, String category, String emoji) async {
    final quests = await getQuests();
    quests.add(DailyQuest(id: DateTime.now().microsecondsSinceEpoch.toString(), title: title, category: category, emoji: emoji, xp: 20));
    await _save(quests);
  }

  static Future<void> toggleQuest(String id) async {
    final quests = await getQuests();
    final index = quests.indexWhere((e) => e.id == id);
    if (index < 0) return;
    final wasCompleted = quests[index].isCompleted;
    quests[index] = quests[index].copyWith(isCompleted: !wasCompleted);
    await _save(quests);
    final p = await SharedPreferences.getInstance();
    final current = p.getInt(_xpKey) ?? 0;
    await p.setInt(_xpKey, (current + (wasCompleted ? -quests[index].xp : quests[index].xp)).clamp(0, 1 << 30).toInt());
    if (!wasCompleted && quests.every((e) => e.isCompleted)) {
      final today = _today();
      if (p.getString(_streakDayKey) != today) {
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        final yesterdayKey = '${yesterday.year}-${yesterday.month}-${yesterday.day}';
        final previousDay = p.getString(_streakDayKey);
        final nextStreak = previousDay == yesterdayKey ? (p.getInt(_streakKey) ?? 0) + 1 : 1;
        await p.setInt(_streakKey, nextStreak);
        await p.setString(_streakDayKey, today);
      }
    }
  }

  static Future<int> getTotalXp() async => (await SharedPreferences.getInstance()).getInt(_xpKey) ?? 0;
  static Future<int> getStreak() async => (await SharedPreferences.getInstance()).getInt(_streakKey) ?? 0;
}