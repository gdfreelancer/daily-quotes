import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/quest_storage.dart';
class QuestHistoryScreen extends StatefulWidget{const QuestHistoryScreen({super.key});@override State<QuestHistoryScreen> createState()=>_QuestHistoryScreenState();}
class _QuestHistoryScreenState extends State<QuestHistoryScreen>{List<Map<String,Object?>> items=[];@override void initState(){super.initState();QuestStorage.history().then((v){if(mounted)setState(()=>items=v);});}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Quest history',style:TextStyle(fontWeight:FontWeight.w900))),body:items.isEmpty?const Center(child:Text('Completed quests will appear here.',style:TextStyle(color:AppColors.muted))):ListView.separated(padding:const EdgeInsets.all(18),itemCount:items.length,itemBuilder:(c,i){final q=items[i];final d=DateTime.parse(q['completedAt'] as String);return ListTile(leading:const Text('🏅',style:TextStyle(fontSize:25)),title:Text(q['title'] as String),subtitle:Text(d.day.toString()+'/'+d.month.toString()+'/'+d.year.toString()),trailing:Text('+ '+q['xp'].toString()+' XP',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900)));},separatorBuilder:(_,__)=>const Divider()));}

