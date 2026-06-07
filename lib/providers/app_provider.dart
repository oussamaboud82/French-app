import 'package:flutter/material.dart';
import '../models/user_progress.dart';
import '../services/progress_service.dart';

class AppProvider extends ChangeNotifier {
  UserProgress _progress = const UserProgress();
  bool _isDark = false;
  bool _isLoading = true;
  String? _newBadgeUnlocked;

  UserProgress get progress => _progress;
  bool get isDark => _isDark;
  bool get isLoading => _isLoading;
  String? get newBadgeUnlocked => _newBadgeUnlocked;
  bool get isOnboarded => _progress.name.isNotEmpty;

  Future<void> init() async {
    _isDark = await ProgressService.loadThemeMode();
    final saved = await ProgressService.loadProgress();
    if (saved != null) {
      _progress = saved;
    }
    _isLoading = false;
    notifyListeners();
  }

  void toggleTheme() {
    _isDark = !_isDark;
    ProgressService.saveThemeMode(_isDark);
    notifyListeners();
  }

  Future<void> completeOnboarding(String username) async {
    _progress = UserProgress(
      xp: 20,
      level: 1,
      streak: 1,
      completedLessons: const [],
      completedQuizzes: const [],
      badges: const [],
      name: username,
      lastLearnDate: DateTime.now().toIso8601String().split('T')[0],
    );
    await _saveAndNotify();
  }

  Future<void> completeLesson(String lessonId) async {
    if (_progress.completedLessons.contains(lessonId)) return;
    final newXp = _progress.xp + 50;
    final newLevel = (newXp / 100).floor() + 1;
    _progress = _progress.copyWith(
      xp: newXp,
      level: newLevel,
      completedLessons: [..._progress.completedLessons, lessonId],
    );
    _progress = _calculateAchievements(_progress);
    await _saveAndNotify();
  }

  Future<void> completeQuiz(String lessonId, int xpReward) async {
    final completedQuizzes = _progress.completedQuizzes.contains(lessonId)
        ? _progress.completedQuizzes
        : [..._progress.completedQuizzes, lessonId];

    final completedLessons = _progress.completedLessons.contains(lessonId)
        ? _progress.completedLessons
        : [..._progress.completedLessons, lessonId];

    final nextXp = _progress.xp + xpReward;
    final newLevel = (nextXp / 100).floor() + 1;

    final today = DateTime.now().toIso8601String().split('T')[0];
    int currentStreak = _progress.streak;
    if (_progress.lastLearnDate != today) {
      currentStreak += 1;
    }

    _progress = _progress.copyWith(
      xp: nextXp,
      level: newLevel,
      completedLessons: completedLessons,
      completedQuizzes: completedQuizzes,
      streak: currentStreak == 0 ? 1 : currentStreak,
      lastLearnDate: today,
    );
    _progress = _calculateAchievements(_progress);
    await _saveAndNotify();
  }

  Future<void> addXP(int amount) async {
    final nextXp = _progress.xp + amount;
    final newLevel = (nextXp / 100).floor() + 1;
    _progress = _progress.copyWith(xp: nextXp, level: newLevel);
    _progress = _calculateAchievements(_progress);
    await _saveAndNotify();
  }

  UserProgress _calculateAchievements(UserProgress state) {
    final badges = [...state.badges];
    String? showBadge;

    void tryUnlock(String id, String reason) {
      if (!badges.contains(id)) {
        badges.add(id);
        showBadge = reason;
      }
    }

    if (state.completedLessons.contains('lesson-1')) {
      tryUnlock('badge-l1', 'بطل الأحرف 🔤');
    }
    if (state.completedLessons.contains('lesson-2')) {
      tryUnlock('badge-l2', 'اللبق المهذب 🤝');
    }
    if (state.completedLessons.contains('lesson-3')) {
      tryUnlock('badge-l3', 'المعد الراجع 🔢');
    }
    if (state.completedLessons.contains('lesson-4')) {
      tryUnlock('badge-l4', 'مستكشف النحو ⚖️');
    }
    if (state.completedLessons.contains('lesson-5')) {
      tryUnlock('badge-l5', 'صديق العائلة 🏠');
    }
    if (state.completedLessons.contains('lesson-6')) {
      tryUnlock('badge-l6', 'لبق الحوار 💬');
    }
    if (state.xp >= 300) {
      tryUnlock('badge-xp1', 'جامع الأوسمة الصاعد 👑');
    }
    if (state.streak >= 2) {
      tryUnlock('badge-streak', 'المثابر اليومي 🔥');
    }

    if (showBadge != null) {
      _newBadgeUnlocked = showBadge;
    }

    return state.copyWith(badges: badges);
  }

  void dismissBadge() {
    _newBadgeUnlocked = null;
    notifyListeners();
  }

  Future<void> resetProgress() async {
    _progress = const UserProgress();
    await ProgressService.clearProgress();
    notifyListeners();
  }

  Future<void> _saveAndNotify() async {
    await ProgressService.saveProgress(_progress);
    notifyListeners();
  }
}
