import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
import 'language_selection_screen.dart';
class GeneralSettingsScreen extends StatefulWidget{const GeneralSettingsScreen({super.key});@override State<GeneralSettingsScreen> createState()=>_GeneralSettingsScreenState();}
class _GeneralSettingsScreenState extends State<GeneralSettingsScreen>{String language='English';@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>language=v['language'] as String);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'General settings',child:Column(children:[SettingsTile(title:'Language',subtitle:'Current preference: $language',emoji:'🌐',onTap:()async{await Navigator.push(context,MaterialPageRoute<void>(builder:(_)=>const LanguageSelectionScreen()));final v=await SettingsStorage.read();if(mounted)setState(()=>language=v['language'] as String);}),const SettingsTileInfo()]));}
class SettingsTileInfo extends StatelessWidget{const SettingsTileInfo({super.key});@override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.only(top:16),child:Text('Language selection is saved on this device. Full interface translation is not yet available.',style:TextStyle(color:Colors.grey,height:1.5)));}
