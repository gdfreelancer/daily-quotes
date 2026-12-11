import 'package:flutter/material.dart';
import '../widgets/settings_widgets.dart';
import 'theme_selection_screen.dart';
import 'quest_preferences_screen.dart';
import 'notification_settings_screen.dart';
import 'reminder_management_screen.dart';
import 'daily_goal_settings_screen.dart';
import 'xp_settings_screen.dart';
import 'streak_settings_screen.dart';
import 'general_settings_screen.dart';
import 'data_management_screen.dart';
import 'about_app_screen.dart';
import 'privacy_policy_screen.dart';
import 'feedback_screen.dart';
import 'rate_app_screen.dart';
class SettingsDashboardScreen extends StatelessWidget{const SettingsDashboardScreen({super.key});void open(BuildContext c,Widget w)=>Navigator.push(c,MaterialPageRoute<void>(builder:(_)=>w));@override Widget build(BuildContext context)=>SettingsPage(title:'Settings',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const SettingsSection('Personalize'),SettingsTile(title:'Theme & appearance',subtitle:'Light accent colors and quest card style',emoji:'🎨',onTap:()=>open(context,const ThemeSelectionScreen())),SettingsTile(title:'Quest preferences',subtitle:'Categories and default quest options',emoji:'🎯',onTap:()=>open(context,const QuestPreferencesScreen())),const SettingsSection('Goals & reminders'),SettingsTile(title:'Notification settings',subtitle:'Choose whether reminders are enabled',emoji:'🔔',onTap:()=>open(context,const NotificationSettingsScreen())),SettingsTile(title:'Reminder management',subtitle:'Default reminder and advance notice',emoji:'⏰',onTap:()=>open(context,const ReminderManagementScreen())),SettingsTile(title:'Daily goal settings',subtitle:'Set your preferred daily quest target',emoji:'🌞',onTap:()=>open(context,const DailyGoalSettingsScreen())),SettingsTile(title:'XP settings',subtitle:'Choose a default custom quest XP value',emoji:'⚡',onTap:()=>open(context,const XpSettingsScreen())),SettingsTile(title:'Streak settings',subtitle:'Set a personal streak milestone',emoji:'🔥',onTap:()=>open(context,const StreakSettingsScreen())),const SettingsSection('App'),SettingsTile(title:'General & language',subtitle:'Language and general preferences',emoji:'🌐',onTap:()=>open(context,const GeneralSettingsScreen())),SettingsTile(title:'Data management',subtitle:'Back up or restore your local app data',emoji:'💾',onTap:()=>open(context,const DataManagementScreen())),SettingsTile(title:'About Daily Quests',subtitle:'App version and project information',emoji:'ℹ️',onTap:()=>open(context,const AboutAppScreen())),SettingsTile(title:'Privacy policy',subtitle:'How this offline app handles your data',emoji:'🛡️',onTap:()=>open(context,const PrivacyPolicyScreen())),SettingsTile(title:'Feedback',subtitle:'Share feedback about your experience',emoji:'💬',onTap:()=>open(context,const FeedbackScreen())),SettingsTile(title:'Rate app',subtitle:'Leave a rating when a store listing is available',emoji:'⭐',onTap:()=>open(context,const RateAppScreen()))]));}
