import 'dart:convert';
import '../../../core/storage/local_store.dart';
import '../../../core/utils/local_date.dart';
import '../models/daily_quest.dart';
import '../../../core/storage/onboarding_storage.dart';

class DashboardStorage {
  static const _questsKey = 'dashboard_quests';
  static const _dayKey = 'dashboard_day';
  static const _xpKey = 'player_total_xp';
  static const _streakKey = 'player_current_streak';
  static const _streakDayKey = 'player_last_streak_day';
  static String _today() => LocalDate.key(DateTime.now());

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
    final p = await LocalStore.getInstance();
    if (LocalDate.normalizeKey(p.getString(_dayKey)) != _today()) {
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
    final p = await LocalStore.getInstance();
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
    final p = await LocalStore.getInstance();
    await p.recordXpEvent(eventId:wasCompleted?'dashboard_undo_${id}_${_today()}':'dashboard_${id}_${_today()}',amount:wasCompleted?-quests[index].xp:quests[index].xp,source:wasCompleted?'Undo':'Quest',description:quests[index].title);
    if (!wasCompleted && quests.every((e) => e.isCompleted)) {
      final today = _today();
      if (p.getString(_streakDayKey) != today) {
        final yesterday = LocalDate.addDays(DateTime.now(),-1);
        final yesterdayKey = LocalDate.key(yesterday);
        final previousDay = LocalDate.normalizeKey(p.getString(_streakDayKey));
        final nextStreak = previousDay == yesterdayKey ? (p.getInt(_streakKey) ?? 0) + 1 : 1;
        await p.setInt(_streakKey, nextStreak);
        await p.setString(_streakDayKey, today);
      }
    }
  }

  static Future<int> getTotalXp() async => (await LocalStore.getInstance()).getInt(_xpKey) ?? 0;
  static Future<int> getStreak() async => (await LocalStore.getInstance()).getInt(_streakKey) ?? 0;
}