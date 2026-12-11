import 'local_database.dart';
class LocalStore {
  LocalStore._(this._values);
  final Map<String,Object?> _values;
  static LocalStore? _instance;
  static Future<void>? _initializing;
  static Future<void> initialize() async {_initializing??=_load();await _initializing;}
  static Future<void> _load() async { _instance=LocalStore._(await LocalDatabase.instance.readAll()); }
  static Future<LocalStore> getInstance() async {await initialize();return _instance!;}
  String? getString(String k)=>_values[k] as String?;
  int? getInt(String k)=>_values[k] as int?;
  bool? getBool(String k)=>_values[k] as bool?;
  double? getDouble(String k)=>_values[k] as double?;
  List<String>? getStringList(String k)=>(_values[k] as List?)?.cast<String>();
  Set<String> getKeys()=>_values.keys.toSet();
  Future<void> setString(String k,String v)=>_set(k,v);
  Future<void> setInt(String k,int v)=>_set(k,v);
  Future<void> setBool(String k,bool v)=>_set(k,v);
  Future<void> setDouble(String k,double v)=>_set(k,v);
  Future<void> setStringList(String k,List<String> v)=>_set(k,List<String>.from(v));
  Future<void> _set(String k,Object v) async {_values[k]=v;await LocalDatabase.instance.write(k,v);}
  Future<void> remove(String k) async {_values.remove(k);await LocalDatabase.instance.remove(k);}
  Future<bool> recordXpEvent({required String eventId,required int amount,required String source,required String description}) async {
    final ok=await LocalDatabase.instance.recordXpOnce(eventId:eventId,amount:amount,source:source,description:description);
    if(ok){final all=await LocalDatabase.instance.readAll();for(final k in ['player_total_xp','player_xp_history_v1','player_reward_history_v1']){_values[k]=all[k];}}
    return ok;
  }
  static Future<Map<String,Object?>> exportAll() async=>Map<String,Object?>.from((await getInstance())._values);
  static Future<void> importAll(Map<String,Object?> data) async {
    final clean=<String,Object?>{};for(final e in data.entries){final v=e.value;if(v is String||v is bool||v is int||v is double||v is List<String>)clean[e.key]=v;else if(v is List&&v.every((x)=>x is String))clean[e.key]=List<String>.from(v);}
    await LocalDatabase.instance.replaceAll(clean);await initialize();_instance!._values..clear()..addAll(await LocalDatabase.instance.readAll());
  }
}
