class UserProgress {
  final int xp;
  final int level;
  final int streak;
  final String? lastLearnDate;
  final List<String> completedLessons;
  final List<String> completedQuizzes;
  final List<String> badges;
  final String name;

  const UserProgress({
    this.xp = 0,
    this.level = 1,
    this.streak = 0,
    this.lastLearnDate,
    this.completedLessons = const [],
    this.completedQuizzes = const [],
    this.badges = const [],
    this.name = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'xp': xp,
      'level': level,
      'streak': streak,
      'lastLearnDate': lastLearnDate,
      'completedLessons': completedLessons,
      'completedQuizzes': completedQuizzes,
      'badges': badges,
      'name': name,
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      xp: json['xp'] as int? ?? 0,
      level: json['level'] as int? ?? 1,
      streak: json['streak'] as int? ?? 0,
      lastLearnDate: json['lastLearnDate'] as String?,
      completedLessons: (json['completedLessons'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      completedQuizzes: (json['completedQuizzes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      badges: (json['badges'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      name: json['name'] as String? ?? '',
    );
  }

  UserProgress copyWith({
    int? xp,
    int? level,
    int? streak,
    String? lastLearnDate,
    List<String>? completedLessons,
    List<String>? completedQuizzes,
    List<String>? badges,
    String? name,
  }) {
    return UserProgress(
      xp: xp ?? this.xp,
      level: level ?? this.level,
      streak: streak ?? this.streak,
      lastLearnDate: lastLearnDate ?? this.lastLearnDate,
      completedLessons: completedLessons ?? this.completedLessons,
      completedQuizzes: completedQuizzes ?? this.completedQuizzes,
      badges: badges ?? this.badges,
      name: name ?? this.name,
    );
  }

  @override
  String toString() {
    return 'UserProgress(xp: $xp, level: $level, streak: $streak, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserProgress &&
        other.xp == xp &&
        other.level == level &&
        other.streak == streak &&
        other.lastLearnDate == lastLearnDate &&
        other.name == name;
  }

  @override
  int get hashCode {
    return Object.hash(xp, level, streak, lastLearnDate, name);
  }
}
