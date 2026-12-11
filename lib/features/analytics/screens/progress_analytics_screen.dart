import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';

class ProgressAnalyticsScreen extends StatelessWidget{
 const ProgressAnalyticsScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Progress Analytics')),body:AnalyticsLoader(builder:(context,data){
 final now=DateTime.now();final start=DateTime(now.year,now.month,now.day).subtract(const Duration(days:29));final activities=data.activitiesBetween(start,now);final xp=data.xpBetween(start,now);
 return ListView(padding:const EdgeInsets.all(20),children:[
  AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('PROGRESS ANALYTICS',style:TextStyle(fontSize:10,letterSpacing:1.3,color:AppColors.muted,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('$activities',style:const TextStyle(fontSize:32,fontWeight:FontWeight.w900)),const Text('activities in this period',style:TextStyle(color:AppColors.muted,fontSize:11)),const SizedBox(height:12),Text('+ $xp XP recorded',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))])),
  const AnalyticsSection('Your progress'),AnalyticsMetric(emoji:'📈',value:'${(activities/30).toStringAsFixed(1)}',label:'Average activities per day • last 30 days'),AnalyticsMetric(emoji:'✅',value:'${(data.questCompletionRate*100).round()}%',label:'Quest completion rate'),AnalyticsMetric(emoji:'📆',value:'${data.mostProductiveDay}',label:'Most productive date'),AnalyticsMetric(emoji:'🔥',value:'${data.bestStreak}',label:'Longest activity streak'),AnalyticsMetric(emoji:'🗓️',value:'${data.activityDays}',label:'Days with recorded activity'),const AnalyticsSection('Most productive weekday'),...analyticsWeekdayBars(data,now)
 ]);
 }));
}
