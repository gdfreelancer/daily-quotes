import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';

class QuestStatisticsScreen extends StatelessWidget{
 const QuestStatisticsScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Quest Statistics')),body:AnalyticsLoader(builder:(context,data){
 final now=DateTime.now();final start=DateTime(2000);final activities=data.activitiesBetween(start,now);final xp=data.xpBetween(start,now);
 return ListView(padding:const EdgeInsets.all(20),children:[
  AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('QUEST STATISTICS',style:TextStyle(fontSize:10,letterSpacing:1.3,color:AppColors.muted,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('$activities',style:const TextStyle(fontSize:32,fontWeight:FontWeight.w900)),const Text('activities in this period',style:TextStyle(color:AppColors.muted,fontSize:11)),const SizedBox(height:12),Text('+ $xp XP recorded',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))])),
  const AnalyticsSection('Quest totals'),AnalyticsMetric(emoji:'➕',value:'${data.quests.length}',label:'Currently tracked quests'),AnalyticsMetric(emoji:'✅',value:'${data.completedQuests}',label:'Completed occurrences'),AnalyticsMetric(emoji:'⏰',value:'${data.missedQuests}',label:'Currently missed quests'),AnalyticsMetric(emoji:'📝',value:'${data.activeQuests}',label:'Active quests'),const AnalyticsSection('Completion trend • last 30 days'),...analyticsDailyBars(data,now)
 ]);
 }));
}
