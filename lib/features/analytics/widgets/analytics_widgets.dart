import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../services/analytics_storage.dart';

class AnalyticsCard extends StatelessWidget {
  const AnalyticsCard({super.key,required this.child,this.padding=18});
  final Widget child;final double padding;
  @override Widget build(BuildContext context)=>Container(width:double.infinity,padding:EdgeInsets.all(padding),decoration:BoxDecoration(color:AppColors.card,borderRadius:BorderRadius.circular(19),border:Border.all(color:AppColors.border)),child:child);
}
class AnalyticsMetric extends StatelessWidget {
  const AnalyticsMetric({super.key,required this.emoji,required this.value,required this.label});
  final String emoji,value,label;
  @override Widget build(BuildContext context)=>AnalyticsCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(emoji,style:const TextStyle(fontSize:23)),const SizedBox(height:8),Text(value,style:const TextStyle(fontSize:23,fontWeight:FontWeight.w900)),const SizedBox(height:3),Text(label,style:const TextStyle(fontSize:10,color:AppColors.muted))]));
}
class AnalyticsSection extends StatelessWidget {
  const AnalyticsSection(this.title,{super.key});final String title;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(top:18,bottom:10),child:Text(title,style:const TextStyle(fontSize:15,fontWeight:FontWeight.w900)));
}
class AnalyticsBar extends StatelessWidget {
  const AnalyticsBar({super.key,required this.label,required this.value,required this.maxValue,this.trailing});
  final String label;final int value,maxValue;final String? trailing;
  @override Widget build(BuildContext context){final ratio=maxValue<=0?0.0:(value/maxValue).clamp(0.0,1.0).toDouble();return Padding(padding:const EdgeInsets.only(bottom:13),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Expanded(child:Text(label,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700))),Text(trailing??'$value',style:const TextStyle(fontSize:11,color:AppColors.muted,fontWeight:FontWeight.w800))]),const SizedBox(height:7),ClipRRect(borderRadius:BorderRadius.circular(20),child:LinearProgressIndicator(value:ratio,minHeight:8,backgroundColor:AppColors.mint,color:AppColors.green))]));}
}
class AnalyticsLoader extends StatefulWidget {
  const AnalyticsLoader({super.key,required this.builder});final Widget Function(BuildContext,AnalyticsSnapshot) builder;
  @override State<AnalyticsLoader> createState()=>_AnalyticsLoaderState();
}
class _AnalyticsLoaderState extends State<AnalyticsLoader>{late Future<AnalyticsSnapshot> future;@override void initState(){super.initState();future=AnalyticsStorage.load();}@override Widget build(BuildContext context)=>FutureBuilder<AnalyticsSnapshot>(future:future,builder:(context,s){if(s.connectionState!=ConnectionState.done)return const Center(child:CircularProgressIndicator(color:AppColors.green));if(s.hasError)return const Center(child:Text('Analytics could not be loaded.'));return s.data==null?const SizedBox():widget.builder(context,s.data!);});}

List<Widget> analyticsWeekdayBars(AnalyticsSnapshot data,DateTime now,{DateTime? start}){final from=start??DateTime(now.year,now.month,now.day).subtract(const Duration(days:6));final map=<String,int>{for(final d in ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'])d:0};for(var day=DateTime(from.year,from.month,from.day);!day.isAfter(now);day=day.add(const Duration(days:1))){final label=['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][day.weekday-1];map[label]=map[label]!+data.activitiesOn(day);}final max=map.values.fold<int>(1,(a,b)=>a>b?a:b);return map.entries.map((e)=>AnalyticsBar(label:e.key,value:e.value,maxValue:max)).toList();}
List<Widget> analyticsMonthBars(AnalyticsSnapshot data,DateTime now){final out=<Widget>[];var max=1;final values=<String,int>{};for(var m=1;m<=now.month;m++){final start=DateTime(now.year,m,1),end=DateTime(now.year,m+1,0);final v=data.activitiesBetween(start,end);values['${_analyticsMonthLabel(m)}']=v;if(v>max)max=v;}for(final e in values.entries){out.add(AnalyticsBar(label:e.key,value:e.value,maxValue:max));}return out;}
String _analyticsMonthLabel(int m)=>const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][m-1];
List<Widget> analyticsDailyBars(AnalyticsSnapshot data,DateTime now){final out=<Widget>[];var max=1;final values=<DateTime,int>{};for(var i=13;i>=0;i--){final d=DateTime(now.year,now.month,now.day).subtract(Duration(days:i));final v=data.activitiesOn(d);values[d]=v;if(v>max)max=v;}for(final e in values.entries){out.add(AnalyticsBar(label:'${e.key.day}/${e.key.month}',value:e.value,maxValue:max));}return out;}
List<Widget> analyticsXpBars(AnalyticsSnapshot data,DateTime now){final out=<Widget>[];var max=1;final values=<DateTime,int>{};for(var i=13;i>=0;i--){final d=DateTime(now.year,now.month,now.day).subtract(Duration(days:i));final v=data.xpOn(d);values[d]=v;if(v>max)max=v;}for(final e in values.entries){out.add(AnalyticsBar(label:'${e.key.day}/${e.key.month}',value:e.value,maxValue:max));}return out;}
List<Widget> analyticsCategoryBars(AnalyticsSnapshot data){final entries=data.categories.entries.toList()..sort((a,b)=>b.value.compareTo(a.value));final max=entries.isEmpty?1:entries.first.value;return entries.map((e)=>AnalyticsBar(label:e.key,value:e.value,maxValue:max)).toList();}
