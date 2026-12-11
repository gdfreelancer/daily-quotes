class Habit {
  const Habit({required this.id,required this.title,this.description='',this.category='Wellness',this.emoji='🌱',this.colorValue=0xFF21865B,this.targetPerWeek=7,this.createdAt, this.reminderTime='',this.notes=''});
  final String id,title,description,category,emoji,reminderTime,notes;
  final int colorValue,targetPerWeek;
  final DateTime? createdAt;
  Map<String,Object?> toMap()=>{'id':id,'title':title,'description':description,'category':category,'emoji':emoji,'colorValue':colorValue,'targetPerWeek':targetPerWeek,'createdAt':(createdAt??DateTime.now()).toIso8601String(),'reminderTime':reminderTime,'notes':notes};
  factory Habit.fromMap(Map<String,Object?> m)=>Habit(id:m['id'] as String,title:m['title'] as String,description:m['description'] as String? ?? '',category:m['category'] as String? ?? 'Wellness',emoji:m['emoji'] as String? ?? '🌱',colorValue:m['colorValue'] as int? ?? 0xFF21865B,targetPerWeek:m['targetPerWeek'] as int? ?? 7,createdAt:DateTime.tryParse(m['createdAt'] as String? ?? ''),reminderTime:m['reminderTime'] as String? ?? '',notes:m['notes'] as String? ?? '');
  Habit copyWith({String? title,String? description,String? category,String? emoji,int? colorValue,int? targetPerWeek,String? reminderTime,String? notes})=>Habit(id:id,title:title??this.title,description:description??this.description,category:category??this.category,emoji:emoji??this.emoji,colorValue:colorValue??this.colorValue,targetPerWeek:targetPerWeek??this.targetPerWeek,createdAt:createdAt,reminderTime:reminderTime??this.reminderTime,notes:notes??this.notes);
}
