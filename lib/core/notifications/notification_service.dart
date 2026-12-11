import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../../features/quests/models/quest.dart';
import '../../features/habits/models/habit.dart';

class NotificationService {
  NotificationService._();
  static final _plugin=FlutterLocalNotificationsPlugin();
  static bool _initialized=false;
  static Future<void> initialize() async {
    if(_initialized)return;
    tzdata.initializeTimeZones();
    try{final String zone=await FlutterTimezone.getLocalTimezone();tz.setLocalLocation(tz.getLocation(zone));}catch(_){tz.setLocalLocation(tz.getLocation('UTC'));}
    await _plugin.initialize(const InitializationSettings(android:AndroidInitializationSettings('@mipmap/ic_launcher')));
    _initialized=true;
  }
  static Future<bool> requestPermission() async {
    await initialize();
    final android=_plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await android?.requestNotificationsPermission()??false;
  }
  static int _id(String value)=>value.codeUnits.fold<int>(17,(a,b)=>(a*31+b)&0x7fffffff);
  static Future<void> scheduleQuest(Quest quest) async {
    await initialize();
    await _plugin.cancel(_id(quest.id));
    final prefs=await SharedPreferences.getInstance();
    if(prefs.getBool('notifications_enabled')!=true||!quest.reminderEnabled||quest.status!=QuestStatus.active||quest.reminderTime.isEmpty)return;
    final parts=quest.reminderTime.split(':');if(parts.length!=2)return;
    final hour=int.tryParse(parts[0]),minute=int.tryParse(parts[1]);
    if(hour==null||minute==null||hour<0||hour>23||minute<0||minute>59)return;
    final date=DateTime(quest.dueDate.year,quest.dueDate.month,quest.dueDate.day,hour,minute);
    if(!date.isAfter(DateTime.now()))return;
    final scheduled=tz.TZDateTime.from(date,tz.local);
    const details=NotificationDetails(android:AndroidNotificationDetails('quest_reminders','Quest reminders',channelDescription:'Reminders for scheduled quests',importance:Importance.high,priority:Priority.high));
    await _plugin.zonedSchedule(_id(quest.id),'Quest reminder: ${quest.title}','It is time for your quest. Tap to review your progress.',scheduled,details,androidScheduleMode:AndroidScheduleMode.inexactAllowWhileIdle,payload:quest.id);
  }
  static Future<void> scheduleHabit(Habit habit,{bool skipToday=false}) async {
    await initialize();
    final id=_id('habit_${habit.id}');
    await _plugin.cancel(id);
    final prefs=await SharedPreferences.getInstance();
    if(prefs.getBool('notifications_enabled')!=true||habit.reminderTime.isEmpty)return;
    final parts=habit.reminderTime.split(':');if(parts.length!=2)return;
    final hour=int.tryParse(parts[0]),minute=int.tryParse(parts[1]);
    if(hour==null||minute==null||hour<0||hour>23||minute<0||minute>59)return;
    final now=tz.TZDateTime.now(tz.local);
    var scheduled=tz.TZDateTime(tz.local,now.year,now.month,now.day,hour,minute);
    if(skipToday||!scheduled.isAfter(now))scheduled=scheduled.add(const Duration(days:1));
    const details=NotificationDetails(android:AndroidNotificationDetails('habit_reminders','Habit reminders',channelDescription:'Daily reminders for your habits',importance:Importance.defaultImportance,priority:Priority.defaultPriority));
    await _plugin.zonedSchedule(id,'Habit reminder: ${habit.title}','A small habit check-in keeps your progress moving.',scheduled,details,androidScheduleMode:AndroidScheduleMode.inexactAllowWhileIdle,matchDateTimeComponents:DateTimeComponents.time,payload:'habit:${habit.id}');
  }
  static Future<void> cancelQuest(String id) async {await initialize();await _plugin.cancel(_id(id));}
  static Future<void> cancelHabit(String id) async {await initialize();await _plugin.cancel(_id('habit_$id'));}
  static Future<void> reconcileReminders(List<Quest> quests,List<Habit> habits,{Set<String> completedHabitIds=const {}}) async {
    await initialize();await _plugin.cancelAll();
    final prefs=await SharedPreferences.getInstance();if(prefs.getBool('notifications_enabled')!=true)return;
    for(final quest in quests){await scheduleQuest(quest);}
    for(final habit in habits){await scheduleHabit(habit,skipToday:completedHabitIds.contains(habit.id));}
  }
}
