import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/app_provider.dart';
import '../services/audio_service.dart';
import '../data/expressions_data.dart';

class SpeakingScreen extends StatefulWidget {
  const SpeakingScreen({super.key});

  @override
  State<SpeakingScreen> createState() => _SpeakingScreenState();
}

class _SpeakingScreenState extends State<SpeakingScreen> {
  int _currentExercise = 0;
  bool _isListening = false;
  bool _showResult = false;
  bool _success = false;

  void _startListening() {
    setState(() {
      _isListening = true;
      _showResult = false;
    });
    // Simulate listening for 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _isListening = false;
        _showResult = true;
        // Simulate random success (70% chance)
        _success = DateTime.now().millisecond % 10 < 7;
      });
      if (_success) {
        context.read<AppProvider>().addXP(speakingExercises[_currentExercise].points);
      }
    });
  }

  void _nextExercise() {
    if (_currentExercise < speakingExercises.length - 1) {
      setState(() {
        _currentExercise++;
        _showResult = false;
        _success = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppProvider>().isDark;
    final exercise = speakingExercises[_currentExercise];

    final difficultyColor = exercise.difficulty == 'easy'
        ? const Color(0xFF10B981)
        : exercise.difficulty == 'medium'
            ? const Color(0xFFF59E0B)
            : const Color(0xFFEF4444);

    final difficultyLabel = exercise.difficulty == 'easy'
        ? 'سهل'
        : exercise.difficulty == 'medium'
            ? 'متوسط'
            : 'صعب';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'ممارسة التحدث 🎙️',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'انطق الجملة الفرنسية بصوت واضح',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
              ),
              const SizedBox(height: 8),
              // Progress
              Row(
                children: [
                  Text(
                    '${_currentExercise + 1}/${speakingExercises.length}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_currentExercise + 1) / speakingExercises.length,
                        minHeight: 6,
                        backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2563EB)),
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Exercise card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: isDark ? Colors.white10 : Colors.grey.shade200,
                  ),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                ),
                child: Column(
                  children: [
                    // Difficulty badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: difficultyColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            difficultyLabel,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: difficultyColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '+${exercise.points} XP',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: difficultyColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // French text
                    GestureDetector(
                      onTap: () => AudioService.speakFrench(exercise.french),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.volume_up_rounded,
                            color: const Color(0xFF2563EB),
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: Text(
                              exercise.french,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: isDark ? const Color(0xFF93C5FD) : const Color(0xFF1E3A8A),
                              ),
                              textDirection: TextDirection.ltr,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Arabic translation
                    Text(
                      exercise.arabic,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 32),

                    // Microphone button
                    GestureDetector(
                      onTap: _isListening ? null : _startListening,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isListening
                              ? const Color(0xFFEF4444)
                              : _showResult
                                  ? (_success ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                                  : const Color(0xFF2563EB),
                          boxShadow: [
                            BoxShadow(
                              color: (_isListening
                                      ? const Color(0xFFEF4444)
                                      : const Color(0xFF2563EB))
                                  .withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          _isListening
                              ? Icons.hearing_rounded
                              : _showResult
                                  ? (_success ? Icons.check_rounded : Icons.refresh_rounded)
                                  : Icons.mic_rounded,
                          color: Colors.white,
                          size: 38,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                    Text(
                      _isListening
                          ? 'جاري الاستماع...'
                          : _showResult
                              ? (_success ? 'ممتاز! أحسنت 🎉' : 'حاول مرة أخرى 💪')
                              : 'اضغط على الميكروفون وانطق',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _showResult
                            ? (_success ? const Color(0xFF10B981) : const Color(0xFFEF4444))
                            : Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms).scale(begin: const Offset(0.95, 0.95)),

              const Spacer(),

              // Next button
              if (_showResult && _currentExercise < speakingExercises.length - 1)
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _nextExercise,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'التمرين التالي ←',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                    ),
                  ),
                ).animate().fadeIn().slideY(begin: 0.2),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
