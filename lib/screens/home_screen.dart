import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import 'chapter_detail_screen.dart';
import 'course_detail_screen.dart';
import 'exam_session_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final hindi = controller.hindi;
    final teacherMode = controller.teacherMode;
    final lastChapter = controller.lastOpenedChapterId != null
        ? CourseCatalog.chapterById(controller.lastOpenedChapterId!)
        : null;
    final lastCourse =
        lastChapter != null ? CourseCatalog.byId(lastChapter.courseId) : null;
    final wrongQuestions = controller.wrongQuestions;

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 112),
      children: [
        GlassEntrance(
          delayMs: 0,
          offsetY: 8,
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.goldShimmer, AppColors.gold],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withValues(alpha: .28),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.laptop_mac_rounded,
                  color: Colors.black,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'COMPUTER COURSE',
                      style: TextStyle(
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                        color: AppColors.textPrimary,
                        fontFamilyFallback: AppText.fallback,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'LEARN • PRACTICE • GROW',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.3,
                        fontFamilyFallback: AppText.fallback,
                      ),
                    ),
                  ],
                ),
              ),
              LiquidIconButton(
                tooltip: controller.tr('भाषा बदलें', 'Switch language'),
                icon: Icons.language_rounded,
                onTap: controller.toggleLanguage,
              ),
              const SizedBox(width: 8),
              LiquidIconButton(
                tooltip: controller.tr('मोड बदलें', 'Switch role'),
                icon: teacherMode
                    ? Icons.school_rounded
                    : Icons.person_rounded,
                active: teacherMode,
                onTap: controller.toggleRole,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GlassEntrance(
          delayMs: 60,
          child: LiquidGlassCard(
            radius: AppRadii.xl,
            goldHighlight: true,
            blur: 22,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LiquidPillBadge(
                      label: teacherMode
                          ? controller.tr('टीचर मोड', 'TEACHER MODE')
                          : controller.tr('ऑफलाइन लर्निंग', 'OFFLINE LEARNING'),
                      icon: teacherMode
                          ? Icons.school_rounded
                          : Icons.offline_pin_rounded,
                      color: AppColors.goldShimmer,
                    ),
                    const Spacer(),
                    LiquidPillBadge(
                      label: controller.isSimpleStyle
                          ? controller.tr('आसान भाषा', 'Simple')
                          : controller.tr('किताबी भाषा', 'Textbook'),
                      icon: controller.isSimpleStyle
                          ? Icons.record_voice_over_rounded
                          : Icons.menu_book_rounded,
                      color: AppColors.goldLight,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  teacherMode
                      ? controller.tr('नमस्ते शिक्षक', 'Welcome, Teacher')
                      : controller.tr(
                          'नमस्ते, ${controller.studentName}',
                          'Hello, ${controller.studentName}',
                        ),
                  style: AppText.displayLarge.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 6),
                Text(
                  controller.tr(
                    'तीनों कोर्स, नोट्स, प्रैक्टिकल, प्रोजेक्ट्स और ऑफलाइन परीक्षा आपके डिवाइस पर तैयार हैं।',
                    'Basic, DCA, and ADCA lessons, labs, projects, and offline exams — ready anywhere.',
                  ),
                  style: AppText.bodyMuted.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 18),
                LiquidProgressBar(
                  value: controller.overallProgress,
                  height: 7,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      controller.tr(
                        'कुल प्रगति: ${controller.validCompletedChaptersCount}/${controller.totalChaptersCount} अध्याय',
                        'Progress: ${controller.validCompletedChaptersCount}/${controller.totalChaptersCount} chapters',
                      ),
                      style: AppText.numeric.copyWith(
                        color: AppColors.goldLight,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${(controller.overallProgress * 100).round()}%',
                      style: AppText.numeric.copyWith(
                        color: AppColors.goldShimmer,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _stat(
                      '03',
                      controller.tr('कोर्स', 'Courses'),
                      Icons.library_books_rounded,
                    ),
                    const SizedBox(width: 8),
                    _stat(
                      '${controller.allQuestions.length}',
                      controller.tr('प्रश्न', 'Questions'),
                      Icons.quiz_rounded,
                    ),
                    const SizedBox(width: 8),
                    _stat(
                      '${controller.examResults.length}',
                      controller.tr('रिजल्ट', 'Results'),
                      Icons.emoji_events_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (lastChapter != null && lastCourse != null) ...[
          const SizedBox(height: 16),
          GlassEntrance(
            delayMs: 120,
            child: LiquidGlassCard(
              radius: 20,
              blur: 16,
              borderColor: AppColors.goldLight.withValues(alpha: .32),
              padding: const EdgeInsets.all(14),
              onTap: () => Navigator.push(
                context,
                liquidRoute(
                  ChapterDetailScreen(
                    course: lastCourse,
                    chapter: lastChapter,
                    controller: controller,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.goldLight.withValues(alpha: .28),
                          AppColors.gold.withValues(alpha: .10),
                        ],
                      ),
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.goldShimmer,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller
                              .tr('जहाँ छोड़ा था वहीं से', 'CONTINUE LEARNING')
                              .toUpperCase(),
                          style: AppText.labelCaps.copyWith(fontSize: 9.5),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${lastCourse.name} • Ch ${lastChapter.number}: ${lastChapter.title.resolve(hindi)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.goldLight,
                  ),
                ],
              ),
            ),
          ),
        ],
        if (wrongQuestions.isNotEmpty) ...[
          const SizedBox(height: 12),
          GlassEntrance(
            delayMs: 140,
            child: LiquidGlassCard(
              radius: 20,
              borderColor: AppColors.danger.withValues(alpha: .36),
              padding: const EdgeInsets.all(14),
              onTap: () {
                final selected = ExamEngine.selectQuestions(
                  pool: wrongQuestions,
                  maxCount: wrongQuestions.length > 25
                      ? 25
                      : wrongQuestions.length,
                );
                Navigator.push(
                  context,
                  liquidRoute(
                    ExamSessionScreen(
                      controller: controller,
                      courseId: 'all',
                      title: controller.tr(
                        'गलत प्रश्नों का रिवीज़न',
                        'Mistake Revision Quiz',
                      ),
                      questions: selected,
                      timeLimitMinutes:
                          selected.length < 5 ? 5 : selected.length,
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: AppColors.danger.withValues(alpha: .18),
                      border: Border.all(
                        color: AppColors.danger.withValues(alpha: .40),
                      ),
                    ),
                    child: const Icon(
                      Icons.replay_rounded,
                      color: AppColors.danger,
                      size: 23,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.tr(
                            'गलत प्रश्नों को दोहराएँ',
                            'Revise Wrong Answers',
                          ),
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          controller.tr(
                            '${wrongQuestions.length} प्रश्न अभ्यास के लिए तैयार हैं',
                            '${wrongQuestions.length} questions queued for revision',
                          ),
                          style: AppText.numeric.copyWith(
                            color: AppColors.muted,
                            fontSize: 11.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.danger,
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              controller.tr('अपने कोर्स चुनें', 'Choose Your Course'),
              style: AppText.titleLarge,
            ),
            LiquidPillBadge(
              label: controller.tr('सभी खुले हैं', 'All Unlocked'),
              color: AppColors.goldLight,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...CourseCatalog.courses.map((course) => _courseCard(context, course)),
        const SizedBox(height: 12),
        Text(
          controller.tr('सीखने का तरीका', 'Learning Path'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 12),
        LiquidGlassCard(
          radius: 22,
          blur: 16,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Row(
            children: [
              _step(
                Icons.menu_book_rounded,
                controller.tr('पढ़ें', 'Learn'),
                '01',
              ),
              _step(
                Icons.build_circle_rounded,
                controller.tr('प्रैक्टिकल', 'Practice'),
                '02',
              ),
              _step(
                Icons.quiz_rounded,
                controller.tr('टेस्ट', 'Test'),
                '03',
              ),
              _step(
                Icons.emoji_events_rounded,
                controller.tr('रिजल्ट', 'Result'),
                '04',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _stat(String value, String label, IconData icon) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: .34),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: .10),
              width: 0.8,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.goldLight, size: 18),
              const SizedBox(height: 6),
              Text(
                value,
                style: AppText.numeric.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.goldShimmer,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.muted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );

  Widget _courseCard(BuildContext context, Course course) {
    final hindi = controller.hindi;
    final progress = controller.courseProgress(course);
    final completed = controller.completedCountForCourse(course);
    final accent = courseAccentColor(course.id);

    final badgeText = course.totalProjects > 0
        ? '${course.totalProjects} ${controller.tr('प्रोजेक्ट्स', 'Projects')}'
        : course.totalPracticals > 0
            ? '${course.totalPracticals} ${controller.tr('प्रैक्टिकल्स', 'Practicals')}'
            : controller.tr('नोट्स + प्रश्न', 'Notes + Q&A');

    return LiquidGlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      radius: 22,
      blur: 18,
      borderColor: accent.withValues(alpha: .28),
      padding: const EdgeInsets.all(16),
      onTap: () => Navigator.push(
        context,
        liquidRoute(
          CourseDetailScreen(course: course, controller: controller),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Hero(
                tag: 'course_icon_${course.id}',
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(17),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent.withValues(alpha: .34),
                        accent.withValues(alpha: .08),
                      ],
                    ),
                    border: Border.all(
                      color: accent.withValues(alpha: .42),
                      width: 0.9,
                    ),
                  ),
                  child: Icon(course.icon, color: accent, size: 27),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${course.code}  ${course.name}',
                      style: AppText.titleMedium.copyWith(fontSize: 15.5),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      course.subtitle.resolve(hindi),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        LiquidPillBadge(label: badgeText, color: accent),
                        LiquidPillBadge(
                          label: course.duration.resolve(hindi),
                          color: AppColors.goldLight,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    '${course.chapters.length}',
                    style: AppText.numeric.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w800,
                      fontSize: 19,
                    ),
                  ),
                  Text(
                    controller.tr('अध्याय', 'Ch'),
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: accent.withValues(alpha: .9),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: LiquidProgressBar(
                  value: progress,
                  color: accent,
                  height: 5,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '$completed/${course.chapters.length}',
                style: AppText.numeric.copyWith(
                  color: AppColors.muted,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _step(IconData icon, String label, String number) => Expanded(
        child: Column(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    AppColors.goldLight.withValues(alpha: .22),
                    AppColors.gold.withValues(alpha: .06),
                  ],
                ),
                border: Border.all(
                  color: AppColors.goldLight.withValues(alpha: .42),
                  width: 0.9,
                ),
              ),
              child: Icon(icon, color: AppColors.goldShimmer, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              number,
              style: AppText.numeric.copyWith(
                color: AppColors.muted,
                fontSize: 9.5,
              ),
            ),
          ],
        ),
      );
}
