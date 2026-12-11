import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';

class ExportDataScreen extends StatefulWidget {
  const ExportDataScreen({super.key});
  @override State<ExportDataScreen> createState()=>_ExportDataScreenState();
}
class _ExportDataScreenState extends State<ExportDataScreen> {
  String data='';
  bool loading=true,saving=false;
  @override void initState(){super.initState();_load();}
  Future<void> _load() async {final value=await SettingsStorage.exportJson();if(mounted)setState((){data=value;loading=false;});}
  Future<void> _saveFile() async {
    if(loading||saving)return;
    setState(()=>saving=true);
    try {
      final uri=await FilePicker.saveFile(dialogTitle:'Save Daily Quests backup',fileName:'daily-quests-backup.json',bytes:Uint8List.fromList(utf8.encode(data)));
      if(mounted&&uri!=null)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Backup saved: ${uri.path}')));
    } catch(e) {
      if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Could not save backup: $e')));
    } finally {if(mounted)setState(()=>saving=false);}
  }
  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text:data));
    if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Backup JSON copied.')));
  }
  @override Widget build(BuildContext context)=>SettingsPage(
    title:'Export data',
    subtitle:'Save a complete JSON backup of your profile, preferences, quests, habits, XP history and achievements to a location you choose.',
    child:Column(children:[
      if(loading)const CircularProgressIndicator() else Container(width:double.infinity,padding:const EdgeInsets.all(14),decoration:BoxDecoration(border:Border.all(color:Colors.grey.shade300),borderRadius:BorderRadius.circular(12)),child:SelectableText(data,maxLines:10)),
      const SizedBox(height:14),
      FilledButton.icon(onPressed:loading||saving?null:_saveFile,icon:const Icon(Icons.save_alt),label:Text(saving?'Saving…':'Save backup file')),
      TextButton.icon(onPressed:loading?null:_copy,icon:const Icon(Icons.copy),label:const Text('Copy backup JSON')),
    ]),
  );
}
