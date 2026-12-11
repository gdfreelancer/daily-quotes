import 'package:flutter_test/flutter_test.dart';
import 'package:daily_quotes/features/rewards/services/progression_storage.dart';
void main(){group('XP progression',(){
test('starts at level one with zero XP',(){expect(ProgressionStorage.levelForXp(0),1);expect(ProgressionStorage.xpIntoLevel(0),0);expect(ProgressionStorage.xpForNextLevel(0),100);});
test('advances at each 100 XP boundary',(){expect(ProgressionStorage.levelForXp(99),1);expect(ProgressionStorage.levelForXp(100),2);expect(ProgressionStorage.levelForXp(199),2);expect(ProgressionStorage.levelForXp(200),3);});
test('reports progress within current level',(){expect(ProgressionStorage.xpIntoLevel(245),45);expect(ProgressionStorage.xpForNextLevel(245),55);});
});}
