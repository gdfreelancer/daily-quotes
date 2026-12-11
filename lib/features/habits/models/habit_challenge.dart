class HabitChallenge {
  const HabitChallenge({required this.id,required this.title,required this.description,required this.type,required this.target,required this.rewardXp,this.emoji='🏆'});
  final String id,title,description,type,emoji;
  final int target,rewardXp;
  Map<String,Object?> toMap()=>{'id':id,'title':title,'description':description,'type':type,'target':target,'rewardXp':rewardXp,'emoji':emoji};
  factory HabitChallenge.fromMap(Map<String,Object?> m)=>HabitChallenge(id:m['id'] as String,title:m['title'] as String,description:m['description'] as String,type:m['type'] as String,target:m['target'] as int,rewardXp:m['rewardXp'] as int,emoji:m['emoji'] as String? ?? '🏆');
}
