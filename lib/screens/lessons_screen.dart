import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/app_provider.dart';
import '../data/lessons_data.dart';
import '../models/lesson.dart';
import '../services/audio_service.dart';
import 'lesson_detail_screen.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  IconData _categoryIcon(LessonCategory cat) {
    switch (cat) {
      case LessonCategory.alphabet:
        return Icons.abc_rounded;
      case LessonCategory.greetings:
        return Icons.waving_hand_rounded;
      case LessonCategory.numbers:
        return Icons.pin_rounded;
      case LessonCategory.grammar:
        return Icons.rule_rounded;
      case LessonCategory.vocabulary:
        return Icons.family_restroom_rounded;
      case LessonCategory.conversation:
        return Icons.chat_bubble_rounded;
      case LessonCategory.pronunciation:
        return Icons.record_voice_over_rounded;
    }
  }

  Color _categoryColor(LessonCategory cat) {
    switch (cat) {
      case LessonCategory.alphabet:
        return const Color(0xFF3B82F6);
      case LessonCategory.greetings:
        return const Color(0xFF10B981);
      case LessonCategory.numbers:
        return const Color(0xFFF59E0B);
      case LessonCategory.grammar:
        return const Color(0xFF8B5CF6);
      case LessonCategory.vocabulary:
        return const Color(0xFFEC4899);
      case LessonCategory.conversation:
        return const Color(0xFF06B6D4);
      case LessonCategory.pronunciation:
        return const Color(0xFFEF4444);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final progress = provider.progress;
    final isDark = provider.isDark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'فهرس الدروس',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${lessons.length} دروس متوفرة · ${progress.completedLessons.length} مكتملة',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),

            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: lessons.isEmpty
                      ? 0
                      : progress.completedLessons.length / lessons.length,
                  minHeight: 8,
                  backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Lessons list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: lessons.length,
                itemBuilder: (context, index) {
                  final lesson = lessons[index];
                  final isCompleted = progress.completedLessons.contains(lesson.id);
                  final color = _categoryColor(lesson.category);
                  final icon = _categoryIcon(lesson.category);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LessonDetailScreen(lesson: lesson),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isCompleted
                                ? const Color(0xFF10B981).withOpacity(0.4)
                                : (isDark ? Colors.white10 : Colors.grey.shade200),
                            width: isCompleted ? 2 : 1,
                          ),
                          boxShadow: isDark
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                        ),
                        child: Row(
                          children: [
                            // Icon
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: isCompleted
                                  ? Icon(Icons.check_circle_rounded,
                                      color: const Color(0xFF10B981), size: 28)
                                  : Icon(icon, color: color, size: 26),
                            ),
                            const SizedBox(width: 14),
                            // Text
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lesson.title,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    lesson.titleFr,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textDirection: TextDirection.ltr,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: color.withOpacity(0.08),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          '+${lesson.xpReward} XP',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: color,
                                          ),
                                        ),
                                      ),
                                      if (isCompleted) ...[
                                        const SizedBox(width: 8),
                                        const Text(
                                          '✅ مكتمل',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF10B981),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_left_rounded,
                              color: Colors.grey.shade400,
                              size: 24,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: (100 * index).ms).slideX(begin: 0.05);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
