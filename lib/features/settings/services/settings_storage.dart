import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/storage/local_store.dart';

class SettingsStorage {
  static const _accent='settings_accent',_cardStyle='settings_card_style',_language='settings_language',_reminder='settings_default_reminder',_reminderLead='settings_reminder_lead',_dailyGoal='settings_daily_goal',_customXp='settings_custom_xp',_streakGoal='settings_streak_goal',_notifications='notifications_enabled',_customCategories='settings_custom_categories';
  static const defaults=<String,Object>{'accent':'green','cardStyle':'comfortable','language':'English','defaultReminder':false,'reminderLead':15,'dailyGoal':3,'customXp':20,'streakGoal':7,'notifications':false,'customCategories':['Fitness','Learning','Wellness','Productivity','Health','Social']};
  static Future<Map<String,Object>> read() async {final p=await SharedPreferences.getInstance();final profile=await OnboardingStorage.readProfile();return {'accent':p.getString(_accent)??'green','cardStyle':p.getString(_cardStyle)??'comfortable','language':p.getString(_language)??'English','defaultReminder':p.getBool(_reminder)??false,'reminderLead':p.getInt(_reminderLead)??15,'dailyGoal':p.getInt(_dailyGoal)??(profile['target'] as int),'customXp':p.getInt(_customXp)??20,'streakGoal':p.getInt(_streakGoal)??7,'notifications':p.getBool(_notifications)??(profile['notifications'] as bool),'customCategories':p.getStringList(_customCategories)??List<String>.from(defaults['customCategories'] as List)};}
  static Future<void> setString(String key,String value) async {final p=await SharedPreferences.getInstance();await p.setString(key,value);}
  static Future<void> setBool(String key,bool value) async {final p=await SharedPreferences.getInstance();await p.setBool(key,value);}
  static Future<void> setInt(String key,int value) async {final p=await SharedPreferences.getInstance();await p.setInt(key,value);}
  static Future<void> setAccent(String v) async=>setString(_accent,v);
  static Future<void> setCardStyle(String v) async=>setString(_cardStyle,v);
  static Future<void> setLanguage(String v) async=>setString(_language,v);
  static Future<void> setDefaultReminder(bool v) async=>setBool(_reminder,v);
  static Future<void> setReminderLead(int v) async=>setInt(_reminderLead,v);
  static Future<void> setDailyGoal(int v) async {await setInt(_dailyGoal,v);await OnboardingStorage.saveDailyTarget(v);}
  static Future<void> setCustomXp(int v) async=>setInt(_customXp,v);
  static Future<void> setStreakGoal(int v) async=>setInt(_streakGoal,v);
  static Future<void> setNotifications(bool v) async {await setBool(_notifications,v);await OnboardingStorage.saveNotificationPreference(v);}
  static Future<List<String>> categories() async=>(await read())['customCategories'] as List<String>;
  static Future<String> cardStyle() async=>(await read())['cardStyle'] as String;
  static Future<void> saveCategories(List<String> v) async {final p=await SharedPreferences.getInstance();await p.setStringList(_customCategories,v);}
  static Future<String> exportJson() async {final p=await SharedPreferences.getInstance();final data=<String,Object?>{};for(final k in p.getKeys()){data[k]=p.get(k);}final database=await LocalStore.exportAll();return const JsonEncoder.withIndent('  ').convert({'format':'daily_quests_backup','version':2,'exportedAt':DateTime.now().toIso8601String(),'preferences':data,'database':database});}
  static Future<void> importJson(String raw) async {final decoded=jsonDecode(raw);if(decoded is! Map||decoded['format']!='daily_quests_backup'||decoded['preferences'] is! Map)throw const FormatException('This is not a Daily Quests backup.');final p=await SharedPreferences.getInstance();final values=Map<String,dynamic>.from(decoded['preferences'] as Map);for(final e in values.entries){final v=e.value;if(v is String){await p.setString(e.key,v);}else if(v is bool){await p.setBool(e.key,v);}else if(v is int){await p.setInt(e.key,v);}else if(v is double){await p.setDouble(e.key,v);}else if(v is List&&v.every((x)=>x is String)){await p.setStringList(e.key,List<String>.from(v));}}final database=decoded['database'];if(database is Map){await LocalStore.importAll(Map<String,Object?>.from(database));}else{await LocalStore.importAll(values.map((k,v)=>MapEntry(k,v as Object?)));}}
  static Future<int> storedKeyCount() async=>(await SharedPreferences.getInstance()).getKeys().length;
}
