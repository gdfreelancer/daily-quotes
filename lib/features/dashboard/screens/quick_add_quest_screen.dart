import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../services/dashboard_storage.dart';
import '../widgets/dashboard_components.dart';
class QuickAddQuestScreen extends StatefulWidget { const QuickAddQuestScreen({super.key}); @override State<QuickAddQuestScreen> createState()=>_QuickAddQuestScreenState(); }
class _QuickAddQuestScreenState extends State<QuickAddQuestScreen> {
  final _controller = TextEditingController(); String _category = 'PERSONAL'; String _emoji = '✨'; bool _saving = false;
  @override void dispose(){_controller.dispose(); super.dispose();}
  Future<void> _save() async { final title = _controller.text.trim(); if(title.isEmpty){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter a quest name first.'))); return;} setState(()=>_saving=true); await DashboardStorage.addQuest(title,_category,_emoji); if(!mounted)return; Navigator.pop(context); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Add a quest',style: TextStyle(fontWeight: FontWeight.w800))), body: SafeArea(child: ListView(padding: const EdgeInsets.all(22), children: [
    const Text('MAKE IT YOURS',style: TextStyle(color: AppColors.muted,fontSize:10,letterSpacing:1.3,fontWeight:FontWeight.w800)), const SizedBox(height:8), const Text('What small win will you make today?',style: TextStyle(fontSize:23,fontWeight:FontWeight.w900)),
    const SizedBox(height:22), DashboardCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
      const Text('CHOOSE AN ICON',style:TextStyle(fontSize:10,fontWeight:FontWeight.w800,color:AppColors.muted)), const SizedBox(height:10), Wrap(spacing:8,children:['✨','🏃','📚','💧','🧘','🎨','🧹','💚'].map((e)=>ChoiceChip(label:Text(e,style:const TextStyle(fontSize:20)),selected:_emoji==e,onSelected:(_)=>setState(()=>_emoji=e),selectedColor:AppColors.mint)).toList()),
      const SizedBox(height:20), const Text('QUEST NAME',style:TextStyle(fontSize:10,fontWeight:FontWeight.w800,color:AppColors.muted)), const SizedBox(height:8), TextField(controller:_controller,maxLength:70,textCapitalization:TextCapitalization.sentences,decoration:const InputDecoration(hintText:'e.g. Go for a morning walk')),
      const SizedBox(height:8), const Text('CATEGORY',style:TextStyle(fontSize:10,fontWeight:FontWeight.w800,color:AppColors.muted)), const SizedBox(height:8), DropdownButtonFormField<String>(value:_category,decoration:const InputDecoration(),items:['PERSONAL','HEALTH','LEARNING','WELLNESS','PRODUCTIVITY'].map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(),onChanged:(v)=>setState(()=>_category=v??'PERSONAL')),
    ])), const SizedBox(height:20), FilledButton(onPressed:_saving?null:_save,style:FilledButton.styleFrom(backgroundColor:AppColors.green,minimumSize:const Size.fromHeight(54),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16))),child:Text(_saving?'Saving…':'Add to today’s quests')),
  ])));
}