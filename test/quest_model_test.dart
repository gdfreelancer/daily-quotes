import 'package:flutter_test/flutter_test.dart';
import 'package:daily_quotes/features/quests/models/quest.dart';
void main(){group('Quest serialization',(){
final date=DateTime(2026,12,11);
test('round trips quest fields and status',(){final q=Quest(id:'q1',title:'Read',category:'Learning',difficulty:'Hard',xp:50,startDate:date,dueDate:date,reminderEnabled:true,reminderTime:'08:30',repeat:'Weekly');final restored=Quest.fromMap(q.toMap());expect(restored.id,q.id);expect(restored.xp,50);expect(restored.reminderTime,'08:30');expect(restored.repeat,'Weekly');expect(restored.status,QuestStatus.active);});
test('preserves missed state',(){final q=Quest(id:'q2',title:'Walk',category:'Fitness',startDate:date,dueDate:date,status:QuestStatus.missed);expect(Quest.fromMap(q.toMap()).status,QuestStatus.missed);});
});}
