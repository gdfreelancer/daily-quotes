import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/analytics_storage.dart';
import '../widgets/analytics_widgets.dart';
import 'calendar_dashboard_screen.dart';
import 'weekly_overview_screen.dart';
import 'monthly_overview_screen.dart';
import 'yearly_overview_screen.dart';
import 'progress_analytics_screen.dart';
import 'quest_statistics_screen.dart';
import 'habit_analytics_screen.dart';
import 'streak_history_screen.dart';
import 'xp_analytics_screen.dart';
import 'category_analytics_screen.dart';
import 'daily_history_screen.dart';

class AnalyticsDashboardScreen extends StatelessWidget {
 const AnalyticsDashboardScreen({super.key});
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Progress & analytics',style:TextStyle(fontWeight:FontWeight.w900))),body:AnalyticsLoader(builder:(context,data)=>ListView(padding:const EdgeInsets.fromLTRB(20,8,20,28),children:[
  const Text('Your journey, in perspective',style:TextStyle(fontSize:23,fontWeight:FontWeight.w900)),const SizedBox(height:5),const Text('A clear picture of the effort you have put in.',style:TextStyle(color:AppColors.muted,fontSize:12)),const SizedBox(height:18),
  Row(children:[Expanded(child:AnalyticsMetric(emoji:'🎯',value:'${data.completedQuests}',label:'Quests completed')),const SizedBox(width:10),Expanded(child:AnalyticsMetric(emoji:'🌱',value:'${data.completedHabits}',label:'Habit check-ins'))]),const SizedBox(height:10),
  Row(children:[Expanded(child:AnalyticsMetric(emoji:'🔥',value:'${data.currentActivityStreak}',label:'Current streak')),const SizedBox(width:10),Expanded(child:AnalyticsMetric(emoji:'⚡',value:'${data.totalXp}',label:'Total XP'))]),
  const AnalyticsSection('Your reports'),
  _tile(context,'🗓️','Calendar dashboard','Explore activity by day and month',const CalendarDashboardScreen()),
  _tile(context,'📅','Daily history','Review your activity on a selected date',const DailyHistoryScreen()),
  _tile(context,'📈','Weekly overview','Your last seven days at a glance',const WeeklyOverviewScreen()),
  _tile(context,'🗓️','Monthly overview','Monthly totals and daily consistency',const MonthlyOverviewScreen()),
  _tile(context,'🌍','Yearly overview','A year of quests, habits and XP',const YearlyOverviewScreen()),
  _tile(context,'✨','Progress analytics','Completion rate and productive patterns',const ProgressAnalyticsScreen()),
  _tile(context,'🎯','Quest statistics','Created, completed and missed quests',const QuestStatisticsScreen()),
  _tile(context,'🌿','Habit analytics','Check-ins, goals and habit consistency',const HabitAnalyticsScreen()),
  _tile(context,'🔥','Streak history','Current and longest activity streaks',const StreakHistoryScreen()),
  _tile(context,'⚡','XP analytics','XP earned over time and reward sources',const XpAnalyticsScreen()),
  _tile(context,'🏷️','Category analytics','Discover your most completed categories',const CategoryAnalyticsScreen()),
 ])));
 static Widget _tile(BuildContext context,String emoji,String title,String subtitle,Widget page)=>Padding(padding:const EdgeInsets.only(bottom:9),child:Material(color:AppColors.card,borderRadius:BorderRadius.circular(16),child:ListTile(leading:Text(emoji,style:const TextStyle(fontSize:23)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:13)),subtitle:Text(subtitle,style:const TextStyle(fontSize:10,color:AppColors.muted)),trailing:const Text('›',style:TextStyle(fontSize:25,color:AppColors.muted)),onTap:()=>Navigator.push(context,MaterialPageRoute<void>(builder:(_)=>page)))));
}
