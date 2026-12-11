import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class ImportDataScreen extends StatefulWidget{const ImportDataScreen({super.key});@override State<ImportDataScreen> createState()=>_ImportDataScreenState();}
class _ImportDataScreenState extends State<ImportDataScreen>{final c=TextEditingController();bool busy=false;@override void dispose(){c.dispose();super.dispose();}
Future<void> restore()async{setState(()=>busy=true);try{await SettingsStorage.importJson(c.text);if(!mounted)return;ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Backup imported. Restart the app to refresh all screens.')));Navigator.pop(context);}catch(e){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Import failed: $e')));}finally{if(mounted)setState(()=>busy=false);}}
@override Widget build(BuildContext context)=>SettingsPage(title:'Import data',subtitle:'Paste a JSON backup exported by Daily Quests. Matching local keys will be overwritten.',child:Column(children:[TextField(controller:c,maxLines:12,decoration:const InputDecoration(hintText:'Paste backup JSON here',alignLabelWithHint:true)),const SizedBox(height:14),FilledButton(onPressed:busy?null:restore,child:Text(busy?'Importing…':'Import backup'))]));}
