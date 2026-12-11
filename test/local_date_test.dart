import 'package:flutter_test/flutter_test.dart';
import 'package:daily_quotes/core/utils/local_date.dart';
void main(){
  test('formats local calendar dates with stable zero padding',(){
    expect(LocalDate.key(DateTime(2026,1,9,23,55)),'2026-01-09');
  });
  test('normalizes legacy unpadded stored dates',(){
    expect(LocalDate.normalizeKey('2026-6-3'),'2026-06-03');
  });
  test('adds calendar days without changing local wall-clock time',(){
    final next=LocalDate.addDays(DateTime(2026,3,7,9,30),1);
    expect(next.year,2026);expect(next.month,3);expect(next.day,8);
    expect(next.hour,9);expect(next.minute,30);
  });
}
