import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';

class ImportDataScreen extends StatefulWidget {
  const ImportDataScreen({super.key});
  @override State<ImportDataScreen> createState()=>_ImportDataScreenState();
}
class _ImportDataScreenState extends State<ImportDataScreen> {
  final c=TextEditingController();
  bool busy=false;
  @override void dispose(){c.dispose();super.dispose();}
  Future<void> _pickFile() async {
    try {
      final file=await FilePicker.pickFile(type:FileType.custom,allowedExtensions:['json']);
      if(file==null)return;
      final bytes=await file.readAsBytes();
      final value=utf8.decode(bytes);
      if(mounted)setState(()=>c.text=value);
    } catch(e) {
      if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Could not read backup file: $e')));
    }
  }
  Future<void> restore() async {
    if(busy)return;
    setState(()=>busy=true);
    try {
      await SettingsStorage.importJson(c.text);
      if(!mounted)return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Backup restored. Restart Daily Quests to refresh every screen and reminder.')));
      Navigator.pop(context);
    } catch(e) {
      if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Import failed: $e')));
    } finally {if(mounted)setState(()=>busy=false);}
  }
  @override Widget build(BuildContext context)=>SettingsPage(
    title:'Import data',
    subtitle:'Choose a Daily Quests JSON backup file or paste its contents below. Restoring replaces matching local data.',
    child:Column(children:[
      OutlinedButton.icon(onPressed:busy?_null:_pickFile,icon:const Icon(Icons.folder_open),label:const Text('Choose backup file')),
      const SizedBox(height:12),
      TextField(controller:c,maxLines:10,decoration:const InputDecoration(hintText:'Paste backup JSON here',alignLabelWithHint:true)),
      const SizedBox(height:14),
      FilledButton(onPressed:busy||c.text.trim().isEmpty?null:restore,child:Text(busy?'Restoring…':'Restore backup')),
    ]),
  );
  VoidCallback? get _null=>null;
}
