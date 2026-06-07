import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/app_provider.dart';
import '../data/quizzes_data.dart';
import '../models/quiz_question.dart';
import '../services/audio_service.dart';

class QuizScreen extends StatefulWidget {
  final String lessonId;
  const QuizScreen({super.key, required this.lessonId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int _score = 0;
  int _xpEarned = 0;
  String? _selectedAnswer;
  bool _answered = false;
  bool _quizCompleted = false;

  // Match state
  Map<String, String> _matchSelections = {};
  String? _selectedMatchFr;

  @override
  void initState() {
    super.initState();
    _questions = quizQuestions
        .where((q) => q.lessonId == widget.lessonId)
        .toList();
    if (_questions.isEmpty) {
      _quizCompleted = true;
    }
  }

  void _handleAnswer(String answer) {
    if (_answered) return;
    final question = _questions[_currentIndex];

    setState(() {
      _selectedAnswer = answer;
      _answered = true;
      if (answer == question.correctAnswer) {
        _score++;
        _xpEarned += 15;
      }
    });

    // Auto advance after delay
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      _nextQuestion();
    });
  }

  void _handleMatchSelect(String fr, String ar) {
    setState(() {
      _matchSelections[fr] = ar;
    });

    final question = _questions[_currentIndex];
    if (question.matchPairs != null &&
        _matchSelections.length == question.matchPairs!.length) {
      // Check all matches
      bool allCorrect = true;
      for (final pair in question.matchPairs!) {
        if (_matchSelections[pair.fr] != pair.ar) {
          allCorrect = false;
          break;
        }
      }
      setState(() {
        _answered = true;
        if (allCorrect) {
          _score++;
          _xpEarned += 20;
        }
      });
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (!mounted) return;
        _nextQuestion();
      });
    }
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _answered = false;
        _matchSelections = {};
        _selectedMatchFr = null;
      });
    } else {
      // Quiz finished
      setState(() => _quizCompleted = true);
      context.read<AppProvider>().completeQuiz(widget.lessonId, _xpEarned);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_quizCompleted) {
      return _buildResultScreen(context, isDark);
    }

    if (_questions.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('📝', style: TextStyle(fontSize: 60)),
              const SizedBox(height: 16),
              const Text(
                'لا توجد أسئلة لهذا الدرس حالياً',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('رجوع'),
              ),
            ],
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                    style: IconButton.styleFrom(
                      backgroundColor: isDark ? Colors.white12 : Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_currentIndex + 1) / _questions.length,
                        minHeight: 10,
                        backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _answered
                              ? (_selectedAnswer == question.correctAnswer
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFEF4444))
                              : const Color(0xFF2563EB),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_currentIndex + 1}/${_questions.length}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Question type badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _questionTypeLabel(question.type),
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2563EB),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Question text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                question.questionAr,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Audio button for listening questions
            if (question.type == QuizType.listening && question.audioText != null) ...[
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => AudioService.speakFrench(question.audioText!),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF2563EB).withOpacity(0.3),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.volume_up_rounded, color: Color(0xFF2563EB), size: 24),
                      SizedBox(width: 10),
                      Text(
                        'اضغط للاستماع',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: Color(0xFF2563EB),
                        ),
                      ),
                    ],
                  ),
                ),
              )
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .scale(begin: const Offset(1, 1), end: const Offset(1.03, 1.03), duration: 1000.ms),
            ],

            const SizedBox(height: 28),

            // Options
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: question.type == QuizType.match
                    ? _buildMatchQuestion(question, isDark)
                    : _buildOptionsQuestion(question, isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionsQuestion(QuizQuestion question, bool isDark) {
    if (question.options == null) return const SizedBox.shrink();

    return Column(
      children: question.options!.map((option) {
        final isSelected = _selectedAnswer == option;
        final isCorrect = option == question.correctAnswer;

        Color bgColor;
        Color borderColor;
        Color textColor;

        if (!_answered) {
          bgColor = isDark ? Colors.white.withOpacity(0.06) : Colors.white;
          borderColor = isDark ? Colors.white12 : Colors.grey.shade200;
          textColor = isDark ? Colors.white : const Color(0xFF1E3A8A);
        } else if (isCorrect) {
          bgColor = const Color(0xFF10B981).withOpacity(0.1);
          borderColor = const Color(0xFF10B981);
          textColor = const Color(0xFF10B981);
        } else if (isSelected && !isCorrect) {
          bgColor = const Color(0xFFEF4444).withOpacity(0.1);
          borderColor = const Color(0xFFEF4444);
          textColor = const Color(0xFFEF4444);
        } else {
          bgColor = isDark ? Colors.white.withOpacity(0.03) : Colors.grey.shade50;
          borderColor = isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade200;
          textColor = Colors.grey.shade400;
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: GestureDetector(
            onTap: () => _handleAnswer(option),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor, width: isSelected || (_answered && isCorrect) ? 2 : 1),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      option,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                      textDirection: TextDirection.ltr,
                    ),
                  ),
                  if (_answered && isCorrect)
                    const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 22),
                  if (_answered && isSelected && !isCorrect)
                    const Icon(Icons.cancel_rounded, color: Color(0xFFEF4444), size: 22),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMatchQuestion(QuizQuestion question, bool isDark) {
    if (question.matchPairs == null) return const SizedBox.shrink();

    final pairs = question.matchPairs!;
    final frItems = pairs.map((p) => p.fr).toList();
    final arItems = pairs.map((p) => p.ar).toList()..shuffle();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اختر الزوج المناسب:',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey),
        ),
        const SizedBox(height: 12),
        // French items
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: frItems.map((fr) {
            final isSelected = _selectedMatchFr == fr;
            final isMatched = _matchSelections.containsKey(fr);

            return GestureDetector(
              onTap: _answered
                  ? null
                  : () => setState(() => _selectedMatchFr = fr),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isMatched
                      ? const Color(0xFF10B981).withOpacity(0.1)
                      : (isSelected ? const Color(0xFF2563EB).withOpacity(0.1) : Colors.white),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isMatched
                        ? const Color(0xFF10B981)
                        : (isSelected ? const Color(0xFF2563EB) : Colors.grey.shade300),
                    width: isSelected || isMatched ? 2 : 1,
                  ),
                ),
                child: Text(
                  fr,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: isMatched ? const Color(0xFF10B981) : const Color(0xFF2563EB),
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 12),
        // Arabic items
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: arItems.map((ar) {
            final isUsed = _matchSelections.containsValue(ar);

            return GestureDetector(
              onTap: (_answered || isUsed || _selectedMatchFr == null)
                  ? null
                  : () => _handleMatchSelect(_selectedMatchFr!, ar),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isUsed ? Colors.grey.shade100 : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isUsed ? Colors.grey.shade300 : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  ar,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isUsed ? Colors.grey.shade400 : Colors.grey.shade700,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildResultScreen(BuildContext context, bool isDark) {
    final totalQuestions = _questions.isEmpty ? 1 : _questions.length;
    final percentage = _questions.isEmpty ? 0 : ((_score / totalQuestions) * 100).round();
    final isPerfect = percentage == 100;
    final isGood = percentage >= 70;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isPerfect ? '🏆' : (isGood ? '🎉' : '💪'),
                  style: const TextStyle(fontSize: 72),
                ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                const SizedBox(height: 24),
                Text(
                  isPerfect
                      ? 'ممتاز! نتيجة كاملة!'
                      : (isGood ? 'أحسنت! نتيجة جيدة' : 'استمر في التعلم!'),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                  ),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 20),
                // Score card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isDark ? Colors.white10 : Colors.grey.shade200,
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _statItem('الإجابات الصحيحة', '$_score/$totalQuestions', const Color(0xFF10B981)),
                          _statItem('النسبة', '$percentage%', const Color(0xFF2563EB)),
                          _statItem('XP مكتسب', '+$_xpEarned', const Color(0xFFF59E0B)),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'العودة للدروس',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 700.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade500,
          ),
        ),
      ],
    );
  }

  String _questionTypeLabel(QuizType type) {
    switch (type) {
      case QuizType.mcq:
        return '🔘 اختيار من متعدد';
      case QuizType.fill:
        return '✏️ أكمل الفراغ';
      case QuizType.match:
        return '🔗 وصل الأزواج';
      case QuizType.listening:
        return '🎧 استماع';
    }
  }
}
