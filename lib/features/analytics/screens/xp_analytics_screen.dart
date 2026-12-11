import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';

class XPAnalyticsScreen extends StatelessWidget{
 const XPAnalyticsScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('XP Analytics')),body:AnalyticsLoader(builder:(context,data){
 final now=DateTime.now();final start=DateTime(now.year,now.month,now.day).subtract(const Duration(days:29));final activities=data.activitiesBetween(start,now);final xp=data.xpBetween(start,now);
 return ListView(padding:const EdgeInsets.all(20),children:[
  AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('XP ANALYTICS',style:TextStyle(fontSize:10,letterSpacing:1.3,color:AppColors.muted,fontWeight:FontWeight.w900)),const SizedBox(height:8),Text('$activities',style:const TextStyle(fontSize:32,fontWeight:FontWeight.w900)),const Text('activities in this period',style:TextStyle(color:AppColors.muted,fontSize:11)),const SizedBox(height:12),Text('+ $xp XP recorded',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))])),
  const AnalyticsSection('XP overview'),AnalyticsMetric(emoji:'⚡',value:'${data.totalXp}',label:'Current total XP'),AnalyticsMetric(emoji:'📈',value:'$xp',label:'Net XP in this period'),const AnalyticsSection('XP by day • last 14 days'),...analyticsXpBars(data,now),const AnalyticsSection('Recent XP entries'),...data.xpHistory.take(15).map((e)=>ListTile(dense:true,leading:const Text('⚡'),title:Text(e['description'] as String? ?? 'XP activity',style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700)),subtitle:Text(e['source'] as String? ?? '',style:const TextStyle(fontSize:10,color:AppColors.muted)),trailing:Text('${(e['amount'] as int? ?? 0)>=0?'+':''}${e['amount']} XP',style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900))))
 ]);
 }));
}
