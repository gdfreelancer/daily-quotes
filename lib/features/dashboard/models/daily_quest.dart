class DailyQuest {
  const DailyQuest({required this.id, required this.title, required this.category, required this.emoji, this.isCompleted = false, this.xp = 20});
  final String id;
  final String title;
  final String category;
  final String emoji;
  final bool isCompleted;
  final int xp;

  DailyQuest copyWith({bool? isCompleted}) => DailyQuest(id: id, title: title, category: category, emoji: emoji, isCompleted: isCompleted ?? this.isCompleted, xp: xp);
  Map<String, Object> toMap() => {'id': id, 'title': title, 'category': category, 'emoji': emoji, 'isCompleted': isCompleted, 'xp': xp};
  factory DailyQuest.fromMap(Map<String, Object?> map) => DailyQuest(
    id: map['id'] as String, title: map['title'] as String, category: map['category'] as String,
    emoji: map['emoji'] as String, isCompleted: map['isCompleted'] as bool? ?? false, xp: map['xp'] as int? ?? 20,
  );
}