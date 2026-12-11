import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class DailyGoalSettingsScreen extends StatefulWidget{const DailyGoalSettingsScreen({super.key});@override State<DailyGoalSettingsScreen> createState()=>_DailyGoalSettingsScreenState();}
class _DailyGoalSettingsScreenState extends State<DailyGoalSettingsScreen>{int goal=3;@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>goal=v['dailyGoal'] as int);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Daily goal',subtitle:'Choose how many quests you want to aim for each day.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('$goal quests per day',style:const TextStyle(fontSize:24,fontWeight:FontWeight.w800)),Slider(value:goal.toDouble(),min:1,max:10,divisions:9,label:'$goal',onChanged:(v)=>setState(()=>goal=v.round())),FilledButton(onPressed:()async{await SettingsStorage.setDailyGoal(goal);if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Daily goal saved.')));},child:const Text('Save daily goal'))]));}
