import '../../quests/models/quest.dart';
import '../../quests/services/quest_storage.dart';
import '../../habits/models/habit.dart';
import '../../habits/services/habit_storage.dart';
import '../../rewards/services/progression_storage.dart';
import '../../dashboard/services/dashboard_storage.dart';
import '../../../core/utils/local_date.dart';

class AnalyticsSnapshot {
  const AnalyticsSnapshot({required this.quests,required this.questHistory,required this.createdQuestCount,required this.habits,required this.habitDates,required this.xpHistory,required this.totalXp,required this.currentStreak,required this.dailyQuestCounts,required this.dailyHabitCounts,required this.dailyXp,required this.categories});
  final List<Quest> quests;final int createdQuestCount;
  final List<Map<String,Object?>> questHistory,xpHistory;
  final List<Habit> habits;
  final Map<String,List<DateTime>> habitDates;
  final int totalXp,currentStreak;
  final Map<String,int> dailyQuestCounts,dailyHabitCounts,dailyXp,categories;
  int get completedQuests=>questHistory.length;
  int get missedQuests=>quests.where((q)=>q.status==QuestStatus.missed).length;
  int get activeQuests=>quests.where((q)=>q.status==QuestStatus.active).length;
  int get completedHabits=>habitDates.values.fold<int>(0,(a,b)=>a+b.length);
  double get questCompletionRate {final total=completedQuests+activeQuests+missedQuests;return total==0?0:completedQuests/total;}
  String get mostCompletedCategory {if(categories.isEmpty)return 'No data';final best=categories.entries.reduce((a,b)=>a.value>=b.value?a:b);return best.key;}
  String get mostProductiveDay {if(activityDates.isEmpty)return 'No activity yet';final best=activityDates.reduce((a,b)=>activitiesOn(a)>=activitiesOn(b)?a:b);return '${best.day}/${best.month}/${best.year}';}
  int get currentActivityStreak {final keys=activityDates.map(HabitStorage.dayKey).toSet();var cursor=DateTime.now();if(!keys.contains(HabitStorage.dayKey(cursor)))cursor=LocalDate.addDays(cursor,-1);var run=0;while(keys.contains(HabitStorage.dayKey(cursor))){run++;cursor=cursor.subtract(const Duration(days:1));}return run;}
  String get mostProductiveWeekday {final counts=weekdayCounts();if(counts.values.every((v)=>v==0))return 'Not enough data';return counts.entries.reduce((a,b)=>a.value>=b.value?a:b).key;}
  int get activityDays=>{...dailyQuestCounts.keys,...dailyHabitCounts.keys}.where((k)=>(dailyQuestCounts[k]??0)+(dailyHabitCounts[k]??0)>0).length;
  int get bestStreak {
    final days=activityDates.toList()..sort();
    var best=0,run=0;DateTime? previous;
    for(final day in days){if(previous!=null&&LocalDate.key(day)==LocalDate.key(LocalDate.addDays(previous,1))){run++;}else{run=1;}if(run>best)best=run;previous=day;}
    return best;
  }
  Set<DateTime> get activityDates {
    final keys={...dailyQuestCounts.keys,...dailyHabitCounts.keys};
    return keys.where((k)=>(dailyQuestCounts[k]??0)+(dailyHabitCounts[k]??0)>0).map(DateTime.parse).toSet();
  }
  int activitiesOn(DateTime day)=>(dailyQuestCounts[HabitStorage.dayKey(day)]??0)+(dailyHabitCounts[HabitStorage.dayKey(day)]??0);
  int xpOn(DateTime day)=>dailyXp[HabitStorage.dayKey(day)]??0;
  int activitiesBetween(DateTime start,DateTime end) {
    var total=0;for(var d=DateTime(start.year,start.month,start.day);!d.isAfter(end);d=d.add(const Duration(days:1))){total+=activitiesOn(d);}return total;
  }
  int xpBetween(DateTime start,DateTime end) {
    var total=0;for(var d=DateTime(start.year,start.month,start.day);!d.isAfter(end);d=d.add(const Duration(days:1))){total+=xpOn(d);}return total;
  }
  Map<String,int> weekdayCounts() {
    const labels=['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];final result={for(final d in labels)d:0};
    for(final entry in dailyQuestCounts.entries){final date=DateTime.tryParse(entry.key);if(date!=null)result[labels[date.weekday-1]]=result[labels[date.weekday-1]]!+entry.value;}
    for(final entry in dailyHabitCounts.entries){final date=DateTime.tryParse(entry.key);if(date!=null)result[labels[date.weekday-1]]=result[labels[date.weekday-1]]!+entry.value;}
    return result;
  }
}

class AnalyticsStorage {
  static Future<AnalyticsSnapshot> load() async {
    await QuestStorage.markOverdueAsMissed();
    final quests=await QuestStorage.getAll();
    final questHistory=await QuestStorage.history();
    final questEvents=await QuestStorage.events();
    final habits=await HabitStorage.getHabits();
    final dates=<String,List<DateTime>>{};
    final dailyHabits=<String,int>{};
    for(final habit in habits){final completed=await HabitStorage.datesFor(habit.id);dates[habit.id]=completed;for(final day in completed){final key=HabitStorage.dayKey(day);dailyHabits[key]=(dailyHabits[key]??0)+1;}}
    final dailyQuests=<String,int>{};
    final categories=<String,int>{};
    final byId={for(final q in quests)q.id:q};
    for(final entry in questHistory){
      final date=DateTime.tryParse(entry['completedAt'] as String? ?? '');
      if(date!=null){final key=HabitStorage.dayKey(date);dailyQuests[key]=(dailyQuests[key]??0)+1;}
      final category=entry['category'] as String? ?? byId[entry['questId']]?.category ?? 'Other';
      categories[category]=(categories[category]??0)+1;
    }
    final xpHistory=await ProgressionStorage.xpHistory();
    final dailyXp=<String,int>{};
    for(final entry in xpHistory){final date=DateTime.tryParse(entry['date'] as String? ?? '');if(date!=null){final key=HabitStorage.dayKey(date);dailyXp[key]=(dailyXp[key]??0)+(entry['amount'] as int? ?? 0);}}
    return AnalyticsSnapshot(quests:quests,questHistory:questHistory,createdQuestCount:questEvents.where((e)=>e['type']=='created').length,habits:habits,habitDates:dates,xpHistory:xpHistory,totalXp:await ProgressionStorage.totalXp(),currentStreak:await DashboardStorage.getStreak(),dailyQuestCounts:dailyQuests,dailyHabitCounts:dailyHabits,dailyXp:dailyXp,categories:categories);
  }
}
