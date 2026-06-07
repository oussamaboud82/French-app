import '../models/quiz_question.dart';

final List<QuizQuestion> quizzesData = [
  // Quiz for Lesson 1: Alphabet
  const QuizQuestion(
    id: 'q1-1',
    lessonId: 'lesson-1',
    type: QuizType.mcq,
    questionAr: 'ما هو الحرف الفرنسي الصامت الذي عادة لا ينطق في بداية الكلمة؟',
    options: ['H', 'A', 'D', 'G'],
    correctAnswer: 'H',
  ),
  const QuizQuestion(
    id: 'q1-2',
    lessonId: 'lesson-1',
    type: QuizType.listening,
    questionAr:
        'استمع للكلمة جيداً واغتر الحرف المماثل لمثال الكلمة المسموعة (Ballon):',
    audioText: 'B',
    options: ['A', 'B', 'C', 'F'],
    correctAnswer: 'B',
  ),
  const QuizQuestion(
    id: 'q1-3',
    lessonId: 'lesson-1',
    type: QuizType.match,
    questionAr: 'صل بين الحرف ومثاله اللفظي المناسب:',
    correctAnswer: 'match',
    matchPairs: [
      MatchPair(fr: 'A', ar: 'Avion'),
      MatchPair(fr: 'C', ar: 'Chat'),
      MatchPair(fr: 'D', ar: 'Dauphin'),
      MatchPair(fr: 'E', ar: 'Éléphant'),
    ],
  ),

  // Quiz for Lesson 2: Greetings
  const QuizQuestion(
    id: 'q2-1',
    lessonId: 'lesson-2',
    type: QuizType.mcq,
    questionAr:
        'كيف تقول "مساء الخير" باللغة الفرنسية لشخص تلتقي به عصراً أو مساءً؟',
    options: ['Bonjour', 'Bonsoir', 'Salut', 'Au revoir'],
    correctAnswer: 'Bonsoir',
  ),
  const QuizQuestion(
    id: 'q2-2',
    lessonId: 'lesson-2',
    type: QuizType.fill,
    questionAr:
        'أكمل التحية المناسبة مع زميل أو صديق مقرب باللغة الفرنسية: "___ mon ami!"',
    options: ['Au revoir', "S'il vous plaît", 'Salut', 'Merci'],
    correctAnswer: 'Salut',
  ),
  const QuizQuestion(
    id: 'q2-3',
    lessonId: 'lesson-2',
    type: QuizType.listening,
    questionAr: 'استمع جيداً واختر العبارة الفرنسية الصحيحة المطابقة للصوت:',
    audioText: 'Merci beaucoup',
    options: [
      'Bonjour monsieur',
      'Merci beaucoup',
      "S'il vous plaît",
      'Au revoir',
    ],
    correctAnswer: 'Merci beaucoup',
  ),

  // Quiz for Lesson 3: Numbers
  const QuizQuestion(
    id: 'q3-1',
    lessonId: 'lesson-3',
    type: QuizType.mcq,
    questionAr: 'ما هو المقابل الفرنسي للرقم سبعة (7)؟',
    options: ['Deux', 'Cinq', 'Sept', 'Neuf'],
    correctAnswer: 'Sept',
  ),
  const QuizQuestion(
    id: 'q3-2',
    lessonId: 'lesson-3',
    type: QuizType.fill,
    questionAr: 'كم يساوي هذا المجموع الحسابي بالفرنسية؟ "Deux + Trois = ___"',
    options: ['Quatre', 'Cinq', 'Six', 'Dix'],
    correctAnswer: 'Cinq',
  ),
  const QuizQuestion(
    id: 'q3-3',
    lessonId: 'lesson-3',
    type: QuizType.match,
    questionAr: 'صل الأرقام بلفظها الفرنسي الصحيح:',
    correctAnswer: 'match',
    matchPairs: [
      MatchPair(fr: 'Un', ar: '1'),
      MatchPair(fr: 'Trois', ar: '3'),
      MatchPair(fr: 'Six', ar: '6'),
      MatchPair(fr: 'Dix', ar: '10'),
    ],
  ),

  // Quiz for Lesson 4: Grammar
  const QuizQuestion(
    id: 'q4-1',
    lessonId: 'lesson-4',
    type: QuizType.mcq,
    questionAr:
        'أي من أدوات التنكير التالية تستخدم للمفرد المؤنث (Féminin singulier)؟',
    options: ['Un', 'Une', 'Des', 'Le'],
    correctAnswer: 'Une',
  ),
  const QuizQuestion(
    id: 'q4-2',
    lessonId: 'lesson-4',
    type: QuizType.fill,
    questionAr: 'املاً الفراغ بالأداة المناسبة لجمع الكتب: "___ livres"',
    options: ['Un', 'Une', 'Des', 'La'],
    correctAnswer: 'Des',
  ),

  // Quiz for Lesson 5: Family
  const QuizQuestion(
    id: 'q5-1',
    lessonId: 'lesson-5',
    type: QuizType.mcq,
    questionAr: 'ما معنى كلمة "Le frère" في شجرة العائلة؟',
    options: ['الأب', 'الأم', 'الأخ', 'الابن'],
    correctAnswer: 'الأخ',
  ),
  const QuizQuestion(
    id: 'q5-2',
    lessonId: 'lesson-5',
    type: QuizType.listening,
    questionAr: 'استمع جيداً واختر الكلمة الفرنسية المطابقة لـ "أمي اللطيفة":',
    audioText: 'Ma mère',
    options: ['Mon père', 'Ma sœur', 'Ma mère', 'La fille'],
    correctAnswer: 'Ma mère',
  ),

  // Quiz for Lesson 6: Conversation
  const QuizQuestion(
    id: 'q6-1',
    lessonId: 'lesson-6',
    type: QuizType.fill,
    questionAr: 'أكمل الفراغ للسؤال عن العمر: "Tu as quel ___ ?"',
    options: ['âge', 'nom', 'père', 'chapeau'],
    correctAnswer: 'âge',
  ),
  const QuizQuestion(
    id: 'q6-2',
    lessonId: 'lesson-6',
    type: QuizType.mcq,
    questionAr:
        'كيف تقول بالفرنسية "تشرفنا!" عندما تتعرف على شخص لأول مرة؟',
    options: ['Bonjour', 'Enchanté', 'Au revoir', 'Ça va'],
    correctAnswer: 'Enchanté',
  ),
  // Quiz for Lesson 8: Advanced
  const QuizQuestion(
    id: 'q8-1',
    lessonId: 'lesson-8',
    type: QuizType.mcq,
    questionAr:
        'اختر التصريف الصحيح للفعل (Aller) في زمن الشرط (Le conditionnel présent) مع الضمير Nous:',
    options: ['Nous allons', 'Nous irions', 'Nous allions', 'Nous irons'],
    correctAnswer: 'Nous irions',
  ),
  const QuizQuestion(
    id: 'q8-2',
    lessonId: 'lesson-8',
    type: QuizType.fill,
    questionAr:
        'أكمل الجملة باستخدام صيغة (Le subjonctif): "Il faut que tu ___ (Faire) tes devoirs."',
    options: ['fais', 'feras', 'fasses', 'faisais'],
    correctAnswer: 'fasses',
  ),
  const QuizQuestion(
    id: 'q8-3',
    lessonId: 'lesson-8',
    type: QuizType.listening,
    questionAr:
        'استمع إلى هذه العبارة المتقدمة التي تحتوي على ربط (Liaison) واختر الكتابة الصحيحة لها:',
    audioText: 'Ils ont un grand ami.',
    options: [
      'Ils ont un grand ami.',
      'Ils sont un grand ami.',
      'Ils ont une grande amie.',
      'Il a un grand ami.',
    ],
    correctAnswer: 'Ils ont un grand ami.',
  ),
  const QuizQuestion(
    id: 'q8-4',
    lessonId: 'lesson-8',
    type: QuizType.match,
    questionAr:
        'صل الكلمات الفرنسية المتقدمة بمرادفاتها الصحيحة:',
    correctAnswer: 'match',
    matchPairs: [
      MatchPair(fr: 'Éphémère', ar: 'مؤقت / عابر'),
      MatchPair(fr: 'Chronophage', ar: 'مضيع للوقت'),
      MatchPair(fr: 'Ubiquiste', ar: 'متواجد في كل مكان'),
      MatchPair(fr: 'Inéluctable', ar: 'حتمي / لا مفر منه'),
    ],
  ),
];

final quizQuestions = quizzesData;

