import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../../features/quests/models/quest.dart';
import '../../features/quests/services/quest_storage.dart';

class NotificationService {
  NotificationService._();
  static final _plugin=FlutterLocalNotificationsPlugin();
  static bool _initialized=false;
  static Future<void> initialize() async {
    if(_initialized)return;
    tzdata.initializeTimeZones();
    try{final zone=await FlutterTimezone.getLocalTimezone();tz.setLocalLocation(tz.getLocation(zone.identifier));}catch(_){tz.setLocalLocation(tz.getLocation('UTC'));}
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
  static Future<void> cancelQuest(String id) async {await initialize();await _plugin.cancel(_id(id));}
  static Future<void> reconcileReminders() async {
    await initialize();await _plugin.cancelAll();
    final prefs=await SharedPreferences.getInstance();if(prefs.getBool('notifications_enabled')!=true)return;
    final quests=await QuestStorage.getAll();for(final quest in quests){await scheduleQuest(quest);}
  }
}
