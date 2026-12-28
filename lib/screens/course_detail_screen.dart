import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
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

        return Scaffold(
          appBar: AppBar(
            title: Text(
              course.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.language, color: AppColors.gold),
                onPressed: controller.toggleLanguage,
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF302719), Color(0xFF17130D)],
                  ),
                  border: Border.all(color: accent.withOpacity(.45)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.levelLabel.resolve(hindi),
                      style: TextStyle(
                        color: accent,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      course.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      course.description.resolve(hindi),
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _pill('${course.chapters.length} ${controller.tr('अध्याय', 'Chapters')}', accent),
                        _pill('${controller.questionsForCourse(course).length} MCQs/Blanks', AppColors.goldLight),
                        if (course.totalPracticals > 0)
                          _pill('${course.totalPracticals} Practicals', AppColors.info),
                        if (course.totalProjects > 0)
                          _pill('${course.totalProjects} Projects', AppColors.success),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation<Color>(accent),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      controller.tr(
                        'पूर्ण: $completed / ${course.chapters.length} अध्याय (${(progress * 100).round()}%) • सभी अध्याय खुले हैं',
                        'Completed: $completed / ${course.chapters.length} chapters (${(progress * 100).round()}%) • All unlocked',
                      ),
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 10.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          final selected = ExamEngine.selectQuestions(
                            pool: controller.questionsForCourse(course),
                            maxCount: 20,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExamSessionScreen(
                                controller: controller,
                                courseId: course.id,
                                title: '${course.name} Mock Test',
                                questions: selected,
                                timeLimitMinutes: 20,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.fact_check, size: 18),
                        label: Text(
                          controller.tr(
                            'कोर्स मॉक टेस्ट शुरू करें (20 प्रश्न)',
                            'Start Course Mock Test (20 Qs)',
                          ),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                controller.tr('सभी अध्याय', 'All Chapters'),
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              ...course.chapters.map((chapter) {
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

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: done
                          ? AppColors.success.withOpacity(.42)
                          : accent.withOpacity(.18),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: done
                          ? AppColors.success.withOpacity(.18)
                          : accent.withOpacity(.14),
                      child: done
                          ? const Icon(
                              Icons.check,
                              color: AppColors.success,
                              size: 19,
                            )
                          : Text(
                              '${chapter.number}',
                              style: TextStyle(
                                color: accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    title: Text(
                      chapter.title.resolve(hindi),
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(
                          chapter.summary.resolve(hindi),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 10.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${extraParts.join(' • ')} • ${chapter.durationMinutes} min',
                          style: TextStyle(color: accent, fontSize: 9.5),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            saved ? Icons.bookmark : Icons.bookmark_border,
                            color:
                                saved ? AppColors.goldLight : AppColors.muted,
                            size: 19,
                          ),
                          onPressed: () =>
                              controller.toggleBookmark(chapter.id),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 13,
                          color: AppColors.gold,
                        ),
                      ],
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChapterDetailScreen(
                          course: course,
                          chapter: chapter,
                          controller: controller,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _pill(String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(.14),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}
