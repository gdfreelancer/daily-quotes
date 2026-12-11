import 'package:flutter/material.dart';
import '../services/settings_storage.dart';
import '../widgets/settings_widgets.dart';
class LanguageSelectionScreen extends StatefulWidget{const LanguageSelectionScreen({super.key});@override State<LanguageSelectionScreen> createState()=>_LanguageSelectionScreenState();}
class _LanguageSelectionScreenState extends State<LanguageSelectionScreen>{String language='English';final options=['English','Hindi','Gujarati'];@override void initState(){super.initState();SettingsStorage.read().then((v){if(mounted)setState(()=>language=v['language'] as String);});}
@override Widget build(BuildContext context)=>SettingsPage(title:'Language',subtitle:'Choose your preferred language. This preference is stored locally; translations will be applied when localization is available.',child:Column(children:options.map((v)=>RadioListTile<String>(value:v,groupValue:language,title:Text(v),onChanged:(x)async{if(x==null)return;setState(()=>language=x);await SettingsStorage.setLanguage(x);})).toList()));}
