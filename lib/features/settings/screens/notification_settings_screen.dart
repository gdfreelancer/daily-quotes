import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../../../core/notifications/notification_service.dart';
import '../../quests/services/quest_storage.dart';
import '../../habits/services/habit_storage.dart';
import '../widgets/settings_widgets.dart';
class NotificationSettingsScreen extends StatefulWidget{const NotificationSettingsScreen({super.key});@override State<NotificationSettingsScreen> createState()=>_NotificationSettingsScreenState();}
class _NotificationSettingsScreenState extends State<NotificationSettingsScreen>{bool enabled=false;@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>enabled=v['notifications'] as bool);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Notification settings',subtitle:'This stores your notification preference locally. Quest and daily habit reminders are scheduled locally on this device.',child:SwitchListTile(contentPadding:EdgeInsets.zero,title:const Text('Enable reminder preference',style:TextStyle(fontWeight:FontWeight.w700)),subtitle:const Text('Allow the app to treat reminders as enabled',style:TextStyle(color:Colors.grey)),value:enabled,onChanged:(v)async{if(v){final granted=await NotificationService.requestPermission();if(!granted){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Allow notifications in Android settings to enable reminders.')));return;}}setState(()=>enabled=v);await SettingsStorage.setNotifications(v);final habits=await HabitStorage.getHabits();final completed=await HabitStorage.completedTodayIds();await NotificationService.reconcileReminders(await QuestStorage.getAll(),habits,completedHabitIds:completed);}));}
