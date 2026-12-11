import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../quests/services/quest_storage.dart';
import '../../habits/services/habit_storage.dart';
import '../../dashboard/services/dashboard_storage.dart';

class LevelMilestone {
  const LevelMilestone(this.level, this.title, this.emoji);
  final int level;
  final String title, emoji;
}

class Achievement {
  const Achievement({required this.id, required this.title, required this.description, required this.emoji, required this.requirement, required this.rewardXp});
  final String id, title, description, emoji, requirement;
  final int rewardXp;
}

class ProgressionStorage {
  static const xpKey = 'player_total_xp';
  static const _xpHistoryKey = 'player_xp_history_v1';
  static const _rewardHistoryKey = 'player_reward_history_v1';
  static const _unlockedKey = 'player_unlocked_achievements_v1';
  static const milestones = <LevelMilestone>[
    LevelMilestone(1, 'Beginner', '🌱'),
    LevelMilestone(5, 'Explorer', '🧭'),
    LevelMilestone(10, 'Adventurer', '⚔️'),
    LevelMilestone(20, 'Champion', '🏅'),
    LevelMilestone(30, 'Master', '👑'),
    LevelMilestone(50, 'Legend', '🌟'),
    LevelMilestone(100, 'Grandmaster', '🏆'),
  ];
  static const achievements = <Achievement>[
    Achievement(id:'first_step',title:'First Step',description:'Complete your first quest or habit check-in.',emoji:'👣',requirement:'Complete 1 activity',rewardXp:25),
    Achievement(id:'early_bird',title:'Early Bird',description:'Complete a quest before 9:00 AM.',emoji:'🌅',requirement:'Complete a quest before 9 AM',rewardXp:30),
    Achievement(id:'consistent',title:'Consistent',description:'Build a three-day activity streak.',emoji:'🔥',requirement:'Reach a 3-day streak',rewardXp:50),
    Achievement(id:'dedicated',title:'Dedicated',description:'Keep your activity streak alive for seven days.',emoji:'💪',requirement:'Reach a 7-day streak',rewardXp:100),
    Achievement(id:'quest_master',title:'Quest Master',description:'Complete 25 quests.',emoji:'🗡️',requirement:'Complete 25 quests',rewardXp:150),
    Achievement(id:'perfect_week',title:'Perfect Week',description:'Check in on a habit every day for seven consecutive days.',emoji:'✨',requirement:'Complete a habit check-in for 7 consecutive days',rewardXp:120),
    Achievement(id:'legend',title:'Legend',description:'Reach player level 50.',emoji:'🌟',requirement:'Reach level 50',rewardXp:500),
  ];

  static int levelForXp(int xp) => (xp ~/ 100) + 1;
  static int xpIntoLevel(int xp) => xp % 100;
  static int xpForNextLevel(int xp) => 100 - xpIntoLevel(xp);
  static LevelMilestone? milestoneFor(int level) {
    LevelMilestone? result;
    for (final item in milestones) { if (level >= item.level) result = item; }
    return result;
  }
  static LevelMilestone? nextMilestone(int level) {
    for (final item in milestones) { if (item.level > level) return item; }
    return null;
  }
  static Future<int> totalXp() async => (await SharedPreferences.getInstance()).getInt(xpKey) ?? 0;

  static Future<void> recordXp({required int amount, required String source, required String description}) async {
    if (amount == 0) return;
    final p = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final oldXp = p.getInt(xpKey) ?? 0;
    final newXp = (oldXp + amount).clamp(0, 1 << 30).toInt();
    await p.setInt(xpKey, newXp);
    final oldLevel = levelForXp(oldXp);
    final newLevel = levelForXp(newXp);
    if (newLevel > oldLevel) {
      final rank = milestoneFor(newLevel);
      await _rewardEvent('level', rank != null && rank.level == newLevel ? rank.title : 'Level $newLevel', rank?.emoji ?? '⬆️', 0);
    }
    final emoji = amount < 0 ? '↩️' : source == 'Quest' ? '🎯' : source == 'Challenge' ? '🏆' : source == 'Achievement' ? '🏅' : '⚡';
    await _rewardEvent(source.toLowerCase(), description, emoji, amount);
    final history = List<Map<String,Object?>>.from((jsonDecode(p.getString(_xpHistoryKey) ?? '[]') as List).map((e)=>Map<String,Object?>.from(e as Map)));
    history.insert(0, {'id':now.microsecondsSinceEpoch.toString(),'amount':amount,'source':source,'description':description,'date':now.toIso8601String()});
    await p.setString(_xpHistoryKey,jsonEncode(history.take(1000).toList()));
  }

