import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
import 'export_data_screen.dart';
import 'import_data_screen.dart';
class DataManagementScreen extends StatefulWidget{const DataManagementScreen({super.key});@override State<DataManagementScreen> createState()=>_DataManagementScreenState();}
class _DataManagementScreenState extends State<DataManagementScreen>{int count=0;@override void initState(){super.initState();SettingsStorage.storedKeyCount().then((v){if(mounted)setState(()=>count=v);});}
void open(Widget w)=>Navigator.push(context,MaterialPageRoute<void>(builder:(_)=>w));@override Widget build(BuildContext context)=>SettingsPage(title:'Data management',subtitle:'Your quests, habits, profile and progress are stored locally on this device.',child:Column(children:[Card(elevation:0,child:ListTile(leading:const Text('💾',style:TextStyle(fontSize:26)),title:Text('$count local preference records'),subtitle:const Text('Stored by the app on this device'))),SettingsTile(title:'Export data',subtitle:'Create a JSON backup you can copy and keep',emoji:'📤',onTap:()=>open(const ExportDataScreen())),SettingsTile(title:'Import data',subtitle:'Restore a Daily Quests JSON backup',emoji:'📥',onTap:()=>open(const ImportDataScreen())),const Padding(padding:EdgeInsets.only(top:18),child:Text('Keep exported backups somewhere safe. Importing replaces matching local keys and may overwrite newer progress.',style:TextStyle(color:Colors.grey,height:1.5)))]));}
