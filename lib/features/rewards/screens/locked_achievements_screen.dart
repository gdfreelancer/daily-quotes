import 'package:flutter/material.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';
import 'achievement_details_screen.dart';
class LockedAchievementsScreen extends StatefulWidget{const LockedAchievementsScreen({super.key});@override State<LockedAchievementsScreen> createState()=>_LockedAchievementsScreenState();}
class _LockedAchievementsScreenState extends State<LockedAchievementsScreen>{List<String> ids=[];@override void initState(){super.initState();_load();}Future<void> _load()async{final v=await ProgressionStorage.unlockedIds();if(mounted)setState(()=>ids=v);}
@override Widget build(BuildContext context){final items=ProgressionStorage.achievements.where((a)=>!ids.contains(a.id));return Scaffold(appBar:AppBar(title:const Text('Locked achievements')),body:ListView(padding:const EdgeInsets.all(20),children:items.map((a)=>RewardRow(emoji:'🔒',title:a.title,subtitle:a.requirement,trailing:'${a.rewardXp} XP',onTap:()=>Navigator.push(context,MaterialPageRoute<void>(builder:(_)=>AchievementDetailsScreen(achievement:a,unlocked:false))))).toList());}
}
