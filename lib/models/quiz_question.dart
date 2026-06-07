enum QuizType {
  mcq,
  fill,
  match,
  listening;

  String get value {
    switch (this) {
      case QuizType.mcq:
        return 'mcq';
      case QuizType.fill:
        return 'fill';
      case QuizType.match:
        return 'match';
      case QuizType.listening:
        return 'listening';
    }
  }

  static QuizType fromString(String value) {
    return QuizType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => QuizType.mcq,
    );
  }
}

class MatchPair {
  final String fr;
  final String ar;

  const MatchPair({
    required this.fr,
    required this.ar,
  });

  Map<String, dynamic> toJson() {
    return {
      'fr': fr,
      'ar': ar,
    };
  }

  factory MatchPair.fromJson(Map<String, dynamic> json) {
    return MatchPair(
      fr: json['fr'] as String,
      ar: json['ar'] as String,
    );
  }
}

class QuizQuestion {
  final String id;
  final String lessonId;
  final QuizType type;
  final String questionAr;
  final String? questionFr;
  final String? audioText;
  final List<String>? options;
  final String correctAnswer;
  final List<MatchPair>? matchPairs;

  const QuizQuestion({
    required this.id,
    required this.lessonId,
    required this.type,
    required this.questionAr,
    this.questionFr,
    this.audioText,
    this.options,
    required this.correctAnswer,
    this.matchPairs,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'lessonId': lessonId,
      'type': type.value,
      'questionAr': questionAr,
      if (questionFr != null) 'questionFr': questionFr,
      if (audioText != null) 'audioText': audioText,
      if (options != null) 'options': options,
      'correctAnswer': correctAnswer,
      if (matchPairs != null)
        'matchPairs': matchPairs!.map((e) => e.toJson()).toList(),
    };
  }

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] as String,
      lessonId: json['lessonId'] as String,
      type: QuizType.fromString(json['type'] as String),
      questionAr: json['questionAr'] as String,
      questionFr: json['questionFr'] as String?,
      audioText: json['audioText'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      correctAnswer: json['correctAnswer'] as String,
      matchPairs: (json['matchPairs'] as List<dynamic>?)
          ?.map((e) => MatchPair.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
