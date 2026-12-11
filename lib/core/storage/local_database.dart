import 'dart:convert';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class LocalDatabase {
  LocalDatabase._();
  static final instance = LocalDatabase._();
  Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    final root = await getDatabasesPath();
    _database = await openDatabase(path.join(root,'daily_quests_v1.db'),version:1,onConfigure:(db) async { await db.execute('PRAGMA journal_mode = WAL'); await db.execute('PRAGMA synchronous = NORMAL'); },onCreate:(db,version) async {
      await db.execute('CREATE TABLE local_values (key TEXT PRIMARY KEY, type TEXT NOT NULL, value TEXT NOT NULL)');
      await db.execute('CREATE TABLE xp_events (event_id TEXT PRIMARY KEY, created_at TEXT NOT NULL)');
    });
    await _migrate(_database!);
    return _database!;
  }
  Future<void> _migrate(Database db) async {
    if ((await db.query('local_values',where:'key = ?',whereArgs:['__migration_v1'],limit:1)).isNotEmpty) return;
    final prefs=await SharedPreferences.getInstance();
    await db.transaction((txn) async {
      for(final key in prefs.getKeys()){
        final value=prefs.get(key); if(value==null)continue;
        late String type; late String encoded;
        if(value is String){type='string';encoded=value;}
        else if(value is bool){type='bool';encoded=value.toString();}
        else if(value is int){type='int';encoded=value.toString();}
        else if(value is double){type='double';encoded=value.toString();}
        else if(value is List<String>){type='stringList';encoded=jsonEncode(value);}
        else{continue;}
        await txn.insert('local_values',{'key':key,'type':type,'value':encoded},conflictAlgorithm:ConflictAlgorithm.ignore);
      }
      final xpRows=await txn.query('local_values',columns:['value'],where:'key = ?',whereArgs:['player_xp_history_v1'],limit:1);
      if(xpRows.isNotEmpty){final raw=xpRows.first['value'] as String;for(final item in (jsonDecode(raw) as List)){if(item is Map&&item['id'] is String){await txn.insert('xp_events',{'event_id':item['id'],'created_at':item['date'] as String? ?? DateTime.now().toIso8601String()},conflictAlgorithm:ConflictAlgorithm.ignore);}}}
      await txn.insert('local_values',{'key':'__migration_v1','type':'bool','value':'true'},conflictAlgorithm:ConflictAlgorithm.replace);
    });
  }
  Object? _decode(String type,String value)=>switch(type){'string'=>value,'bool'=>value=='true','int'=>int.tryParse(value)??0,'double'=>double.tryParse(value)??0.0,'stringList'=>List<String>.from(jsonDecode(value) as List),_=>value};
  Future<Map<String,Object?>> readAll() async {final rows=await (await database).query('local_values');return {for(final r in rows)r['key'] as String:_decode(r['type'] as String,r['value'] as String)};}
  Future<void> write(String key,Object value) async {
    final db=await database;late String type;late String encoded;
    if(value is String){type='string';encoded=value;}else if(value is bool){type='bool';encoded=value.toString();}else if(value is int){type='int';encoded=value.toString();}else if(value is double){type='double';encoded=value.toString();}else if(value is List<String>){type='stringList';encoded=jsonEncode(value);}else{throw ArgumentError.value(value);}
    await db.insert('local_values',{'key':key,'type':type,'value':encoded},conflictAlgorithm:ConflictAlgorithm.replace);
  }
  Future<void> remove(String key) async { await (await database).delete('local_values',where:'key = ?',whereArgs:[key]); }
  Future<void> replaceAll(Map<String,Object?> values) async {
    final db=await database;
    await db.transaction((txn) async {
      await txn.delete('local_values',where:'key != ?',whereArgs:['__migration_v1']);
      await txn.delete('xp_events');
      for(final e in values.entries){final v=e.value;if(v is String||v is bool||v is int||v is double||v is List<String>){late String type;late String data;if(v is String){type='string';data=v;}else if(v is bool){type='bool';data=v.toString();}else if(v is int){type='int';data=v.toString();}else if(v is double){type='double';data=v.toString();}else{type='stringList';data=jsonEncode(v);}await txn.insert('local_values',{'key':e.key,'type':type,'value':data},conflictAlgorithm:ConflictAlgorithm.replace);}}
      final rawHistory=values['player_xp_history_v1'];
      if(rawHistory is String){for(final row in (jsonDecode(rawHistory) as List)){if(row is Map&&row['id'] is String){await txn.insert('xp_events',{'event_id':row['id'],'created_at':row['date'] as String? ?? DateTime.now().toIso8601String()},conflictAlgorithm:ConflictAlgorithm.ignore);}}}
    });
  }
  Future<bool> recordXpOnce({required String eventId,required int amount,required String source,required String description}) async {
    final db=await database;
    return db.transaction((txn) async {
      try{await txn.insert('xp_events',{'event_id':eventId,'created_at':DateTime.now().toIso8601String()});}on DatabaseException{return false;}
      Future<String?> get(String key) async {final rows=await txn.query('local_values',columns:['value'],where:'key = ?',whereArgs:[key],limit:1);return rows.isEmpty?null:rows.first['value'] as String;}
      Future<void> put(String key,String type,String value) async { await txn.insert('local_values',{'key':key,'type':type,'value':value},conflictAlgorithm:ConflictAlgorithm.replace); }
      final oldXp=int.tryParse(await get('player_total_xp')??'0')??0;final next=(oldXp+amount).clamp(0,1<<30).toInt();final now=DateTime.now();
      final history=(jsonDecode(await get('player_xp_history_v1')??'[]') as List).map((e)=>Map<String,Object?>.from(e as Map)).toList();
      final rewards=(jsonDecode(await get('player_reward_history_v1')??'[]') as List).map((e)=>Map<String,Object?>.from(e as Map)).toList();
      if(next~/100+1>oldXp~/100+1){final level=next~/100+1;const ranks={1:'Beginner',5:'Explorer',10:'Adventurer',20:'Champion',30:'Master',50:'Legend',100:'Grandmaster'};const icons={1:'🌱',5:'🧭',10:'⚔️',20:'🏅',30:'👑',50:'🌟',100:'🏆'};rewards.insert(0,{'type':'level','title':ranks[level]??'Level $level','emoji':icons[level]??'⬆️','xp':0,'date':now.toIso8601String()});}
      final emoji=amount<0?'↩️':source=='Quest'?'🎯':source=='Challenge'?'🏆':source=='Achievement'?'🏅':'⚡';
      rewards.insert(0,{'type':source.toLowerCase(),'title':description,'emoji':emoji,'xp':amount,'date':now.toIso8601String()});
      history.insert(0,{'id':eventId,'amount':amount,'source':source,'description':description,'date':now.toIso8601String()});
      await put('player_total_xp','int',next.toString());await put('player_xp_history_v1','string',jsonEncode(history.take(1000).toList()));await put('player_reward_history_v1','string',jsonEncode(rewards.take(1000).toList()));
      return true;
    });
  }
}
