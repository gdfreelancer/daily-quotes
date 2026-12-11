import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../rewards/services/progression_storage.dart';
import '../../quests/services/quest_storage.dart';
import '../../habits/services/habit_storage.dart';
import '../widgets/settings_widgets.dart';
class PlayerStatisticsScreen extends StatefulWidget{const PlayerStatisticsScreen({super.key});@override State<PlayerStatisticsScreen> createState()=>_PlayerStatisticsScreenState();}
class _PlayerStatisticsScreenState extends State<PlayerStatisticsScreen>{int xp=0,level=1,quests=0,habits=0,badges=0;@override void initState(){super.initState();_load();}Future<void> _load()async{final x=await ProgressionStorage.totalXp();final q=await QuestStorage.history();final h=await HabitStorage.getHabits();final b=await ProgressionStorage.unlockedIds();if(mounted)setState((){xp=x;level=ProgressionStorage.levelForXp(x);quests=q.length;habits=h.length;badges=b.length;});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Player statistics',subtitle:'A snapshot of the progress recorded on this device.',child:Column(children:[_metric('⭐','Level $level','Current player level'),_metric('⚡','$xp XP','Total experience points'),_metric('🎯','$quests','Completed quests'),_metric('🌱','$habits','Tracked habits'),_metric('🏅','$badges','Unlocked achievements')]));Widget _metric(String e,String v,String l)=>Card(elevation:0,color:AppColors.card,child:ListTile(leading:Text(e,style:const TextStyle(fontSize:26)),title:Text(v,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:18)),subtitle:Text(l,style:const TextStyle(color:AppColors.muted))));}
