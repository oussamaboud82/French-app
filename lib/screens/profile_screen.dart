import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/app_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final progress = provider.progress;
    final isDark = provider.isDark;

    final allBadges = [
      {'id': 'badge-l1', 'title': 'بطل الأحرف', 'icon': '🔤', 'desc': 'أتممت درس الحروف الهجائية'},
      {'id': 'badge-l2', 'title': 'اللبق المهذب', 'icon': '🤝', 'desc': 'أتممت درس التحيات'},
      {'id': 'badge-l3', 'title': 'المعد الراجع', 'icon': '🔢', 'desc': 'أتممت درس الأرقام'},
      {'id': 'badge-l4', 'title': 'مستكشف النحو', 'icon': '⚖️', 'desc': 'أتممت درس القواعد'},
      {'id': 'badge-l5', 'title': 'صديق العائلة', 'icon': '🏠', 'desc': 'أتممت درس العائلة'},
      {'id': 'badge-l6', 'title': 'لبق الحوار', 'icon': '💬', 'desc': 'أتممت درس التعارف'},
      {'id': 'badge-xp1', 'title': 'جامع الأوسمة', 'icon': '👑', 'desc': 'حصلت على 300 نقطة XP'},
      {'id': 'badge-streak', 'title': 'المثابر اليومي', 'icon': '🔥', 'desc': 'تعلمت يومين متتاليين'},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'ملفي الشخصي',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                    ),
              ),

              const SizedBox(height: 20),

              // User card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Avatar
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white30, width: 3),
                      ),
                      child: Center(
                        child: Text(
                          progress.name.isNotEmpty ? progress.name[0] : '?',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      progress.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'المستوى ${progress.level} · ${progress.xp} XP',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Stats row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _statWidget('🔥', '${progress.streak}', 'سلسلة'),
                        _statWidget('📚', '${progress.completedLessons.length}', 'دروس'),
                        _statWidget('🏆', '${progress.badges.length}', 'أوسمة'),
                        _statWidget('📝', '${progress.completedQuizzes.length}', 'اختبارات'),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),

              const SizedBox(height: 28),

              // XP Progress bar
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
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
                        Text(
                          'تقدم المستوى',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                          ),
                        ),
                        Text(
                          '${progress.xp % 100}/100 XP',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (progress.xp % 100) / 100,
                        minHeight: 10,
                        backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2563EB)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'المستوى ${progress.level} → المستوى ${progress.level + 1}',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              // Badges section
              Text(
                'الإنجازات والأوسمة',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                ),
              ),
              const SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.3,
                ),
                itemCount: allBadges.length,
                itemBuilder: (context, index) {
                  final badge = allBadges[index];
                  final unlocked = progress.badges.contains(badge['id']);

                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: unlocked
                          ? (isDark ? const Color(0xFFF59E0B).withOpacity(0.1) : const Color(0xFFFFFBEB))
                          : (isDark ? Colors.white.withOpacity(0.04) : Colors.grey.shade50),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: unlocked
                            ? const Color(0xFFF59E0B).withOpacity(0.4)
                            : (isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          unlocked ? badge['icon']! : '🔒',
                          style: TextStyle(
                            fontSize: 28,
                            color: unlocked ? null : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          badge['title']!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: unlocked
                                ? (isDark ? const Color(0xFFFBBF24) : const Color(0xFFD97706))
                                : Colors.grey.shade400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          badge['desc']!,
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey.shade500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (80 * index).ms).scale(begin: const Offset(0.9, 0.9));
                },
              ),

              const SizedBox(height: 28),

              // Settings section
              Text(
                'الإعدادات',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                ),
              ),
              const SizedBox(height: 12),

              // Dark mode toggle
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? Colors.white10 : Colors.grey.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                      color: const Color(0xFFF59E0B),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'الوضع الليلي',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : const Color(0xFF1E3A8A),
                        ),
                      ),
                    ),
                    Switch(
                      value: isDark,
                      onChanged: (_) => provider.toggleTheme(),
                      activeColor: const Color(0xFF2563EB),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Reset button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: const Text(
                          'إعادة التعيين',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                        content: const Text(
                          'هل أنت متأكد من محو جميع بياناتك والبدء من الصفر؟ لا يمكن التراجع عن هذا الإجراء.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('إلغاء'),
                          ),
                          TextButton(
                            onPressed: () {
                              provider.resetProgress();
                              Navigator.pop(ctx);
                            },
                            child: const Text(
                              'نعم، امسح كل شيء',
                              style: TextStyle(color: Color(0xFFEF4444)),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: const Text(
                    'إعادة تعيين التقدم',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFEF4444),
                    side: const BorderSide(color: Color(0xFFEF4444)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // App info
              Center(
                child: Column(
                  children: [
                    Text(
                      'فرنسي مع هيثم 🇫🇷',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'الإصدار 1.0.0',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statWidget(String emoji, String value, String label) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
