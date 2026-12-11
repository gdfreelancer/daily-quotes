import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class ExportDataScreen extends StatefulWidget{const ExportDataScreen({super.key});@override State<ExportDataScreen> createState()=>_ExportDataScreenState();}
class _ExportDataScreenState extends State<ExportDataScreen>{String data='';bool loading=true;@override void initState(){super.initState();_load();}Future<void> _load()async{final v=await SettingsStorage.exportJson();if(mounted)setState((){data=v;loading=false;});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Export data',subtitle:'Your backup contains the app preferences and locally stored quest, habit, XP and profile data.',child:Column(children:[if(loading)const CircularProgressIndicator()else TextField(controller:TextEditingController(text:data),readOnly:true,maxLines:12,decoration:const InputDecoration(border:OutlineInputBorder())),const SizedBox(height:14),FilledButton.icon(onPressed:loading?null:()async{await Clipboard.setData(ClipboardData(text:data));if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Backup JSON copied.')));},icon:const Icon(Icons.copy),label:const Text('Copy backup JSON'))]));}
