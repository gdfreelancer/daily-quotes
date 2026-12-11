import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class XpSettingsScreen extends StatefulWidget{const XpSettingsScreen({super.key});@override State<XpSettingsScreen> createState()=>_XpSettingsScreenState();}
class _XpSettingsScreenState extends State<XpSettingsScreen>{int xp=20;@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>xp=v['customXp'] as int);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'XP preferences',subtitle:'Set the suggested XP value used when you create a custom quest. You can still change XP on each quest.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('$xp XP',style:const TextStyle(fontSize:24,fontWeight:FontWeight.w800)),Slider(value:xp.toDouble(),min:1,max:1000,divisions:99,label:'$xp',onChanged:(v)=>setState(()=>xp=v.round())),FilledButton(onPressed:()async{await SettingsStorage.setCustomXp(xp);if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Default XP saved.')));},child:const Text('Save XP preference'))]));}
