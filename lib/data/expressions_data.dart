// ==========================================
// Word of the Day
// ==========================================

class WordOfTheDay {
  final String word;
  final String category;
  final String translation;
  final String phonetic;
  final String exampleFr;
  final String exampleAr;

  const WordOfTheDay({
    required this.word,
    required this.category,
    required this.translation,
    required this.phonetic,
    required this.exampleFr,
    required this.exampleAr,
  });

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'category': category,
      'translation': translation,
      'phonetic': phonetic,
      'exampleFr': exampleFr,
      'exampleAr': exampleAr,
    };
  }

  factory WordOfTheDay.fromJson(Map<String, dynamic> json) {
    return WordOfTheDay(
      word: json['word'] as String,
      category: json['category'] as String,
      translation: json['translation'] as String,
      phonetic: json['phonetic'] as String,
      exampleFr: json['exampleFr'] as String,
      exampleAr: json['exampleAr'] as String,
    );
  }
}

// ==========================================
// French Expression
// ==========================================

class AppExpression {
  final String id;
  final String french;
  final String arabic;
  final String phonetic;
  final String situationAr;

  const AppExpression({
    required this.id,
    required this.french,
    required this.arabic,
    required this.phonetic,
    required this.situationAr,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'french': french,
      'arabic': arabic,
      'phonetic': phonetic,
      'situationAr': situationAr,
    };
  }

  factory AppExpression.fromJson(Map<String, dynamic> json) {
    return AppExpression(
      id: json['id'] as String,
      french: json['french'] as String,
      arabic: json['arabic'] as String,
      phonetic: json['phonetic'] as String,
      situationAr: json['situationAr'] as String,
    );
  }
}

// ==========================================
// Common Mistake
// ==========================================

class CommonMistake {
  final String id;
  final String incorrect;
  final String correct;
  final String explanation;

  const CommonMistake({
    required this.id,
    required this.incorrect,
    required this.correct,
    required this.explanation,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'incorrect': incorrect,
      'correct': correct,
      'explanation': explanation,
    };
  }

  factory CommonMistake.fromJson(Map<String, dynamic> json) {
    return CommonMistake(
      id: json['id'] as String,
      incorrect: json['incorrect'] as String,
      correct: json['correct'] as String,
      explanation: json['explanation'] as String,
    );
  }
}

// ==========================================
// Speaking Exercise
// ==========================================

enum SpeakingDifficulty {
  easy,
  medium,
  hard;

  String get value {
    switch (this) {
      case SpeakingDifficulty.easy:
        return 'easy';
      case SpeakingDifficulty.medium:
        return 'medium';
      case SpeakingDifficulty.hard:
        return 'hard';
    }
  }

  static SpeakingDifficulty fromString(String value) {
    return SpeakingDifficulty.values.firstWhere(
      (e) => e.value == value,
      orElse: () => SpeakingDifficulty.easy,
    );
  }
}

class SpeakingExercise {
  final String id;
  final String french;
  final String arabic;
  final SpeakingDifficulty difficulty;
  final int points;

  const SpeakingExercise({
    required this.id,
    required this.french,
    required this.arabic,
    required this.difficulty,
    required this.points,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'french': french,
      'arabic': arabic,
      'difficulty': difficulty.value,
      'points': points,
    };
  }

  factory SpeakingExercise.fromJson(Map<String, dynamic> json) {
    return SpeakingExercise(
      id: json['id'] as String,
      french: json['french'] as String,
      arabic: json['arabic'] as String,
      difficulty: SpeakingDifficulty.fromString(json['difficulty'] as String),
      points: json['points'] as int,
    );
  }
}

// ==========================================
// Data
// ==========================================

final List<WordOfTheDay> wordsOfTheDayData = [
  const WordOfTheDay(
    word: "L'apprentissage",
    category: 'اسم مذكر',
    translation: 'التعلم / الاكتساب',
    phonetic: 'لابرونتيسـاج',
    exampleFr: "L'apprentissage du français est amusant.",
    exampleAr: 'تعلم الفرنسية هو أمر ممتع.',
  ),
  const WordOfTheDay(
    word: 'La persévérance',
    category: 'اسم مؤنث',
    translation: 'المثابرة / الإصرار',
    phonetic: 'لا بيرسيفيرانـس',
    exampleFr: 'La persévérance est la clé du succès.',
    exampleAr: 'المثابرة هي مفتاح النجاح.',
  ),
  const WordOfTheDay(
    word: 'Le sourire',
    category: 'اسم مذكر',
    translation: 'الابتسامة',
    phonetic: 'لُه سورير',
    exampleFr: 'Un beau sourire ouvre toutes les portes.',
    exampleAr: 'الابتسامة الجميلة تفتح كل الأبواب.',
  ),
];

