import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';

class WeeklyOverviewScreen extends StatelessWidget{
 const WeeklyOverviewScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Weekly Overview')),body:AnalyticsLoader(builder:(context,data){
 final now=DateTime.now();final start=DateTime(now.year,now.month,now.day).subtract(const Duration(days:6));final activities=data.activitiesBetween(start,now);final xp=data.xpBetween(start,now);
 return ListView(padding:const EdgeInsets.all(20),children:[
  AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('WEEKLY OVERVIEW',style:TextStyle(fontSize:10,letterSpacing:1.3,color:AppColors.muted,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('$activities',style:const TextStyle(fontSize:32,fontWeight:FontWeight.w900)),const Text('activities in this period',style:TextStyle(color:AppColors.muted,fontSize:11)),const SizedBox(height:12),Text('+ $xp XP recorded',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))])),
  const AnalyticsSection('Daily activity'),...analyticsWeekdayBars(data,now),const AnalyticsSection('Weekly summary'),AnalyticsMetric(emoji:'🎯',value:'${data.completedQuests}',label:'All-time quests completed'),AnalyticsMetric(emoji:'🌱',value:'${data.completedHabits}',label:'All-time habit check-ins')
 ]);
 }));
}
