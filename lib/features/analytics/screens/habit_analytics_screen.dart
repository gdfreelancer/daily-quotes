import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';

class HabitAnalyticsScreen extends StatelessWidget{
 const HabitAnalyticsScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Habit Analytics')),body:AnalyticsLoader(builder:(context,data){
 final now=DateTime.now();final start=DateTime(now.year,now.month,now.day).subtract(const Duration(days:29));final activities=data.activitiesBetween(start,now);final xp=data.xpBetween(start,now);
 return ListView(padding:const EdgeInsets.all(20),children:[
  AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('HABIT ANALYTICS',style:TextStyle(fontSize:10,letterSpacing:1.3,color:AppColors.muted,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('$activities',style:const TextStyle(fontSize:32,fontWeight:FontWeight.w900)),const Text('activities in this period',style:TextStyle(color:AppColors.muted,fontSize:11)),const SizedBox(height:12),Text('+ $xp XP recorded',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))])),
  const AnalyticsSection('Habit totals'),AnalyticsMetric(emoji:'🌱',value:'${data.habits.length}',label:'Active habits'),AnalyticsMetric(emoji:'✅',value:'${data.completedHabits}',label:'Total habit check-ins'),...data.habits.map((h){final dates=data.habitDates[h.id]??[];final rate=(dates.where((d)=>!d.isBefore(start)).length/30*100).clamp(0,100).round();return Padding(padding:const EdgeInsets.only(bottom:10),child:AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('${h.emoji}  ${h.title}',style:const TextStyle(fontWeight:FontWeight.w900)),const SizedBox(height:8),AnalyticsBar(label:'30-day completion',value:rate,maxValue:100,trailing:'$rate%'),Text('${dates.length} total check-ins • target ${h.targetPerWeek}/week',style:const TextStyle(color:AppColors.muted,fontSize:10))])));})
 ]);
 }));
}
