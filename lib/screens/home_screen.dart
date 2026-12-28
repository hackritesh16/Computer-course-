import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import 'chapter_detail_screen.dart';
import 'course_detail_screen.dart';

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
    final lastCourse = lastChapter != null
        ? CourseCatalog.byId(lastChapter.courseId)
        : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  colors: [AppColors.goldLight, AppColors.gold],
                ),
              ),
              child: const Icon(Icons.computer, color: Colors.black, size: 25),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'COMPUTER COURSE',
                    style: TextStyle(
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    'LEARN • PRACTICE • GROW',
                    style: TextStyle(
                      color: AppColors.muted,
                      fontSize: 9,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: controller.tr('भाषा बदलें', 'Switch language'),
              onPressed: controller.toggleLanguage,
              icon: const Icon(Icons.language, color: AppColors.gold),
            ),
            IconButton(
              tooltip: controller.tr('मोड बदलें', 'Switch role'),
              onPressed: controller.toggleRole,
              icon: Icon(
                teacherMode ? Icons.school : Icons.person,
                color: AppColors.gold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: goldCardDecoration(
            radius: 24,
            borderOpacity: 0.45,
            gradient: true,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(.14),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      teacherMode ? 'TEACHER MODE' : 'OFFLINE LEARNING HUB',
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    hindi ? 'हिंदी' : 'EN',
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                teacherMode
                    ? controller.tr('नमस्ते शिक्षक!', 'Welcome, Teacher!')
                    : controller.tr(
                        'नमस्ते ${controller.studentName}!',
                        'Welcome, ${controller.studentName}!',
                      ),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                controller.tr(
                  'सभी 3 कोर्स, नोट्स, प्रैक्टिकल, प्रोजेक्ट्स और ऑफलाइन परीक्षा तैयार हैं।',
                  'All 3 courses, notes, practicals, projects, and offline exams are ready.',
                ),
                style: const TextStyle(color: AppColors.muted, fontSize: 12.5),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: controller.overallProgress,
                  minHeight: 7,
                  backgroundColor: Colors.white10,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.gold),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.tr(
                      'कुल प्रगति: ${controller.completedChapterIds.length}/${controller.totalChaptersCount} अध्याय',
                      'Overall Progress: ${controller.completedChapterIds.length}/${controller.totalChaptersCount} Chapters',
                    ),
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '${(controller.overallProgress * 100).round()}%',
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 11,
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
                    Icons.library_books,
                  ),
                  const SizedBox(width: 8),
                  _stat(
                    '${controller.allQuestions.length}',
                    controller.tr('प्रश्न', 'Questions'),
                    Icons.quiz,
                  ),
                  const SizedBox(width: 8),
                  _stat(
                    '${controller.examResults.length}',
                    controller.tr('रिजल्ट', 'Results'),
                    Icons.emoji_events,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (lastChapter != null && lastCourse != null) ...[
          const SizedBox(height: 18),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChapterDetailScreen(
                    course: lastCourse,
                    chapter: lastChapter,
                    controller: controller,
                  ),
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: goldCardDecoration(radius: 16, borderOpacity: 0.30),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.gold.withOpacity(.14),
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.goldLight,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            controller.tr('जहाँ छोड़ा था वहाँ से पढ़ें', 'Continue Learning'),
                            style: const TextStyle(
                              color: AppColors.goldLight,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${lastCourse.name} • Ch ${lastChapter.number}: ${lastChapter.title.resolve(hindi)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: AppColors.gold,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              controller.tr('अपने कोर्स चुनें', 'Choose Your Course'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            Text(
              controller.tr('सभी खुले हैं', 'All chapters open'),
              style: const TextStyle(color: AppColors.gold, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...CourseCatalog.courses.map(
          (course) => _courseCard(context, course),
        ),
        const SizedBox(height: 14),
        Text(
          controller.tr('सीखने का तरीका', 'How Learning Works'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 13),
        Row(
          children: [
            _step(Icons.menu_book, controller.tr('पढ़ें', 'Learn'), '01'),
            _step(Icons.build_circle_outlined, controller.tr('प्रैक्टिकल', 'Practice'), '02'),
            _step(Icons.quiz, controller.tr('टेस्ट', 'Test'), '03'),
            _step(Icons.emoji_events, controller.tr('रिजल्ट', 'Result'), '04'),
          ],
        ),
      ],
    );
  }

  Widget _stat(String value, String label, IconData icon) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(.28),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.gold, size: 17),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.goldLight,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(fontSize: 9, color: AppColors.muted),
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

    final badgeText = course.id == 'basic'
        ? controller.tr('Notes + Q&A', 'Notes + Q&A')
        : course.id == 'dca'
            ? controller.tr('${course.totalPracticals} Practicals', '${course.totalPracticals} Practicals')
            : controller.tr('${course.totalProjects} Projects', '${course.totalProjects} Projects');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(19),
        child: InkWell(
          borderRadius: BorderRadius.circular(19),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CourseDetailScreen(
                course: course,
                controller: controller,
              ),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: goldCardDecoration(radius: 19, borderOpacity: 0.22),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          colors: [
                            accent.withOpacity(.28),
                            accent.withOpacity(.06),
                          ],
                        ),
                      ),
                      child: Icon(course.icon, color: accent, size: 27),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${course.code}  ${course.name}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            course.subtitle.resolve(hindi),
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              _miniChip(badgeText, accent),
                              _miniChip(
                                course.duration.resolve(hindi),
                                AppColors.goldLight,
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
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w900,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          controller.tr('अध्याय', 'Chapters'),
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 9,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 12,
                          color: AppColors.gold,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 5,
                          backgroundColor: Colors.white10,
                          valueColor: AlwaysStoppedAnimation<Color>(accent),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '$completed/${course.chapters.length}',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniChip(String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: color.withOpacity(.13),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
      );

  Widget _step(IconData icon, String label, String number) => Expanded(
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withOpacity(.10),
                border: Border.all(color: AppColors.gold.withOpacity(.4)),
              ),
              child: Icon(icon, color: AppColors.gold, size: 21),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
            ),
            Text(
              number,
              style: const TextStyle(color: AppColors.muted, fontSize: 9),
            ),
          ],
        ),
      );
}
