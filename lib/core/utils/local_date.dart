class LocalDate {
  const LocalDate._();
  static DateTime dateOnly(DateTime d)=>DateTime(d.year,d.month,d.day);
  static String key(DateTime d)=>'${d.year.toString().padLeft(4,'0')}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';
  static DateTime addDays(DateTime d,int days)=>DateTime(d.year,d.month,d.day+days,d.hour,d.minute,d.second,d.millisecond,d.microsecond);
  static DateTime atTime(DateTime d,int hour,int minute)=>DateTime(d.year,d.month,d.day,hour,minute);
}
