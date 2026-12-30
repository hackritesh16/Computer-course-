import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import 'chapter_detail_screen.dart';
import 'exam_session_screen.dart';

class CourseDetailScreen extends StatelessWidget {
  final Course course;
  final AppController controller;

  const CourseDetailScreen({
    super.key,
    required this.course,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final hindi = controller.hindi;
        final accent = courseAccentColor(course.id);
        final progress = controller.courseProgress(course);
        final completed = controller.completedCountForCourse(course);

        return LiquidAmbientBackground(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            extendBodyBehindAppBar: true,
            appBar: liquidAppBar(
              title: course.name,
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: LiquidIconButton(
                    tooltip: controller.tr('भाषा बदलें', 'Switch language'),
                    icon: Icons.language_rounded,
                    onTap: controller.toggleLanguage,
                  ),
                ),
              ],
            ),
            body: ListView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(
                18,
                MediaQuery.paddingOf(context).top + kToolbarHeight + 14,
                18,
                34,
              ),
              children: [
                GlassEntrance(
                  child: LiquidGlassCard(
                    radius: AppRadii.xl,
                    goldHighlight: true,
                    borderColor: accent.withOpacity(.42),
                    blur: 22,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Hero(
                              tag: 'course_icon_${course.id}',
                              child: Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: LinearGradient(
                                    colors: [
                                      accent.withOpacity(.34),
                                      accent.withOpacity(.08),
                                    ],
                                  ),
                                  border: Border.all(
                                    color: accent.withOpacity(.45),
                                  ),
                                ),
                                child: Icon(
                                  course.icon,
                                  color: accent,
                                  size: 26,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    course.levelLabel.resolve(hindi),
                                    style: TextStyle(
                                      color: accent,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    course.name,
                                    style: AppText.displayMedium,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          course.description.resolve(hindi),
                          style: AppText.bodyMuted.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 7,
                          runSpacing: 6,
                          children: [
                            LiquidPillBadge(
                              label:
                                  '${course.chapters.length} ${controller.tr('अध्याय', 'Chapters')}',
                              color: accent,
                            ),
                            LiquidPillBadge(
                              label:
                                  '${course.totalNoteSections} ${controller.tr('टॉपिक', 'Topics')}',
                              color: AppColors.goldShimmer,
                            ),
                            LiquidPillBadge(
                              label:
                                  '${controller.questionsForCourse(course).length} Qs',
                              color: AppColors.goldLight,
                            ),
                            if (course.totalPracticals > 0)
                              LiquidPillBadge(
                                label: '${course.totalPracticals} Practicals',
                                color: AppColors.info,
                              ),
                            if (course.totalProjects > 0)
                              LiquidPillBadge(
                                label: '${course.totalProjects} Projects',
                                color: AppColors.success,
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LiquidProgressBar(
                          value: progress,
                          color: accent,
                          height: 7,
                        ),
                        const SizedBox(height: 7),
                        Text(
                          controller.tr(
                            'पूर्ण: $completed / ${course.chapters.length} (${(progress * 100).round()}%) • सभी अध्याय खुले हैं',
                            'Completed: $completed / ${course.chapters.length} (${(progress * 100).round()}%) • All unlocked',
                          ),
                          style: AppText.numeric.copyWith(
                            color: AppColors.goldLight,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 16),
                        LiquidGoldButton(
                          accentColor: accent,
                          icon: Icons.fact_check_rounded,
                          label: controller.tr(
                            'कोर्स मॉक टेस्ट शुरू करें (20 प्रश्न)',
                            'Start Course Mock Test (20 Qs)',
                          ),
                          onPressed: () {
                            final selected = ExamEngine.selectQuestions(
                              pool: controller.questionsForCourse(course),
                              maxCount: 20,
                            );
                            Navigator.push(
                              context,
                              liquidRoute(
                                ExamSessionScreen(
                                  controller: controller,
                                  courseId: course.id,
                                  title: '${course.name} Mock Test',
                                  questions: selected,
                                  timeLimitMinutes: 20,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  controller.tr('सभी अध्याय', 'All Chapters'),
                  style: AppText.titleLarge,
                ),
                const SizedBox(height: 12),
                ...course.chapters.asMap().entries.map((entry) {
                  final chapter = entry.value;
                  final done = controller.isChapterCompleted(chapter.id);
                  final saved = controller.isBookmarked(chapter.id);
                  final extraParts = <String>[
                    controller.tr('नोट्स', 'Notes'),
                    if (chapter.practicals.isNotEmpty)
                      controller.tr('प्रैक्टिकल', 'Practical'),
                    if (chapter.projects.isNotEmpty)
                      controller.tr('प्रोजेक्ट', 'Project'),
                    'Q&A',
                    controller.tr('क्विज़', 'Quiz'),
                  ];

                  return GlassEntrance(
                    delayMs: (entry.key * 28).clamp(0, 260),
                    offsetY: 10,
                    child: LiquidGlassCard(
                      margin: const EdgeInsets.only(bottom: 10),
                      radius: 19,
                      blur: 14,
                      borderColor: done
                          ? AppColors.success.withOpacity(.44)
                          : accent.withOpacity(.20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      onTap: () => Navigator.push(
                        context,
                        liquidRoute(
                          ChapterDetailScreen(
                            course: course,
                            chapter: chapter,
                            controller: controller,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: done
                                ? AppColors.success.withOpacity(.18)
                                : accent.withOpacity(.16),
                            child: done
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: AppColors.success,
                                    size: 19,
                                  )
                                : Text(
                                    '${chapter.number}',
                                    style: AppText.numeric.copyWith(
                                      color: accent,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chapter.title.resolve(hindi),
                                  style: const TextStyle(
                                    fontSize: 13.8,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  chapter.summary.resolve(hindi),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.muted,
                                    fontSize: 11.2,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  '${extraParts.join(' • ')} • ${chapter.durationMinutes} min',
                                  style: TextStyle(
                                    color: accent,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            constraints: const BoxConstraints(
                              minWidth: 44,
                              minHeight: 44,
                            ),
                            tooltip: controller.tr('बुकमार्क', 'Bookmark'),
                            icon: Icon(
                              saved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              color: saved
                                  ? AppColors.goldShimmer
                                  : AppColors.muted,
                              size: 20,
                            ),
                            onPressed: () =>
                                controller.toggleBookmark(chapter.id),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}