final List<AppExpression> frenchExpressionsData = [
  const AppExpression(
    id: 'exp-1',
    french: "C'est la vie",
    arabic: 'هذه هي الحياة (وتُقال للرضا بالأمر الواقع)',
    phonetic: 'سيه لا في',
    situationAr:
        'تقال عندما تواجه حظاً سيئاً أو موقفاً عادياً لا مفر منه.',
  ),
  const AppExpression(
    id: 'exp-2',
    french: 'Chapeau !',
    arabic: 'أرفع لك القبعة! (أحسنت / برافو)',
    phonetic: 'شابو !',
    situationAr:
        'تُستخدم لتهنئة شخص ما على نجاح باهر أو عمل متقن.',
  ),
  const AppExpression(
    id: 'exp-3',
    french: "Petit à petit, l'oiseau fait son nid",
    arabic:
        'خطوة بخطوة، يبني الطائر عشه (في التأني السلامة / القليل المستمر)',
    phonetic: 'بتي تا بتي، لوازو فيه سون ني',
    situationAr:
        'تُقال لتشجيع المتعلم على الصبر وأن الإنجازات الكبيرة تأتي بالخطوات الصغيرة المتتالية.',
  ),
  const AppExpression(
    id: 'exp-4',
    french: 'Mettre les points sur les i',
    arabic: 'وضع النقاط على الحروف',
    phonetic: 'ميتر ليه بوان سور ليه زي',
    situationAr:
        'تُقال عند توضيح الأمور المعقدة أو إزالة أي غموض أو التباس في الكلام.',
  ),
];

final List<CommonMistake> commonMistakesData = [
  const CommonMistake(
    id: 'mistake-1',
    incorrect: 'Je suis chaud',
    correct: "J'ai chaud",
    explanation:
        "كثير من المبتدئين يترجمون 'أنا حران' حرفياً. لكن بالفرنسية، التعبير Je suis chaud يحمل دلالات عامية محرجة! للتعبير عن الشعور بالحرارة نستخدم دائماً فعل الملكية Avoir فنقول: J'ai chaud.",
  ),
  const CommonMistake(
    id: 'mistake-2',
    incorrect: 'Je visiter mon ami',
    correct: 'Je rends visite à mon ami / Je vais voir mon ami',
    explanation:
        'الفعل Visiter باللغة الفرنسية يُستخدم للمدن والمعالم الأثرية والمتاحف والشقق فقط. أما عند زيارة الأشخاص، فنستخدم إما التعبير Rendre visite à أو الفعل Aller voir.',
  ),
  const CommonMistake(
    id: 'mistake-3',
    incorrect: 'Je suis très bien',
    correct: 'Je vais très bien',
    explanation:
        "عندما يسالك شخص عن حالك وتريد القول 'أنا بخير جداً'، لا تستخدم فعل الكينونة être بل استخدم فعل الحركة aller فنقول: Je vais bien (أنا بخير/أمورى تسير بخير).",
  ),
];

// Convenience aliases
final wordsOfTheDay = wordsOfTheDayData;
final frenchExpressions = frenchExpressionsData;
final commonMistakes = commonMistakesData;

final List<SpeakingExercise> speakingExercisesData = [
  const SpeakingExercise(
    id: 'speak-1',
    french: 'Bonjour tout le monde',
    arabic: 'صباح الخير للجميع',
    difficulty: SpeakingDifficulty.easy,
    points: 15,
  ),
  const SpeakingExercise(
    id: 'speak-2',
    french: 'Comment allez-vous monsieur',
    arabic: 'كيف حالك يا سيدي؟',
    difficulty: SpeakingDifficulty.easy,
    points: 20,
  ),
  const SpeakingExercise(
    id: 'speak-3',
    french: 'Je veux apprendre le français de zéro',
    arabic: 'أريد أن أتعلم اللغة الفرنسية من الصفر',
    difficulty: SpeakingDifficulty.medium,
    points: 30,
  ),
  const SpeakingExercise(
    id: 'speak-4',
    french: 'La persévérance mène toujours au succès',
    arabic: 'المثابرة تؤدي دائماً إلى النجاح',
    difficulty: SpeakingDifficulty.hard,
    points: 45,
  ),
  const SpeakingExercise(
    id: 'speak-5',
    french: 'Haithem Alioueche est un excellent professeur',
    arabic: 'هيثم عليوش هو معلم ممتاز',
    difficulty: SpeakingDifficulty.hard,
    points: 50,
  ),
];

final speakingExercises = speakingExercisesData;

