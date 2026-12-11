import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class RewardCard extends StatelessWidget {
  const RewardCard({super.key,required this.child,this.padding=const EdgeInsets.all(16)});
  final Widget child; final EdgeInsets padding;
  @override Widget build(BuildContext context)=>Container(padding:padding,decoration:BoxDecoration(color:AppColors.card,borderRadius:BorderRadius.circular(18),border:Border.all(color:AppColors.border)),child:child);
}
class RewardHeading extends StatelessWidget {
  const RewardHeading(this.text,{super.key});
  final String text;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:10,top:7),child:Text(text.toUpperCase(),style:const TextStyle(fontSize:10,letterSpacing:1.2,fontWeight:FontWeight.w900,color:AppColors.muted)));
}
class RewardRow extends StatelessWidget {
  const RewardRow({super.key,required this.emoji,required this.title,required this.subtitle,required this.trailing,required this.onTap});
  final String emoji,title,subtitle,trailing;final VoidCallback onTap;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:9),child:RewardCard(child:InkWell(onTap:onTap,child:Row(children:[Text(emoji,style:const TextStyle(fontSize:27)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:13)),const SizedBox(height:3),Text(subtitle,style:const TextStyle(color:AppColors.muted,fontSize:10))])),Text(trailing,style:const TextStyle(color:AppColors.green,fontWeight:FontWeight.w900,fontSize:11))]))));
}
