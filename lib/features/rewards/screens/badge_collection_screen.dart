import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/progression_storage.dart';
import '../widgets/reward_widgets.dart';
class BadgeCollectionScreen extends StatefulWidget{const BadgeCollectionScreen({super.key});@override State<BadgeCollectionScreen> createState()=>_BadgeCollectionScreenState();}
class _BadgeCollectionScreenState extends State<BadgeCollectionScreen>{List<String> ids=[];@override void initState(){super.initState();_load();}Future<void> _load()async{final v=await ProgressionStorage.unlockedIds();if(mounted)setState(()=>ids=v);}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Badge collection')),body:GridView.count(padding:const EdgeInsets.all(20),crossAxisCount:2,childAspectRatio:1.12,crossAxisSpacing:10,mainAxisSpacing:10,children:ProgressionStorage.achievements.map((a){final open=ids.contains(a.id);return RewardCard(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text(open?a.emoji:'🔒',style:const TextStyle(fontSize:39)),const SizedBox(height:8),Text(a.title,textAlign:TextAlign.center,style:const TextStyle(fontWeight:FontWeight.w900)),Text(open?'Unlocked':'Locked',style:TextStyle(fontSize:10,color:open?AppColors.green:AppColors.muted))]));}).toList());}
}
