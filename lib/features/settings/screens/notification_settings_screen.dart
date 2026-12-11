import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class NotificationSettingsScreen extends StatefulWidget{const NotificationSettingsScreen({super.key});@override State<NotificationSettingsScreen> createState()=>_NotificationSettingsScreenState();}
class _NotificationSettingsScreenState extends State<NotificationSettingsScreen>{bool enabled=false;@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>enabled=v['notifications'] as bool);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Notification settings',subtitle:'This stores your notification preference locally. Scheduled notification delivery is not implemented yet.',child:SwitchListTile(contentPadding:EdgeInsets.zero,title:const Text('Enable reminder preference',style:TextStyle(fontWeight:FontWeight.w700)),subtitle:const Text('Allow the app to treat reminders as enabled',style:TextStyle(color:Colors.grey)),value:enabled,onChanged:(v)async{setState(()=>enabled=v);await SettingsStorage.setNotifications(v);}));}
