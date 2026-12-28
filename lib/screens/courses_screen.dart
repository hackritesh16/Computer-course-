import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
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

    final allEntries = <_CourseChapterEntry>[];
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
          final matches = ch.title.hi.toLowerCase().contains(q) ||
              ch.title.en.toLowerCase().contains(q) ||
              ch.summary.hi.toLowerCase().contains(q) ||
              ch.summary.en.toLowerCase().contains(q) ||
              course.name.toLowerCase().contains(q);
          if (!matches) continue;
        }
        allEntries.add(_CourseChapterEntry(course: course, chapter: ch));
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
      children: [
        Text(
          c.tr('मेरे कोर्स और सिलेबस', 'Courses & Full Syllabus'),
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          c.tr(
            '3 कोर्स • 36 अध्याय • सभी ऑफलाइन खुले हैं',
            '3 courses • 36 chapters • all unlocked offline',
          ),
          style: const TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 14),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search, color: AppColors.gold),
            hintText: c.tr(
              'अध्याय या विषय खोजें (जैसे Excel, Tally, HTML)...',
              'Search chapter or topic (Excel, Tally, HTML)...',
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _filterChip('all', c.tr('सभी', 'All')),
              _filterChip('basic', 'Basic'),
              _filterChip('dca', 'DCA'),
              _filterChip('adca', 'ADCA'),
              _filterChip(
                'bookmarks',
                '${c.tr('बुकमार्क', 'Saved')} (${c.bookmarkedChapterIds.length})',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (_selectedFilter == 'all' && _query.trim().isEmpty) ...[
          ...CourseCatalog.courses.map((course) {
            final accent = courseAccentColor(course.id);
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: goldCardDecoration(radius: 18, borderOpacity: 0.25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(course.icon, color: accent, size: 22),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          course.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CourseDetailScreen(
                              course: course,
                              controller: c,
                            ),
                          ),
                        ),
                        child: Text(
                          c.tr('खोलें →', 'Open →'),
                          style: TextStyle(color: accent, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    course.description.resolve(hindi),
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11.5,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _statPill('${course.chapters.length} ${c.tr('अध्याय', 'Ch')}', accent),
                      _statPill('${course.totalQuestions} Qs', AppColors.goldLight),
                      if (course.totalPracticals > 0)
                        _statPill('${course.totalPracticals} Practicals', AppColors.info),
                      if (course.totalProjects > 0)
                        _statPill('${course.totalProjects} Projects', AppColors.success),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
        ],
        Text(
          c.tr(
            'अध्याय सूची (${allEntries.length})',
            'Chapters (${allEntries.length})',
          ),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        if (allEntries.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: goldCardDecoration(),
            child: Column(
              children: [
                const Icon(Icons.search_off, color: AppColors.muted, size: 36),
                const SizedBox(height: 8),
                Text(
                  c.tr('कोई अध्याय नहीं मिला।', 'No matching chapters found.'),
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          )
        else
          ...allEntries.map((entry) {
            final done = c.isChapterCompleted(entry.chapter.id);
            final saved = c.isBookmarked(entry.chapter.id);
            final accent = courseAccentColor(entry.course.id);

            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: done
                      ? AppColors.success.withOpacity(.4)
                      : accent.withOpacity(.18),
                ),
              ),
              child: ListTile(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChapterDetailScreen(
                      course: entry.course,
                      chapter: entry.chapter,
                      controller: c,
                    ),
                  ),
                ),
                leading: CircleAvatar(
                  backgroundColor: done
                      ? AppColors.success.withOpacity(.18)
                      : accent.withOpacity(.14),
                  child: done
                      ? const Icon(Icons.check, color: AppColors.success, size: 18)
                      : Text(
                          '${entry.chapter.number}',
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                ),
                title: Text(
                  entry.chapter.title.resolve(hindi),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  '${entry.course.name} • ${entry.chapter.durationMinutes} min',
                  style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
                ),
                trailing: IconButton(
                  icon: Icon(
                    saved ? Icons.bookmark : Icons.bookmark_border,
                    color: saved ? AppColors.goldLight : AppColors.muted,
                    size: 20,
                  ),
                  onPressed: () => c.toggleBookmark(entry.chapter.id),
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _filterChip(String id, String label) {
    final active = _selectedFilter == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: active,
        onSelected: (_) => setState(() => _selectedFilter = id),
        selectedColor: AppColors.gold.withOpacity(.24),
        backgroundColor: AppColors.surface,
        labelStyle: TextStyle(
          color: active ? AppColors.goldLight : AppColors.muted,
          fontSize: 11.5,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
        ),
        side: BorderSide(
          color: active ? AppColors.gold : Colors.white12,
        ),
      ),
    );
  }

  Widget _statPill(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(.14),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
}

class _CourseChapterEntry {
  final Course course;
  final Chapter chapter;

  const _CourseChapterEntry({required this.course, required this.chapter});
}
