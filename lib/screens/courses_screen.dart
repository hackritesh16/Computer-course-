import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import '../widgets/styled_lesson_text.dart';
import 'chapter_detail_screen.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatefulWidget {
  final AppController controller;

  const CoursesScreen({super.key, required this.controller});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String _query = '';
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final hindi = c.hindi;

    final savedTopics = _selectedFilter == 'topics'
        ? c.bookmarkedTopics.where((entry) {
            if (_query.trim().isEmpty) return true;
            final q = _query.trim().toLowerCase();
            return entry.section.heading.hi.toLowerCase().contains(q) ||
                entry.section.heading.en.toLowerCase().contains(q) ||
                entry.chapter.title.hi.toLowerCase().contains(q) ||
                entry.chapter.title.en.toLowerCase().contains(q);
          }).toList()
        : const <SavedTopicEntry>[];

    final allEntries = <_CourseChapterEntry>[];
    if (_selectedFilter != 'topics') {
      for (final course in CourseCatalog.courses) {
        if (_selectedFilter != 'all' &&
            _selectedFilter != 'bookmarks' &&
            course.id != _selectedFilter) {
          continue;
        }
        for (final ch in course.chapters) {
          if (_selectedFilter == 'bookmarks' && !c.isBookmarked(ch.id)) {
            continue;
          }
          if (_query.trim().isNotEmpty) {
            final q = _query.trim().toLowerCase();
            final matchesBasic = ch.title.hi.toLowerCase().contains(q) ||
                ch.title.en.toLowerCase().contains(q) ||
                ch.summary.hi.toLowerCase().contains(q) ||
                ch.summary.en.toLowerCase().contains(q) ||
                course.name.toLowerCase().contains(q);
            final matchesDeep = matchesBasic ||
                ch.notes.any(
                  (n) =>
                      n.heading.hi.toLowerCase().contains(q) ||
                      n.heading.en.toLowerCase().contains(q),
                ) ||
                ch.terminology.any(
                  (t) =>
                      t.term.hi.toLowerCase().contains(q) ||
                      t.term.en.toLowerCase().contains(q),
                );
            if (!matchesDeep) continue;
          }
          allEntries.add(_CourseChapterEntry(course: course, chapter: ch));
        }
      }
    }

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 112),
      children: [
        Text(
          c.tr('मेरे कोर्स और सिलेबस', 'Courses & Syllabus'),
          style: AppText.displayMedium,
        ),
        const SizedBox(height: 4),
        Text(
          c.tr(
            '3 कोर्स • 36 अध्याय • सभी ऑफलाइन खुले हैं',
            '3 courses • 36 chapters • all unlocked offline',
          ),
          style: AppText.bodyMuted,
        ),
        const SizedBox(height: 16),
        LiquidGlassCard(
          radius: 18,
          blur: 18,
          padding: EdgeInsets.zero,
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 13.5),
            decoration: InputDecoration(
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.goldLight,
              ),
              hintText: c.tr(
                'अध्याय या विषय खोजें (Excel, Tally, HTML)...',
                'Search chapter or topic (Excel, Tally, HTML)...',
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _filterPill('all', c.tr('सभी', 'All')),
              _filterPill('basic', 'Basic'),
              _filterPill('dca', 'DCA'),
              _filterPill('adca', 'ADCA'),
              _filterPill(
                'bookmarks',
                '${c.tr('सेव्ड', 'Saved')} (${c.bookmarkedChapterIds.length})',
              ),
              _filterPill(
                'topics',
                '${c.tr('टॉपिक', 'Topics')} (${c.bookmarkedTopicIds.length})',
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (_selectedFilter == 'all' && _query.trim().isEmpty) ...[
          ...CourseCatalog.courses.map((course) {
            final accent = courseAccentColor(course.id);
            return LiquidGlassCard(
              margin: const EdgeInsets.only(bottom: 12),
              radius: 22,
              blur: 18,
              borderColor: accent.withValues(alpha: .28),
              padding: const EdgeInsets.all(16),
              onTap: () => Navigator.push(
                context,
                liquidRoute(
                  CourseDetailScreen(course: course, controller: c),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          color: accent.withValues(alpha: .18),
                        ),
                        child: Icon(course.icon, color: accent, size: 21),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          course.name,
                          style: AppText.titleMedium.copyWith(fontSize: 15.5),
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: accent),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    course.description.resolve(hindi),
                    style: AppText.bodyMuted.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 7,
                    runSpacing: 6,
                    children: [
                      LiquidPillBadge(
                        label: '${course.chapters.length} ${c.tr('अध्याय', 'Ch')}',
                        color: accent,
                      ),
                      LiquidPillBadge(
                        label: '${course.totalNoteSections} ${c.tr('टॉपिक', 'Topics')}',
                        color: AppColors.goldLight,
                      ),
                      LiquidPillBadge(
                        label: '${course.totalQuestions} Qs',
                        color: accent,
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
                ],
              ),
            );
          }),
          const SizedBox(height: 10),
        ],
        if (_selectedFilter == 'topics') ...[
          Text(
            c.tr(
              'बुकमार्क किए गए टॉपिक (${savedTopics.length})',
              'Bookmarked Topics (${savedTopics.length})',
            ),
            style: AppText.titleLarge,
          ),
          const SizedBox(height: 10),
          if (savedTopics.isEmpty)
            LiquidGlassCard(
              radius: 20,
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  const Icon(
                    Icons.bookmark_border_rounded,
                    color: AppColors.muted,
                    size: 38,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    c.tr(
                      'अभी कोई टॉपिक बुकमार्क नहीं है। अध्याय के अंदर बुकमार्क आइकन टैप करें।',
                      'No bookmarked topics yet. Tap the bookmark icon on any subtopic inside a chapter.',
                    ),
                    textAlign: TextAlign.center,
                    style: AppText.bodyMuted,
                  ),
                ],
              ),
            )
          else
            ...savedTopics.map((entry) {
              final accent = courseAccentColor(entry.course.id);
              return LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 9),
                radius: 17,
                borderColor: AppColors.goldLight.withValues(alpha: .32),
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 10,
                ),
                onTap: () => Navigator.push(
                  context,
                  liquidRoute(
                    ChapterDetailScreen(
                      course: entry.course,
                      chapter: entry.chapter,
                      controller: c,
                      highlightTopicKey: entry.topicKey,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: .18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${entry.chapter.number}.${entry.index + 1}',
                        style: AppText.numeric.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StyledLessonText(
                            entry.section.heading.resolve(
                              hindi,
                              style: c.learningStyle,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13.2,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${entry.course.name} • Ch ${entry.chapter.number}: ${entry.chapter.title.resolve(hindi)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: c.tr('हटाएँ', 'Remove bookmark'),
                      icon: const Icon(
                        Icons.bookmark_rounded,
                        color: AppColors.goldShimmer,
                        size: 20,
                      ),
                      onPressed: () => c.toggleTopicBookmark(entry.topicKey),
                    ),
                  ],
                ),
              );
            }),
        ] else ...[
          Text(
            c.tr(
              'अध्याय सूची (${allEntries.length})',
              'Chapters (${allEntries.length})',
            ),
            style: AppText.titleLarge,
          ),
          const SizedBox(height: 10),
          if (allEntries.isEmpty)
            LiquidGlassCard(
              radius: 20,
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  const Icon(
                    Icons.search_off_rounded,
                    color: AppColors.muted,
                    size: 38,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    c.tr('कोई अध्याय नहीं मिला।', 'No matching chapters found.'),
                    style: AppText.bodyMuted,
                  ),
                ],
              ),
            )
          else
            ...allEntries.map((entry) {
              final done = c.isChapterCompleted(entry.chapter.id);
              final saved = c.isBookmarked(entry.chapter.id);
              final accent = courseAccentColor(entry.course.id);

              return LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 9),
                radius: 17,
                blur: 12,
                borderColor: done
                    ? AppColors.success.withValues(alpha: .42)
                    : accent.withValues(alpha: .18),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                onTap: () => Navigator.push(
                  context,
                  liquidRoute(
                    ChapterDetailScreen(
                      course: entry.course,
                      chapter: entry.chapter,
                      controller: c,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 19,
                      backgroundColor: done
                          ? AppColors.success.withValues(alpha: .18)
                          : accent.withValues(alpha: .16),
                      child: done
                          ? const Icon(
                              Icons.check_rounded,
                              color: AppColors.success,
                              size: 18,
                            )
                          : Text(
                              '${entry.chapter.number}',
                              style: AppText.numeric.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.chapter.title.resolve(hindi),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${entry.course.name} • ${entry.chapter.durationMinutes} min',
                            style: AppText.numeric.copyWith(
                              color: AppColors.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: c.tr('बुकमार्क', 'Bookmark'),
                      constraints: const BoxConstraints(
                        minWidth: 44,
                        minHeight: 44,
                      ),
                      icon: Icon(
                        saved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: saved ? AppColors.goldShimmer : AppColors.muted,
                        size: 21,
                      ),
                      onPressed: () => c.toggleBookmark(entry.chapter.id),
                    ),
                  ],
                ),
              );
            }),
        ],
      ],
    );
  }

  Widget _filterPill(String id, String label) {
    final active = _selectedFilter == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SpringPressable(
        pressedScale: 0.94,
        onTap: () => setState(() => _selectedFilter = id),
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.iosCurve,
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            gradient: active
                ? const LinearGradient(
                    colors: [AppColors.goldShimmer, AppColors.gold],
                  )
                : null,
            color: active ? null : Colors.white.withValues(alpha: .06),
            border: Border.all(
              color: active
                  ? AppColors.goldShimmer
                  : Colors.white.withValues(alpha: .14),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.black : AppColors.textSecondary,
              fontSize: 12,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _CourseChapterEntry {
  final Course course;
  final Chapter chapter;

  const _CourseChapterEntry({required this.course, required this.chapter});
}
