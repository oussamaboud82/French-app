enum LessonCategory {
  alphabet,
  greetings,
  numbers,
  grammar,
  vocabulary,
  conversation,
  pronunciation;

  String get value {
    switch (this) {
      case LessonCategory.alphabet:
        return 'alphabet';
      case LessonCategory.greetings:
        return 'greetings';
      case LessonCategory.numbers:
        return 'numbers';
      case LessonCategory.grammar:
        return 'grammar';
      case LessonCategory.vocabulary:
        return 'vocabulary';
      case LessonCategory.conversation:
        return 'conversation';
      case LessonCategory.pronunciation:
        return 'pronunciation';
    }
  }

  static LessonCategory fromString(String value) {
    return LessonCategory.values.firstWhere(
      (e) => e.value == value,
      orElse: () => LessonCategory.vocabulary,
    );
  }
}

class VocabularyItem {
  final String id;
  final String word;
  final String translation;
  final String phonetic;
  final String? exampleFr;
  final String? exampleAr;

  const VocabularyItem({
    required this.id,
    required this.word,
    required this.translation,
    required this.phonetic,
    this.exampleFr,
    this.exampleAr,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'word': word,
      'translation': translation,
      'phonetic': phonetic,
      if (exampleFr != null) 'exampleFr': exampleFr,
      if (exampleAr != null) 'exampleAr': exampleAr,
    };
  }

  factory VocabularyItem.fromJson(Map<String, dynamic> json) {
    return VocabularyItem(
      id: json['id'] as String,
      word: json['word'] as String,
      translation: json['translation'] as String,
      phonetic: json['phonetic'] as String,
      exampleFr: json['exampleFr'] as String?,
      exampleAr: json['exampleAr'] as String?,
    );
  }
}

class TableEntry {
  final String fr;
  final String ar;

  const TableEntry({
    required this.fr,
    required this.ar,
  });

  Map<String, dynamic> toJson() {
    return {
      'fr': fr,
      'ar': ar,
    };
  }

  factory TableEntry.fromJson(Map<String, dynamic> json) {
    return TableEntry(
      fr: json['fr'] as String,
      ar: json['ar'] as String,
    );
  }
}

class GrammarExample {
  final String fr;
  final String ar;
  final String phonetic;

  const GrammarExample({
    required this.fr,
    required this.ar,
    required this.phonetic,
  });

  Map<String, dynamic> toJson() {
    return {
      'fr': fr,
      'ar': ar,
      'phonetic': phonetic,
    };
  }

  factory GrammarExample.fromJson(Map<String, dynamic> json) {
    return GrammarExample(
      fr: json['fr'] as String,
      ar: json['ar'] as String,
      phonetic: json['phonetic'] as String,
    );
  }
}

class GrammarRule {
  final String id;
  final String title;
  final String ruleAr;
  final String ruleFr;
  final List<TableEntry>? table;
  final List<GrammarExample> examples;

  const GrammarRule({
    required this.id,
    required this.title,
    required this.ruleAr,
    required this.ruleFr,
    this.table,
    required this.examples,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'ruleAr': ruleAr,
      'ruleFr': ruleFr,
      if (table != null) 'table': table!.map((e) => e.toJson()).toList(),
      'examples': examples.map((e) => e.toJson()).toList(),
    };
  }

  factory GrammarRule.fromJson(Map<String, dynamic> json) {
    return GrammarRule(
      id: json['id'] as String,
      title: json['title'] as String,
      ruleAr: json['ruleAr'] as String,
      ruleFr: json['ruleFr'] as String,
      table: (json['table'] as List<dynamic>?)
          ?.map((e) => TableEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      examples: (json['examples'] as List<dynamic>)
          .map((e) => GrammarExample.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class ConversationDialogue {
  final String speaker;
  final String text;
  final String translation;
  final String phonetic;

  const ConversationDialogue({
    required this.speaker,
    required this.text,
    required this.translation,
    required this.phonetic,
  });

  Map<String, dynamic> toJson() {
    return {
      'speaker': speaker,
      'text': text,
      'translation': translation,
      'phonetic': phonetic,
    };
  }

  factory ConversationDialogue.fromJson(Map<String, dynamic> json) {
    return ConversationDialogue(
      speaker: json['speaker'] as String,
      text: json['text'] as String,
      translation: json['translation'] as String,
      phonetic: json['phonetic'] as String,
    );
  }
}

class LessonContent {
  final List<VocabularyItem>? vocabulary;
  final List<GrammarRule>? grammar;
  final List<ConversationDialogue>? dialogue;
  final String? phoneticGuide;
  final List<String>? tips;

  const LessonContent({
    this.vocabulary,
    this.grammar,
    this.dialogue,
    this.phoneticGuide,
    this.tips,
  });

  Map<String, dynamic> toJson() {
    return {
      if (vocabulary != null)
        'vocabulary': vocabulary!.map((e) => e.toJson()).toList(),
      if (grammar != null)
        'grammar': grammar!.map((e) => e.toJson()).toList(),
      if (dialogue != null)
        'dialogue': dialogue!.map((e) => e.toJson()).toList(),
      if (phoneticGuide != null) 'phoneticGuide': phoneticGuide,
      if (tips != null) 'tips': tips,
    };
  }

  factory LessonContent.fromJson(Map<String, dynamic> json) {
    return LessonContent(
      vocabulary: (json['vocabulary'] as List<dynamic>?)
          ?.map((e) => VocabularyItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      grammar: (json['grammar'] as List<dynamic>?)
          ?.map((e) => GrammarRule.fromJson(e as Map<String, dynamic>))
          .toList(),
      dialogue: (json['dialogue'] as List<dynamic>?)
          ?.map(
              (e) => ConversationDialogue.fromJson(e as Map<String, dynamic>))
          .toList(),
      phoneticGuide: json['phoneticGuide'] as String?,
      tips: (json['tips'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

class Lesson {
  final String id;
  final String title;
  final String titleFr;
  final LessonCategory category;
  final String description;
  final int xpReward;
  final LessonContent content;

  const Lesson({
    required this.id,
    required this.title,
    required this.titleFr,
    required this.category,
    required this.description,
    required this.xpReward,
    required this.content,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleFr': titleFr,
      'category': category.value,
      'description': description,
      'xpReward': xpReward,
      'content': content.toJson(),
    };
  }

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      titleFr: json['titleFr'] as String,
      category: LessonCategory.fromString(json['category'] as String),
      description: json['description'] as String,
      xpReward: json['xpReward'] as int,
      content:
          LessonContent.fromJson(json['content'] as Map<String, dynamic>),
    );
  }
}
