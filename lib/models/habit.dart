class Habit {
  const Habit({
    this.id,
    required this.name,
    required this.createdAt,
    this.completedDates = const [],
    this.category = 'General',
    this.archived = false,
  });

  final int? id;
  final String name;
  final DateTime createdAt;
  final List<String> completedDates; // yyyy-MM-dd
  final String category;
  final bool archived;

  Habit copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    List<String>? completedDates,
    String? category,
    bool? archived,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      completedDates: completedDates ?? this.completedDates,
      category: category ?? this.category,
      archived: archived ?? this.archived,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'created_at': createdAt.toIso8601String(),
        'completed_dates': completedDates.join(','),
        'category': category,
        'archived': archived ? 1 : 0,
      };

  factory Habit.fromMap(Map<String, dynamic> map) {
    final raw = (map['completed_dates'] as String?) ?? '';
    return Habit(
      id: map['id'] as int?,
      name: map['name'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      completedDates: raw.isEmpty
          ? const []
          : raw.split(',').where((e) => e.isNotEmpty).toList(),
      category: (map['category'] as String?) ?? 'General',
      archived: (map['archived'] as int? ?? 0) == 1,
    );
  }

  bool isDoneOn(String dayKey) => completedDates.contains(dayKey);

  int currentStreak(String todayKey) {
    final dates = completedDates.toSet();
    var streak = 0;
    var cursor = DateTime.parse(todayKey);

    if (!dates.contains(todayKey)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }

    while (dates.contains(dayKeyOf(cursor))) {
      streak += 1;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  int get totalCompletions => completedDates.length;

  static String dayKeyOf(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  static String todayKey([DateTime? now]) => dayKeyOf(now ?? DateTime.now());
}
