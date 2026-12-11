import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key,required this.title,required this.child,this.subtitle});
  final String title;final String? subtitle;final Widget child;
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(title)),body:SafeArea(child:ListView(padding:const EdgeInsets.fromLTRB(20,8,20,28),children:[if(subtitle!=null)Padding(padding:const EdgeInsets.only(bottom:16),child:Text(subtitle!,style:const TextStyle(color:AppColors.muted,height:1.5))),child])));
}
class SettingsSection extends StatelessWidget {
  const SettingsSection(this.title,{super.key});final String title;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(top:22,bottom:10),child:Text(title.toUpperCase(),style:const TextStyle(color:AppColors.muted,fontSize:10,fontWeight:FontWeight.w800,letterSpacing:1.2)));
}
class SettingsTile extends StatelessWidget {
  const SettingsTile({super.key,required this.title,required this.subtitle,required this.emoji,required this.onTap,this.trailing});
  final String title,subtitle,emoji;final VoidCallback onTap;final Widget? trailing;
  @override Widget build(BuildContext context)=>Card(elevation:0,color:AppColors.card,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(17),side:const BorderSide(color:AppColors.border)),child:ListTile(onTap:onTap,contentPadding:const EdgeInsets.symmetric(horizontal:15,vertical:4),leading:Text(emoji,style:const TextStyle(fontSize:23)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:14)),subtitle:Text(subtitle,style:const TextStyle(color:AppColors.muted,fontSize:11)),trailing:trailing??const Text('›',style:TextStyle(fontSize:25,color:AppColors.muted))));
}
class SettingsChoice extends StatelessWidget {
  const SettingsChoice({super.key,required this.title,required this.value,required this.options,required this.onChanged});
  final String title,value;final List<String> options;final ValueChanged<String> onChanged;
  @override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.w700)),const SizedBox(height:9),Wrap(spacing:8,runSpacing:8,children:options.map((v)=>ChoiceChip(label:Text(v),selected:value==v,onSelected:(_)=>onChanged(v),selectedColor:AppColors.mint,side:BorderSide(color:value==v?AppColors.green:AppColors.border))).toList())]);
}
