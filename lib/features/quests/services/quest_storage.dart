import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quest.dart';
import '../../dashboard/services/dashboard_storage.dart';
class QuestStorage {
 static const _key='quest_management_items',_historyKey='quest_management_history';
 static Future<List<Quest>> getAll() async {final p=await SharedPreferences.getInstance();final raw=p.getString(_key);if(raw==null){final legacy=await DashboardStorage.getQuests();final d=DateTime.now();final today=DateTime(d.year,d.month,d.day);final migrated=legacy.map((q)=>Quest(id:q.id,title:q.title,category:q.category,difficulty:'Easy',xp:q.xp,startDate:today,dueDate:today,icon:q.emoji,status:q.isCompleted?QuestStatus.completed:QuestStatus.active,completedAt:q.isCompleted?d:null)).toList();await _save(migrated);return migrated;}return (jsonDecode(raw) as List).map((e)=>Quest.fromMap(Map<String,Object?>.from(e as Map))).toList();}
 static Future<void> _save(List<Quest> q)async{final p=await SharedPreferences.getInstance();await p.setString(_key,jsonEncode(q.map((e)=>e.toMap()).toList()));}
 static Future<void> add(Quest q)async{final a=await getAll();a.add(q);await _save(a);}
 static Future<void> update(Quest q)async{final a=await getAll();final i=a.indexWhere((e)=>e.id==q.id);if(i>=0){a[i]=q;await _save(a);}}
 static Future<void> delete(String id)async{final a=await getAll();a.removeWhere((e)=>e.id==id);await _save(a);}
 static Future<void> complete(String id)async{final a=await getAll();final i=a.indexWhere((e)=>e.id==id);if(i<0||a[i].status==QuestStatus.completed)return;final q=a[i];final p=await SharedPreferences.getInstance();final h=(jsonDecode(p.getString(_historyKey)??'[]') as List).toList();h.insert(0,{'questId':q.id,'title':q.title,'completedAt':DateTime.now().toIso8601String(),'xp':q.xp});await p.setString(_historyKey,jsonEncode(h));await p.setInt('player_total_xp',(p.getInt('player_total_xp')??0)+q.xp);if(q.isRecurring){final n=_next(q);a[i]=q.copyWith(startDate:n,dueDate:n,clearCompletedAt:true);}else{a[i]=q.copyWith(status:QuestStatus.completed,completedAt:DateTime.now());}await _save(a);}
 static DateTime _next(Quest q){final d=q.dueDate;switch(q.repeat){case 'Daily':return d.add(const Duration(days:1));case 'Weekdays':var n=d.add(const Duration(days:1));while(n.weekday>5){n=n.add(const Duration(days:1));}return n;case 'Weekly':return d.add(const Duration(days:7));case 'Monthly':return DateTime(d.year,d.month+1,d.day);default:return d.add(const Duration(days:1));}}
 static Future<List<Map<String,Object?>>> history()async{final p=await SharedPreferences.getInstance();return (jsonDecode(p.getString(_historyKey)??'[]') as List).map((e)=>Map<String,Object?>.from(e as Map)).toList();}
 static Future<void> markOverdueAsMissed()async{final a=await getAll();var changed=false;for(var i=0;i<a.length;i++){if(a[i].isOverdue){a[i]=a[i].copyWith(status:QuestStatus.missed);changed=true;}}if(changed)await _save(a);}
 static Future<void> restore(String id)async{final a=await getAll();final i=a.indexWhere((q)=>q.id==id);if(i>=0){a[i]=a[i].copyWith(status:QuestStatus.active);await _save(a);}}
}