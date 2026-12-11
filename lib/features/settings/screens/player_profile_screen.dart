import 'package:flutter/material.dart';
import '../../../core/storage/onboarding_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/settings_widgets.dart';
import 'edit_profile_screen.dart';
import 'avatar_selection_screen.dart';
import 'player_statistics_screen.dart';
import 'settings_dashboard_screen.dart';

class PlayerProfileScreen extends StatefulWidget {const PlayerProfileScreen({super.key});@override State<PlayerProfileScreen> createState()=>_PlayerProfileScreenState();}
class _PlayerProfileScreenState extends State<PlayerProfileScreen>{Map<String,Object> profile={};@override void initState(){super.initState();_load();}Future<void> _load()async{final p=await OnboardingStorage.readProfile();if(mounted)setState(()=>profile=p);}Future<void> _open(Widget w)async{await Navigator.push(context,MaterialPageRoute<void>(builder:(_)=>w));_load();}
@override Widget build(BuildContext context)=>SettingsPage(title:'Player profile',child:Column(children:[Container(width:double.infinity,padding:const EdgeInsets.all(22),decoration:BoxDecoration(color:AppColors.mint,borderRadius:BorderRadius.circular(22)),child:Column(children:[Text(profile['avatar'] as String? ??'🧭',style:const TextStyle(fontSize:58)),const SizedBox(height:8),Text(profile['name'] as String? ??'Adventurer',style:const TextStyle(fontSize:22,fontWeight:FontWeight.w800)),Text('Your adventure starts with one step',style:TextStyle(color:AppColors.muted))])),const SizedBox(height:12),SettingsTile(title:'Edit profile',subtitle:'Update your player name and personal details',emoji:'✏️',onTap:()=>_open(const EditProfileScreen())),SettingsTile(title:'Choose avatar',subtitle:'Pick the character that represents you',emoji:'🧑‍🚀',onTap:()=>_open(const AvatarSelectionScreen())),SettingsTile(title:'Player statistics',subtitle:'View your level, XP, streak and achievements',emoji:'📈',onTap:()=>_open(const PlayerStatisticsScreen())),SettingsTile(title:'Settings',subtitle:'Customize your Daily Quests experience',emoji:'⚙️',onTap:()=>_open(const SettingsDashboardScreen()))]));}
