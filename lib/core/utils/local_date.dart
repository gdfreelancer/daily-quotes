class LocalDate {
  const LocalDate._();
  static DateTime dateOnly(DateTime d)=>DateTime(d.year,d.month,d.day);
  static String key(DateTime d)=>'${d.year.toString().padLeft(4,'0')}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';
  static DateTime addDays(DateTime d,int days)=>DateTime(d.year,d.month,d.day+days,d.hour,d.minute,d.second,d.millisecond,d.microsecond);
  static DateTime atTime(DateTime d,int hour,int minute)=>DateTime(d.year,d.month,d.day,hour,minute);
  static String? normalizeKey(String? raw){if(raw==null||raw.isEmpty)return raw;final parts=raw.split('-');if(parts.length==3){final y=int.tryParse(parts[0]),m=int.tryParse(parts[1]),d=int.tryParse(parts[2]);if(y!=null&&m!=null&&d!=null&&m>=1&&m<=12&&d>=1&&d<=31)return key(DateTime(y,m,d));}final parsed=DateTime.tryParse(raw);return parsed==null?raw:key(parsed);}
}