  static Future<List<Map<String,Object?>>> xpHistory() async {
    final p=await SharedPreferences.getInstance();
    final raw=p.getString(_xpHistoryKey);
    if(raw==null){
      final legacy=await QuestStorage.history();
      final migrated=legacy.map((e)=>{'id':'legacy_${e['questId']}_${e['completedAt']}','amount':e['xp'] as int? ?? 0,'source':'Quest','description':e['title'] as String? ?? 'Completed quest','date':e['completedAt'] as String? ?? DateTime.now().toIso8601String()}).toList();
      await p.setString(_xpHistoryKey,jsonEncode(migrated));
      return migrated;
    }
    return (jsonDecode(raw) as List).map((e)=>Map<String,Object?>.from(e as Map)).toList();
  }
  static Future<List<Map<String,Object?>>> rewardHistory() async {
    final p=await SharedPreferences.getInstance();
    return (jsonDecode(p.getString(_rewardHistoryKey)??'[]') as List).map((e)=>Map<String,Object?>.from(e as Map)).toList();
  }
  static Future<void> _rewardEvent(String type,String title,String emoji,int xp) async {
    final p=await SharedPreferences.getInstance();
    final list=List<Map<String,Object?>>.from((jsonDecode(p.getString(_rewardHistoryKey)??'[]') as List).map((e)=>Map<String,Object?>.from(e as Map)));
    list.insert(0,{'type':type,'title':title,'emoji':emoji,'xp':xp,'date':DateTime.now().toIso8601String()});
    await p.setString(_rewardHistoryKey,jsonEncode(list.take(1000).toList()));
  }
  static Future<List<String>> unlockedIds() async {
    final p=await SharedPreferences.getInstance();
    final stored=p.getStringList(_unlockedKey)??[];
    final xp=await totalXp();
    final quests=await QuestStorage.history();
    final habits=await HabitStorage.getHabits();
    var activityCount=quests.length;
    final dates=<String>{};
    for(final habit in habits){final completed=await HabitStorage.datesFor(habit.id);activityCount+=completed.length;dates.addAll(completed.map(HabitStorage.dayKey));}
    final habitStreak=habits.isEmpty?0:(await Future.wait(habits.map((h)=>HabitStorage.streak(h.id)))).fold<int>(0,(a,b)=>a>b?a:b);final streak=habitStreak>(await DashboardStorage.getStreak())?habitStreak:await DashboardStorage.getStreak();
    final early=quests.any((q){final d=DateTime.tryParse(q['completedAt'] as String? ?? '');return d!=null&&d.hour<9;});
    var perfectWeek=false;final today=DateTime.now();for(var i=0;i<7;i++){if(!dates.contains(HabitStorage.dayKey(DateTime(today.year,today.month,today.day).subtract(Duration(days:i))))){perfectWeek=false;break;}perfectWeek=true;}
    final level=levelForXp(xp);
    final checks=<String,bool>{
      'first_step':activityCount>0,
      'early_bird':early,
      'consistent':streak>=3,
      'dedicated':streak>=7,
      'quest_master':quests.length>=25,
      'perfect_week':perfectWeek,
      'legend':level>=50,
    };
    var changed=false;
    for(final achievement in achievements){if(checks[achievement.id]==true&&!stored.contains(achievement.id)){stored.add(achievement.id);changed=true;await recordXp(amount:achievement.rewardXp,source:'Achievement',description:achievement.title);}}
    if(changed)await p.setStringList(_unlockedKey,stored);
    return stored;
  }
  static Future<List<Map<String,Object?>>> unlockedRewards() async => rewardHistory();
}
