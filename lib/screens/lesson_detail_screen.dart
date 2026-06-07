import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/lesson.dart';
import '../providers/app_provider.dart';
import '../services/audio_service.dart';
import 'quiz_screen.dart';

class LessonDetailScreen extends StatelessWidget {
  final Lesson lesson;
  const LessonDetailScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final isDark = provider.isDark;
    final isCompleted = provider.progress.completedLessons.contains(lesson.id);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: isDark ? Colors.white12 : Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lesson.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                          ),
                        ),
                        Text(
                          lesson.titleFr,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                          textDirection: TextDirection.ltr,
                        ),
                      ],
                    ),
                  ),
                  if (isCompleted)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_circle, size: 14, color: Color(0xFF10B981)),
                          SizedBox(width: 4),
                          Text(
                            'مكتمل',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2563EB).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        lesson.description,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                          height: 1.7,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Vocabulary
                    if (lesson.content.vocabulary != null && lesson.content.vocabulary!.isNotEmpty) ...[
                      _sectionTitle('📚 المفردات', isDark),
                      const SizedBox(height: 12),
                      ...lesson.content.vocabulary!.map((item) => _buildVocabCard(context, item, isDark)),
                      const SizedBox(height: 20),
                    ],

                    // Grammar
                    if (lesson.content.grammar != null && lesson.content.grammar!.isNotEmpty) ...[
                      _sectionTitle('📝 القواعد النحوية', isDark),
                      const SizedBox(height: 12),
                      ...lesson.content.grammar!.map((rule) => _buildGrammarCard(context, rule, isDark)),
                      const SizedBox(height: 20),
                    ],

                    // Dialogue
                    if (lesson.content.dialogue != null && lesson.content.dialogue!.isNotEmpty) ...[
                      _sectionTitle('💬 المحادثة التفاعلية', isDark),
                      const SizedBox(height: 12),
                      ...lesson.content.dialogue!.map((d) => _buildDialogueCard(context, d, isDark)),
                      const SizedBox(height: 20),
                    ],

                    // Tips
                    if (lesson.content.tips != null && lesson.content.tips!.isNotEmpty) ...[
                      _sectionTitle('💡 نصائح مهمة', isDark),
                      const SizedBox(height: 12),
                      ...lesson.content.tips!.map((tip) => _buildTipCard(tip, isDark)),
                      const SizedBox(height: 20),
                    ],

                    // Action buttons
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 52,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => QuizScreen(lessonId: lesson.id),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.quiz_rounded, size: 18),
                              label: const Text(
                                'ابدأ الاختبار',
                                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                            ),
                          ),
                        ),
                        if (!isCompleted) ...[
                          const SizedBox(width: 12),
                          SizedBox(
                            height: 52,
                            child: OutlinedButton(
                              onPressed: () {
                                provider.completeLesson(lesson.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text('تم تسجيل الدرس كمكتمل! 🎉'),
                                    backgroundColor: const Color(0xFF10B981),
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xFF10B981)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Color(0xFF10B981),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w900,
        color: isDark ? Colors.white : const Color(0xFF1E3A8A),
      ),
    );
  }

  Widget _buildVocabCard(BuildContext context, VocabularyItem item, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(
                      item.word,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: isDark ? const Color(0xFF93C5FD) : const Color(0xFF2563EB),
                      ),
                      textDirection: TextDirection.ltr,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '[${item.phonetic}]',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => AudioService.speakFrench(item.word),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.volume_up_rounded,
                    size: 18,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            item.translation,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
            ),
          ),
          if (item.exampleFr != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.03) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.exampleFr!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2563EB),
                    ),
                    textDirection: TextDirection.ltr,
                  ),
                  if (item.exampleAr != null)
                    Text(
                      item.exampleAr!,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGrammarCard(BuildContext context, GrammarRule rule, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFF8B5CF6).withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            rule.title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: isDark ? const Color(0xFFC4B5FD) : const Color(0xFF7C3AED),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            rule.ruleAr,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            rule.ruleFr,
            style: TextStyle(
              fontSize: 11,
              fontStyle: FontStyle.italic,
              color: Colors.grey.shade500,
            ),
            textDirection: TextDirection.ltr,
          ),
          if (rule.table != null && rule.table!.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...rule.table!.map((row) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.03) : const Color(0xFFF5F3FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Text(
                        row.fr,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF7C3AED),
                        ),
                        textDirection: TextDirection.ltr,
                      ),
                      const SizedBox(width: 12),
                      const Text('→', style: TextStyle(color: Colors.grey)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          row.ar,
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
          if (rule.examples.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...rule.examples.map((ex) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.03) : const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              ex.fr,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF7C3AED),
                              ),
                              textDirection: TextDirection.ltr,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => AudioService.speakFrench(ex.fr),
                            child: const Icon(Icons.volume_up_rounded, size: 16, color: Color(0xFF7C3AED)),
                          ),
                        ],
                      ),
                      Text(ex.ar, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                      Text('[${ex.phonetic}]', style: TextStyle(fontSize: 10, color: Colors.grey.shade400)),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }

  Widget _buildDialogueCard(BuildContext context, ConversationDialogue d, bool isDark) {
    final isHaithem = d.speaker.toLowerCase() == 'haithem';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: isHaithem ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          if (isHaithem)
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF2563EB).withOpacity(0.1),
              child: const Text('👨', style: TextStyle(fontSize: 18)),
            ),
          if (isHaithem) const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isHaithem
                    ? (isDark ? Colors.white.withOpacity(0.06) : const Color(0xFFEFF6FF))
                    : (isDark ? const Color(0xFF2563EB).withOpacity(0.2) : const Color(0xFF2563EB)),
                borderRadius: BorderRadius.circular(18).copyWith(
                  bottomRight: isHaithem ? const Radius.circular(4) : null,
                  bottomLeft: !isHaithem ? const Radius.circular(4) : null,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.speaker,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: isHaithem
                          ? const Color(0xFF2563EB)
                          : (isDark ? Colors.white70 : Colors.white70),
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => AudioService.speakFrench(d.text),
                    child: Text(
                      d.text,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isHaithem
                            ? (isDark ? Colors.white : const Color(0xFF1E3A8A))
                            : Colors.white,
                      ),
                      textDirection: TextDirection.ltr,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    d.translation,
                    style: TextStyle(
                      fontSize: 11,
                      color: isHaithem ? Colors.grey.shade500 : Colors.white70,
                    ),
                  ),
                  Text(
                    '[${d.phonetic}]',
                    style: TextStyle(
                      fontSize: 10,
                      color: isHaithem ? Colors.grey.shade400 : Colors.white54,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!isHaithem) const SizedBox(width: 8),
          if (!isHaithem)
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFFEC4899).withOpacity(0.1),
              child: const Text('👩', style: TextStyle(fontSize: 18)),
            ),
        ],
      ),
    );
  }

  Widget _buildTipCard(String tip, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFFF59E0B).withOpacity(0.08) : const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFF59E0B).withOpacity(0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('💡', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              tip,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
