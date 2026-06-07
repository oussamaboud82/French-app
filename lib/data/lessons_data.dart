import '../models/lesson.dart';

final List<Lesson> lessonsData = [
  // Lesson 1: الحروف الهجائية الفرنسية
  Lesson(
    id: 'lesson-1',
    title: 'الحروف الهجائية الفرنسية',
    titleFr: "L'alphabet Français",
    category: LessonCategory.alphabet,
    description:
        'تعرف على الحروف الـ 26 للغة الفرنسية مع كيفية نطقها الصحيحة وأمثلة مصورة ومسموعة لكل حرف.',
    xpReward: 100,
    content: LessonContent(
      vocabulary: [
        const VocabularyItem(
          id: 'l1-1',
          word: 'A',
          translation: 'أ (مثال: Avion - طائرة)',
          phonetic: 'آ',
        ),
        const VocabularyItem(
          id: 'l1-2',
          word: 'B',
          translation: 'ب (مثال: Ballon - كرة)',
          phonetic: 'بيه',
        ),
        const VocabularyItem(
          id: 'l1-3',
          word: 'C',
          translation: 'س/ك (مثال: Chat - قط)',
          phonetic: 'سيه',
        ),
        const VocabularyItem(
          id: 'l1-4',
          word: 'D',
          translation: 'د (مثال: Dauphin - دلفين)',
          phonetic: 'ديه',
        ),
        const VocabularyItem(
          id: 'l1-5',
          word: 'E',
          translation: 'هـ (مثال: Éléphant - فيل)',
          phonetic: 'أو',
        ),
        const VocabularyItem(
          id: 'l1-6',
          word: 'F',
          translation: 'ف (مثال: Fleur - زهرة)',
          phonetic: 'إف',
        ),
        const VocabularyItem(
          id: 'l1-7',
          word: 'G',
          translation: 'ج (مثال: Girafe - زرافة)',
          phonetic: 'جيه',
        ),
        const VocabularyItem(
          id: 'l1-8',
          word: 'H',
          translation: 'ح/هـ (مثال: Hibou - بومة - الحرف صامت لا ينطق عادة)',
          phonetic: 'آش',
        ),
        const VocabularyItem(
          id: 'l1-9',
          word: 'I',
          translation: 'ي (مثال: Image - صورة)',
          phonetic: 'إي',
        ),
        const VocabularyItem(
          id: 'l1-10',
          word: 'J',
          translation: 'ج معطشة (مثال: Journal - صحيفة)',
          phonetic: 'جي',
        ),
      ],
      tips: [
        'يتكون الأبجدية الفرنسية من 26 حرفاً، وهي نفس حروف اللغة الإنجليزية ولكن بنطق مختلف تماماً.',
        'الحرف H في اللغة الفرنسية يسمى (H muet) ولا يُنطق أبداً في بداية الكلمات.',
        'هناك حروف علة (voyelles) وعددها 6: A, E, I, O, U, Y ولها دور كبير في تشكيل نطق الكلمات.',
      ],
      phoneticGuide:
          'اضغط على زر الاستماع للتعرف على الفرق الدقيق بين طريقة نطق الحروف الفرنسية وتطابقها السمعي.',
    ),
  ),

  // Lesson 2: التحيات وقواعد اللياقة
  Lesson(
    id: 'lesson-2',
    title: 'التحيات وقواعد اللياقة',
    titleFr: 'Les Salutations',
    category: LessonCategory.greetings,
    description:
        'تعلم كيف تبدأ محادثة بالفرنسية، وتحيي الناس في أوقات النهار المختلفة، وتستخدم الكلمات الراقية للاستئذان والشكر.',
    xpReward: 120,
    content: LessonContent(
      vocabulary: [
        const VocabularyItem(
          id: 'l2-1',
          word: 'Bonjour',
          translation: 'صباح الخير / مرحباً (رسمي)',
          phonetic: 'بونجور',
          exampleFr: 'Bonjour monsieur!',
          exampleAr: 'صباح الخير يا سيدي!',
        ),
        const VocabularyItem(
          id: 'l2-2',
          word: 'Bonsoir',
          translation: 'مساء الخير (يستعمل بعد العصر)',
          phonetic: 'بونسوار',
          exampleFr: 'Bonsoir madame.',
          exampleAr: 'مساء الخير يا سيدتي.',
        ),
        const VocabularyItem(
          id: 'l2-3',
          word: 'Salut',
          translation: 'مرحباً / سلام (غير رسمي بين الأصدقاء)',
          phonetic: 'سالو',
          exampleFr: 'Salut mon ami!',
          exampleAr: 'مرحباً يا صديقي!',
        ),
        const VocabularyItem(
          id: 'l2-4',
          word: 'Merci',
          translation: 'شكراً لك',
          phonetic: 'ميرسي',
          exampleFr: 'Merci beaucoup.',
          exampleAr: 'شكراً جزيلاً.',
        ),
        const VocabularyItem(
          id: 'l2-5',
          word: "S'il vous plaît",
          translation: 'من فضلك (للجمع أو الاحترام)',
          phonetic: 'سيل فو بليه',
          exampleFr: "Un café, s'il vous plaît.",
          exampleAr: 'قهوة، من فضلك.',
        ),
        const VocabularyItem(
          id: 'l2-6',
          word: 'Au revoir',
          translation: 'إلى اللقاء',
          phonetic: 'أو روفوار',
          exampleFr: 'Au revoir et à bientôt.',
          exampleAr: 'إلى اللقاء والقاك قريباً.',
        ),
        const VocabularyItem(
          id: 'l2-7',
          word: 'Comment ça va?',
          translation: 'كيف حالك؟',
          phonetic: 'كومان سا فا؟',
          exampleFr: 'Salut! Comment ça va?',
          exampleAr: 'أهلاً! كيف حالك؟',
        ),
        const VocabularyItem(
          id: 'l2-8',
          word: 'Ça va bien',
          translation: 'أنا بخير / الأمور تسير جيداً',
          phonetic: 'سا فا بيان',
          exampleFr: 'Oui, ça va bien merci.',
          exampleAr: 'نعم، أنا بخير شكراً.',
        ),
      ],
      tips: [
        'تعتبر التحيات في فرنسا من أساسيات اللياقة التي يجب البدء بها عند الدخول إلى أي محل أو مقهى.',
        'استخدم "S\'il vous plaît" للاحترام مع الغرباء، واستخدم "S\'il te plaît" مع أصدقائك المقربين وأفراد عائلتك.',
      ],
    ),
  ),

  // Lesson 3: الأرقام من 0 إلى 20
  Lesson(
    id: 'lesson-3',
    title: 'الأرقام من 0 إلى 20',
    titleFr: 'Les Nombres de 0 à 20',
    category: LessonCategory.numbers,
    description:
        'احفظ الأرقام الأساسية في اللغة الفرنسية. هذا الدرس سيساعدك عد الأشياء، تحديد التواريخ، وإجراء المعاملات المالية البسيطة.',
    xpReward: 110,
    content: LessonContent(
      vocabulary: [
        const VocabularyItem(
          id: 'l3-0',
          word: 'Zéro',
          translation: '0 (صفر)',
          phonetic: 'زيرو',
        ),
        const VocabularyItem(
          id: 'l3-1',
          word: 'Un',
          translation: '1 (واحد)',
          phonetic: 'آن',
        ),
        const VocabularyItem(
          id: 'l3-2',
          word: 'Deux',
          translation: '2 (اثنان)',
          phonetic: 'دو',
        ),
        const VocabularyItem(
          id: 'l3-3',
          word: 'Trois',
          translation: '3 (ثلاثة)',
          phonetic: 'تروا',
        ),
        const VocabularyItem(
          id: 'l3-4',
          word: 'Quatre',
          translation: '4 (أربعة)',
          phonetic: 'كاتر',
        ),
        const VocabularyItem(
          id: 'l3-5',
          word: 'Cinq',
          translation: '5 (خمسة)',
          phonetic: 'سانك',
        ),
        const VocabularyItem(
          id: 'l3-6',
          word: 'Six',
          translation: '6 (ستة)',
          phonetic: 'سيس',
        ),
        const VocabularyItem(
          id: 'l3-7',
          word: 'Sept',
          translation: '7 (سبعة - حرف p صامت)',
          phonetic: 'سيت',
        ),
        const VocabularyItem(
          id: 'l3-8',
          word: 'Huit',
          translation: '8 (ثمانية)',
          phonetic: 'ويت',
        ),
        const VocabularyItem(
          id: 'l3-9',
          word: 'Neuf',
          translation: '9 (تسعة)',
          phonetic: 'نوف',
        ),
        const VocabularyItem(
          id: 'l3-10',
          word: 'Dix',
          translation: '10 (عشرة)',
          phonetic: 'ديس',
        ),
        const VocabularyItem(
          id: 'l3-11',
          word: 'Onze',
          translation: '11 (أحد عشر)',
          phonetic: 'أونز',
        ),
        const VocabularyItem(
          id: 'l3-12',
          word: 'Douze',
          translation: '12 (اثنا عشر)',
          phonetic: 'دوز',
        ),
        const VocabularyItem(
          id: 'l3-13',
          word: 'Treize',
          translation: '13 (ثلاثة عشر)',
          phonetic: 'تريز',
        ),
        const VocabularyItem(
          id: 'l3-14',
          word: 'Quatorze',
          translation: '14 (أربعة عشر)',
          phonetic: 'كاتورز',
        ),
        const VocabularyItem(
          id: 'l3-15',
          word: 'Quinze',
          translation: '15 (خمسة عشر)',
          phonetic: 'كانز',
        ),
        const VocabularyItem(
          id: 'l3-16',
          word: 'Seize',
          translation: '16 (ستة عشر)',
          phonetic: 'سيز',
        ),
        const VocabularyItem(
          id: 'l3-17',
          word: 'Dix-sept',
          translation: '17 (سبعة عشر)',
          phonetic: 'ديس سيت',
        ),
        const VocabularyItem(
          id: 'l3-18',
          word: 'Dix-huit',
          translation: '18 (ثمانية عشر)',
          phonetic: 'ديز ويت',
        ),
        const VocabularyItem(
          id: 'l3-19',
          word: 'Dix-neuf',
          translation: '19 (تسعة عشر)',
          phonetic: 'ديز نوف',
        ),
        const VocabularyItem(
          id: 'l3-20',
          word: 'Vingt',
          translation: '20 (عشرون - الحرفان g و t صامتان)',
          phonetic: 'فان',
        ),
      ],
      tips: [
        'انتبه أن الأرقام الفرنسية من 17 و18 و19 هي مركبة: Dix-sept تعني حرفياً "عشرة وسبعة".',
        'انتبه لنطق الرقم 20 (Vingt)، الحروف الأخيرة صامتة تماماً ويتم نطقها "فان" بصوت أنفي.',
      ],
    ),
  ),

  // Lesson 4: المذكر والمؤنث وأدوات التنكير
  Lesson(
    id: 'lesson-4',
    title: 'المذكر والمؤنث وأدوات التنكير',
    titleFr: 'Le Genre et Les Articles',
    category: LessonCategory.grammar,
    description:
        'كل اسم في الفرنسية هو إما مذكر أو مؤنث. تعلم كيف تميز بينهما باستخدام أدوات التنكير (Un, Une, Des).',
    xpReward: 150,
    content: LessonContent(
      grammar: [
        GrammarRule(
          id: 'g1-1',
          title: 'الفرق المذكر والمؤنث (Masculin & Féminin)',
          ruleAr:
              'في اللغة الفرنسية، تنقسم الأسماء إلى مذكر ومؤنث. لا يتطابق الجندر دائماً مع اللغة العربية؛ فقد يكون الشيء مؤنثاً في العربية ومذكراً في الفرنسية، مثل الكتاب (مذكر بالعربية، مذكر بالفرنسية "Un livre")، والسيارة (مؤنث بالعربية، مؤنث بالفرنسية "Une voiture").',
          ruleFr:
              'Tous les noms en français ont un genre: masculin ou féminin. On utilise des articles pour les identifier.',
          examples: [
            const GrammarExample(
              fr: 'Un livre',
              ar: 'كتاب (مذكر)',
              phonetic: 'آن ليفغ',
            ),
            const GrammarExample(
              fr: 'Une table',
              ar: 'طاولة (مؤنث)',
              phonetic: 'أون تابل',
            ),
            const GrammarExample(
              fr: 'Des stylos',
              ar: 'أقلام (جمع مذكر)',
              phonetic: 'ديه ستيلو',
            ),
            const GrammarExample(
              fr: 'Des pommes',
              ar: 'تفاح (جمع مؤنث)',
              phonetic: 'ديه بوم',
            ),
          ],
        ),
        GrammarRule(
          id: 'g1-2',
          title: 'أدوات التنكير (Les articles indéfinis)',
          ruleAr:
              'نستعمل أدوات التنكير للإشارة لشيء غير محدد أو نكرة. وهي ثلاث أدوات رئيسية:\n1. Un للـمفرد المذكر\n2. Une للـمفرد المؤنث\n3. Des للـجمع بنوعيه',
          ruleFr:
              'Les articles indéfinis sont: Un (masculin singulier), Une (féminin singulier), et Des (pluriel).',
          table: [
            const TableEntry(fr: 'Un garçon', ar: 'ولد (مفرد مذكر)'),
            const TableEntry(fr: 'Une fille', ar: 'بنت (مفرد مؤنث)'),
            const TableEntry(fr: 'Des enfants', ar: 'أطفال (جمع)'),
          ],
          examples: [
            const GrammarExample(
              fr: 'Un chat cherche une souris.',
              ar: 'قط (نكرة مذكر) يبحث عن فأرة (نكرة مؤنث).',
              phonetic: 'آن شا شيرش أون سوري',
            ),
          ],
        ),
      ],
      tips: [
        'لحفظ الكلمات بشكل صحيح، احفظ دائماً الكلمة مع أداة التنكير الخاصة بها لتتذكر هل هي مذكر (un) أم مؤنث (une).',
        'حرف S في نهاية "Des" و "les" لا ينطق إلا إذا كانت الكلمة التالية تبدأ بحرف علة (Voyelle)، وهذا يسمى بالربط (La liaison).',
      ],
    ),
  ),

  // Lesson 5: أفراد العائلة والأقارب
  Lesson(
    id: 'lesson-5',
    title: 'أفراد العائلة والأقارب',
    titleFr: 'La Famille',
    category: LessonCategory.vocabulary,
    description:
        'تعلم أهم الأسماء المستخدمة للتعبير عن قرابتك وعائلتك الكبيرة والصغيرة باللغة الفرنسية وتحدث عن المقربين إليك.',
    xpReward: 130,
    content: LessonContent(
      vocabulary: [
        const VocabularyItem(
          id: 'l5-1',
          word: 'Le père',
          translation: 'الأب',
          phonetic: 'لُه بير',
          exampleFr: "Mon père s'appelle Ahmed.",
          exampleAr: 'أبي يسمّى أحمد.',
        ),
        const VocabularyItem(
          id: 'l5-2',
          word: 'La mère',
          translation: 'الأم',
          phonetic: 'لا مير',
          exampleFr: 'Ma mère est gentille.',
          exampleAr: 'أمي لطيفة.',
        ),
        const VocabularyItem(
          id: 'l5-3',
          word: 'Le frère',
          translation: 'الأخ',
          phonetic: 'لُه فرير',
          exampleFr: "J'ai un grand frère.",
          exampleAr: 'عندي أخ كبير.',
        ),
        const VocabularyItem(
          id: 'l5-4',
          word: 'La sœur',
          translation: 'الأخت',
          phonetic: 'لا سور',
          exampleFr: 'Ma sœur adore le français.',
          exampleAr: 'أختي تعشق الفرنسية.',
        ),
        const VocabularyItem(
          id: 'l5-5',
          word: 'Le grand-père',
          translation: 'الجد',
          phonetic: 'لُه غران بير',
          exampleFr: 'Mon grand-père raconte des histoires.',
          exampleAr: 'جدي يروي قصصاً.',
        ),
        const VocabularyItem(
          id: 'l5-6',
          word: 'La grand-mère',
          translation: 'الجدة',
          phonetic: 'لا غران مير',
        ),
        const VocabularyItem(
          id: 'l5-7',
          word: 'Le fils',
          translation: 'الابن (حرف l صامت، ننطق الـ s)',
          phonetic: 'لُه فيس',
        ),
        const VocabularyItem(
          id: 'l5-8',
          word: 'La fille',
          translation: 'الابنة / البنت',
          phonetic: 'لا فيّ',
        ),
      ],
      tips: [
        'للتعبير عن الملكية نقول: Mon للمذكر (Mon père - أبي)، و Ma للمؤنث (Ma mère - أمي)، و Mes للجمع (Mes parents - والدَيّ).',
      ],
    ),
  ),

  // Lesson 6: التعارف وتقديم النفس
  Lesson(
    id: 'lesson-6',
    title: 'التعارف وتقديم النفس',
    titleFr: 'Se Présenter',
    category: LessonCategory.conversation,
    description:
        'شاهد محادثة تفاعلية بين شخصين يتعرفان لأول مرة، وتعلم كيف تقدم اسمك، عمرك وجنسيتك.',
    xpReward: 140,
    content: LessonContent(
      dialogue: [
        const ConversationDialogue(
          speaker: 'Sarah',
          text: "Bonjour! Comment tu t'appelles?",
          translation: 'مرحباً! ما اسمك؟',
          phonetic: 'بونجور! كومان تو تابيل؟',
        ),
        const ConversationDialogue(
          speaker: 'Haithem',
          text: "Bonjour! Je m'appelle Haithem. Et toi?",
          translation: 'مرحباً! اسمي هيثم. وأنتِ؟',
          phonetic: 'بونجور! جُه مابيل هيثم. إي توا؟',
        ),
        const ConversationDialogue(
          speaker: 'Sarah',
          text: "Moi c'est Sarah. Enchantée!",
          translation: 'أنا سارة. تشرفنا!',
          phonetic: 'موا سيه سارة. أنشانتيه!',
        ),
        const ConversationDialogue(
          speaker: 'Haithem',
          text: 'Enchanté Sarah. Tu as quel âge?',
          translation: 'تشرفنا يا سارة. كم عمركِ؟',
          phonetic: 'أنشانتيه سارة. تو آ كيل آج؟',
        ),
        const ConversationDialogue(
          speaker: 'Sarah',
          text: "J'ai 25 ans. Et toi?",
          translation: 'عمري 25 سنة. وأنت؟',
          phonetic: 'جيه فان سانك آن. إي توا؟',
        ),
        const ConversationDialogue(
          speaker: 'Haithem',
          text: "J'ai 27 ans. Bienvenue!",
          translation: 'عمري 27 سنة. مرحباً بكِ!',
          phonetic: 'جيه فان سيت آن. بيانفونو!',
        ),
      ],
      tips: [
        'للسؤال عن الاسم بشكل ودي نقول: "Comment tu t\'appelles ?" وللشكل الرسمي نقول: "Comment vous vous appelez ?".',
        'كلمة Enchanté تُكتب بإضافة "e" إضافية في نهايتها إذا كانت المتحدثة أنثى (Enchantée)، لكن النطق متطابق تماماً!',
      ],
    ),
  ),

  // Lesson 7: نطق الحروف الصوتية والأنفية
  Lesson(
    id: 'lesson-7',
    title: 'نطق الحروف الصوتية والأنفية',
    titleFr: 'La Prononciation',
    category: LessonCategory.pronunciation,
    description:
        'تمارين وتوجيهات عملية لإتقان أهم الفروق السمعية ونطق حرف الغين (R) والأصوات الأنفية الخاصة بالفرنسية.',
    xpReward: 120,
    content: LessonContent(
      vocabulary: [
        const VocabularyItem(
          id: 'l7-1',
          word: 'Le pain',
          translation: 'الخبز (صوت أنفي IN)',
          phonetic: 'لُه بان',
        ),
        const VocabularyItem(
          id: 'l7-2',
          word: 'Le pont',
          translation: 'الجسر (صوت أنفي ON)',
          phonetic: 'لُه بون',
        ),
        const VocabularyItem(
          id: 'l7-3',
          word: 'La rue',
          translation: 'الشارع (نطق حرف U المميز الفرنسي)',
          phonetic: 'لا رو',
        ),
        const VocabularyItem(
          id: 'l7-4',
          word: 'La roue',
          translation: 'العجلة (نطق الصوت OU العادي)',
          phonetic: 'لا روو',
        ),
        const VocabularyItem(
          id: 'l7-5',
          word: 'La voix',
          translation: 'الصوت (حرف x صامت ونطق OI كـ "وا")',
          phonetic: 'لا كوان',
        ),
      ],
      tips: [
        'حرف "R" في الفرنسية يُنطق كصوت الغين "غ" في الغالبية العظمى من المناطق الفرنسية.',
        'للفرق بين U و OU: لنطق U، اضمم شفتيك كأنك ستنطق الواو، وحاول إطلاق صوت الياء. أما OU فهو كصوت الواو العربية تماماً.',
      ],
    ),
  ),

  // Lesson 8: تحديات متقدمة للمحترفين
  Lesson(
    id: 'lesson-8',
    title: 'تحدي المحترفين والمتمرسين',
    titleFr: 'Le Défi des Experts',
    category: LessonCategory.grammar,
    description:
        'هذا القسم مخصص للذين يمتلكون خبرة سابقة في اللغة الفرنسية. اختبر مهاراتك في القواعد المعقدة والأزمنة المتقدمة والمفردات الصعبة.',
    xpReward: 300,
    content: LessonContent(
      tips: [
        'يتضمن هذا التحدي أسئلة في أزمنة متقدمة مثل (Le subjonctif) و (Le conditionnel).',
        'تذكر دائماً الانتباه للتطابق (L\'accord) في الأفعال المركبة.',
        'لا تتردد في خوض الاختبار أكثر من مرة حتى تتقن هذه المفاهيم الصعبة.',
      ],
    ),
  ),
];

final lessons = lessonsData;

