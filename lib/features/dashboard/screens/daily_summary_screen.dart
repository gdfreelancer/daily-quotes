import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/daily_quest.dart';
import '../services/dashboard_storage.dart';
import '../../quests/models/quest.dart' as managed;
import '../../quests/services/quest_storage.dart';
import '../widgets/dashboard_components.dart';
class DailySummaryScreen extends StatefulWidget { const DailySummaryScreen({super.key}); @override State<DailySummaryScreen> createState()=>_DailySummaryScreenState(); }
class _DailySummaryScreenState extends State<DailySummaryScreen> {
  List<DailyQuest> _quests=[]; int _xp=0; int _streak=0;
  @override void initState(){super.initState();_load();}
  Future<void> _load()async{final all=await QuestStorage.getAll();final now=DateTime.now();final today=DateTime(now.year,now.month,now.day);final q=all.where((e)=>!DateTime(e.startDate.year,e.startDate.month,e.startDate.day).isAfter(today)&&!DateTime(e.dueDate.year,e.dueDate.month,e.dueDate.day).isBefore(today)&&e.status!=managed.QuestStatus.missed).map((e)=>DailyQuest(id:e.id,title:e.title,category:e.category,emoji:e.icon,isCompleted:e.status==managed.QuestStatus.completed,xp:e.xp)).toList();final x=await DashboardStorage.getTotalXp();final s=await DashboardStorage.getStreak();if(mounted)setState((){_quests=q;_xp=x;_streak=s;});}
  @override Widget build(BuildContext context){final done=_quests.where((q)=>q.isCompleted).length;return DetailScaffold(title:'Daily summary',subtitle:'Take a moment to recognise the effort you put in today. Every completed quest is progress.',child:Column(children:[
    DashboardCard(child:Column(children:[const Text('🌿',style:TextStyle(fontSize:48)),const SizedBox(height:8),Text(done==_quests.length&&_quests.isNotEmpty?'Wonderful work!':'You showed up today.',style:const TextStyle(fontSize:21,fontWeight:FontWeight.w900)),const SizedBox(height:5),Text('$done of ${_quests.length} quests completed',style:const TextStyle(color:AppColors.muted)),const SizedBox(height:16),LinearProgressIndicator(value:_quests.isEmpty?0:done/_quests.length,minHeight:9,color:AppColors.green,backgroundColor:AppColors.mint)])),
    const SizedBox(height:14),Row(children:[Expanded(child:DashboardCard(child:Column(children:[Text('$_xp',style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:AppColors.green)),const Text('Total XP',style:TextStyle(color:AppColors.muted,fontSize:11))]))),const SizedBox(width:10),Expanded(child:DashboardCard(child:Column(children:[Text('$_streak 🔥',style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:AppColors.green)),const Text('Day streak',style:TextStyle(color:AppColors.muted,fontSize:11))])))]),
    const SizedBox(height:14),..._quests.map((q)=>Padding(padding:const EdgeInsets.only(bottom:8),child:DashboardCard(child:Row(children:[Text(q.emoji,style:const TextStyle(fontSize:22)),const SizedBox(width:10),Expanded(child:Text(q.title,style:const TextStyle(fontWeight:FontWeight.w700))),Text(q.isCompleted?'DONE':'PENDING',style:TextStyle(fontSize:9,fontWeight:FontWeight.w900,color:q.isCompleted?AppColors.green:AppColors.muted))]))))
  ]));}
}