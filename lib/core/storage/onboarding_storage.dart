import 'package:shared_preferences/shared_preferences.dart';

class OnboardingStorage {
  static const _name = 'player_name', _avatar = 'player_avatar', _goals = 'player_goals', _interests = 'player_interests', _target = 'daily_quest_target', _notifications = 'notifications_enabled', _completed = 'onboarding_completed';
  static Future<void> saveProfile({required String name, required String avatar}) async { final p = await SharedPreferences.getInstance(); await p.setString(_name, name); await p.setString(_avatar, avatar); }
  static Future<void> saveGoals(List<String> values) async { final p = await SharedPreferences.getInstance(); await p.setStringList(_goals, values); }
  static Future<void> saveInterests(List<String> values) async { final p = await SharedPreferences.getInstance(); await p.setStringList(_interests, values); }
  static Future<void> saveDailyTarget(int value) async { final p = await SharedPreferences.getInstance(); await p.setInt(_target, value); }
  static Future<void> saveNotificationPreference(bool value) async { final p = await SharedPreferences.getInstance(); await p.setBool(_notifications, value); }
  static Future<void> complete() async { final p = await SharedPreferences.getInstance(); await p.setBool(_completed, true); }
  static Future<bool> isCompleted() async { final p = await SharedPreferences.getInstance(); return p.getBool(_completed) ?? false; }
  static Future<Map<String, Object>> readProfile() async {
    final p = await SharedPreferences.getInstance();
    return {'name': p.getString(_name) ?? 'Adventurer', 'avatar': p.getString(_avatar) ?? '🧭', 'goals': p.getStringList(_goals) ?? <String>[], 'interests': p.getStringList(_interests) ?? <String>[], 'target': p.getInt(_target) ?? 3, 'notifications': p.getBool(_notifications) ?? false};
  }
}
