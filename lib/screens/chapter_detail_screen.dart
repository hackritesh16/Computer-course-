import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import 'exam_session_screen.dart';

class ChapterDetailScreen extends StatefulWidget {
  final Course course;
  final Chapter chapter;
  final AppController controller;

  const ChapterDetailScreen({
    super.key,
    required this.course,
    required this.chapter,
    required this.controller,
  });

  @override
  State<ChapterDetailScreen> createState() => _ChapterDetailScreenState();
}

class _ChapterDetailScreenState extends State<ChapterDetailScreen> {
  final Map<String, int> _practiceSelected = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller
          .markChapterOpened(widget.course.id, widget.chapter.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final chapter = widget.chapter;
    final hasLab = chapter.practicals.isNotEmpty || chapter.projects.isNotEmpty;

    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final hindi = c.hindi;
        final done = c.isChapterCompleted(chapter.id);
        final saved = c.isBookmarked(chapter.id);
        final accent = courseAccentColor(widget.course.id);

        final tabs = <Tab>[
          Tab(text: c.tr('नोट्स', 'Notes')),
          if (hasLab)
            Tab(
              text: chapter.projects.isNotEmpty
                  ? c.tr('प्रोजेक्ट', 'Projects')
                  : c.tr('प्रैक्टिकल', 'Practical'),
            ),
          Tab(text: c.tr('प्रश्न-उत्तर', 'Q&A')),
          Tab(text: c.tr('टेस्ट', 'Quiz')),
        ];

        final views = <Widget>[
          _notesTab(hindi, accent),
          if (hasLab) _labTab(hindi, accent),
          _qaTab(hindi, accent),
          _quizTab(hindi, accent),
        ];

        return DefaultTabController(
          length: tabs.length,
          child: LiquidAmbientBackground(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              extendBody: true,
              appBar: liquidAppBar(
                title: '${widget.course.name} • Ch ${chapter.number}',
                actions: [
                  LiquidIconButton(
                    tooltip: c.tr('बुकमार्क', 'Bookmark'),
                    icon: saved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    active: saved,
                    onTap: () => c.toggleBookmark(chapter.id),
                  ),
                  const SizedBox(width: 6),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: LiquidIconButton(
                      tooltip: c.tr('भाषा बदलें', 'Switch language'),
                      icon: Icons.language_rounded,
                      onTap: c.toggleLanguage,
                    ),
                  ),
                ],
                bottom: TabBar(
                  indicatorColor: accent,
                  indicatorWeight: 2.6,
                  labelColor: accent,
                  unselectedLabelColor: AppColors.muted,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    fontFamilyFallback: AppText.fallback,
                  ),
                  tabs: tabs,
                ),
              ),
              body: TabBarView(children: views),
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          color: const Color(0xFF14110D).withOpacity(.76),
                          border: Border.all(
                            color: AppColors.goldLight.withOpacity(.28),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: SpringPressable(
                                onTap: () =>
                                    c.toggleChapterCompleted(chapter.id),
                                child: Container(
                                  height: 48,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    color: done
                                        ? AppColors.success.withOpacity(.20)
                                        : Colors.white.withOpacity(.08),
                                    border: Border.all(
                                      color: done
                                          ? AppColors.success.withOpacity(.6)
                                          : AppColors.goldLight.withOpacity(.32),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        done
                                            ? Icons.check_circle_rounded
                                            : Icons.check_circle_outline_rounded,
                                        size: 18,
                                        color: done
                                            ? AppColors.success
                                            : AppColors.goldLight,
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          done
                                              ? c.tr('पूर्ण', 'Done')
                                              : c.tr('पूर्ण करें', 'Complete'),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: done
                                                ? AppColors.success
                                                : AppColors.goldLight,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: LiquidGoldButton(
                                height: 48,
                                accentColor: accent,
                                icon: Icons.quiz_rounded,
                                label: c.tr('चैप्टर टेस्ट', 'Chapter Quiz'),
                                onPressed: () {
                                  final pool = c.questionsForChapter(chapter);
                                  final selected = ExamEngine.selectQuestions(
                                    pool: pool,
                                    maxCount: pool.length,
                                  );
                                  Navigator.push(
                                    context,
                                    liquidRoute(
                                      ExamSessionScreen(
                                        controller: c,
                                        courseId: widget.course.id,
                                        chapterId: chapter.id,
                                        title:
                                            'Ch ${chapter.number}: ${chapter.title.resolve(hindi)}',
                                        questions: selected,
                                        timeLimitMinutes: 8,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _notesTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;
    final customNotes = c.notesForChapter(chapter.id);

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
        LiquidGlassCard(
          radius: 22,
          goldHighlight: true,
          borderColor: accent.withOpacity(.36),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                chapter.title.resolve(hindi),
                style: AppText.displayMedium.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 6),
              Text(
                chapter.summary.resolve(hindi),
                style: AppText.bodyMuted.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  LiquidPillBadge(
                    label: '${chapter.durationMinutes} min',
                    icon: Icons.schedule_rounded,
                    color: accent,
                  ),
                  LiquidPillBadge(
                    label: c.tr('ऑफलाइन', 'Offline'),
                    icon: Icons.offline_pin_rounded,
                    color: AppColors.goldLight,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...chapter.notes.map(
          (note) => LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 12),
            radius: 20,
            blur: 14,
            padding: const EdgeInsets.all(17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.heading.resolve(hindi),
                  style: AppText.titleMedium.copyWith(color: accent),
                ),
                const SizedBox(height: 8),
                Text(
                  note.content.resolve(hindi),
                  style: AppText.body.copyWith(height: 1.58),
                ),
                if (note.codeSnippet != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.68),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.goldLight.withOpacity(.22),
                      ),
                    ),
                    child: SelectableText(
                      note.codeSnippet!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        color: AppColors.goldShimmer,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
                if (note.keyPoints.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ...note.keyPoints.map(
                    (kp) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.arrow_right_rounded,
                            size: 18,
                            color: accent,
                          ),
                          Expanded(
                            child: Text(
                              kp.resolve(hindi),
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12.5,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (chapter.shortcuts.isNotEmpty) ...[
          LiquidGlassCard(
            radius: 18,
            borderColor: AppColors.goldLight.withOpacity(.28),
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.tr('महत्वपूर्ण शॉर्टकट्स / तथ्य', 'Key Shortcuts & Facts'),
                  style: AppText.titleMedium.copyWith(
                    color: AppColors.goldLight,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: chapter.shortcuts
                      .map(
                        (s) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.gold.withOpacity(.14),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: AppColors.goldLight.withOpacity(.30),
                            ),
                          ),
                          child: Text(
                            s,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        if (customNotes.isNotEmpty || c.teacherMode) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                c.tr('शिक्षक / व्यक्तिगत नोट्स', 'Teacher & Custom Notes'),
                style: AppText.titleMedium,
              ),
              if (c.teacherMode)
                TextButton.icon(
                  onPressed: () => _showAddNoteDialog(context),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(c.tr('जोड़ें', 'Add')),
                ),
            ],
          ),
          ...customNotes.map(
            (n) => LiquidGlassCard(
              margin: const EdgeInsets.only(bottom: 10),
              radius: 16,
              borderColor: AppColors.goldLight.withOpacity(.3),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ),
                      if (c.teacherMode)
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: AppColors.danger,
                          ),
                          onPressed: () => c.deleteCustomNote(n.id),
                        ),
                    ],
                  ),
                  Text(n.body, style: AppText.body),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _labTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
        ...chapter.practicals.map((p) {
          final done = c.isPracticalCompleted(p.id);
          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 14),
            radius: 22,
            borderColor: accent.withOpacity(.32),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.build_circle_rounded, color: accent, size: 22),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        p.title.resolve(hindi),
                        style: AppText.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 7,
                  children: [
                    LiquidPillBadge(label: p.toolName, color: accent),
                    LiquidPillBadge(
                      label: p.duration,
                      color: AppColors.goldLight,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  p.objective.resolve(hindi),
                  style: AppText.bodyMuted.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  c.tr('चरण-दर-चरण विधि:', 'Step-by-Step Procedure:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 8),
                ...p.steps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${e.key + 1}.  ',
                              style: AppText.numeric.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                e.value.resolve(hindi),
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(.12),
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: AppColors.success.withOpacity(.3),
                    ),
                  ),
                  child: Text(
                    '${c.tr('अपेक्षित परिणाम', 'Expected Output')}: ${p.expectedOutput.resolve(hindi)}',
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: done ? AppColors.success : accent,
                      side: BorderSide(color: done ? AppColors.success : accent),
                    ),
                    onPressed: () => c.togglePracticalCompleted(p.id),
                    icon: Icon(
                      done
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      size: 18,
                    ),
                    label: Text(
                      done
                          ? c.tr('प्रैक्टिकल पूर्ण', 'Practical Completed')
                          : c.tr(
                              'प्रैक्टिकल पूर्ण चिह्नित करें',
                              'Mark Practical Done',
                            ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        ...chapter.projects.map((pr) {
          final done = c.isProjectCompleted(pr.id);
          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 14),
            radius: 22,
            borderColor: accent.withOpacity(.32),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.rocket_launch_rounded, color: accent, size: 22),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        pr.title.resolve(hindi),
                        style: AppText.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 7,
                  runSpacing: 6,
                  children: [
                    LiquidPillBadge(label: pr.difficulty, color: accent),
                    LiquidPillBadge(
                      label: pr.estimatedHours,
                      color: AppColors.goldLight,
                    ),
                    ...pr.technologies.map(
                      (t) => LiquidPillBadge(label: t, color: AppColors.info),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  pr.summary.resolve(hindi),
                  style: AppText.bodyMuted.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  c.tr('डिलीवरेबल्स:', 'Deliverables:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 5),
                ...pr.deliverables.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '• ${d.resolve(hindi)}',
                      style: const TextStyle(fontSize: 12.5, height: 1.4),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  c.tr('निर्माण चरण:', 'Implementation Steps:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 5),
                ...pr.steps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          '${e.key + 1}. ${e.value.resolve(hindi)}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: done ? AppColors.success : accent,
                      side: BorderSide(color: done ? AppColors.success : accent),
                    ),
                    onPressed: () => c.toggleProjectCompleted(pr.id),
                    icon: Icon(
                      done
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      size: 18,
                    ),
                    label: Text(
                      done
                          ? c.tr('प्रोजेक्ट पूर्ण', 'Project Completed')
                          : c.tr(
                              'प्रोजेक्ट पूर्ण चिह्नित करें',
                              'Mark Project Done',
                            ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _qaTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
        Text(
          c.tr('लघु उत्तरीय प्रश्न (Short Q&A)', 'Short Questions'),
          style: AppText.titleMedium,
        ),
        const SizedBox(height: 10),
        ...chapter.shortQuestions.asMap().entries.map(
              (entry) => LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 10),
                radius: 17,
                blur: 12,
                child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 15),
                    childrenPadding: const EdgeInsets.fromLTRB(15, 0, 15, 14),
                    title: Text(
                      'Q${entry.key + 1}. ${entry.value.question.resolve(hindi)}',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${entry.value.marks} ${c.tr('अंक', 'Marks')}',
                      style: TextStyle(color: accent, fontSize: 11),
                    ),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          entry.value.answer.resolve(hindi),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        const SizedBox(height: 14),
        Text(
          c.tr('दीर्घ उत्तरीय प्रश्न (Long Q&A)', 'Long Questions'),
          style: AppText.titleMedium,
        ),
        const SizedBox(height: 10),
        ...chapter.longQuestions.asMap().entries.map(
              (entry) => LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 10),
                radius: 17,
                blur: 12,
                borderColor: AppColors.goldLight.withOpacity(.28),
                child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 15),
                    childrenPadding: const EdgeInsets.fromLTRB(15, 0, 15, 14),
                    title: Text(
                      'L${entry.key + 1}. ${entry.value.question.resolve(hindi)}',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      '${entry.value.marks} ${c.tr('अंक', 'Marks')}',
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 11,
                      ),
                    ),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          entry.value.outlineAnswer.resolve(hindi),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }

  Widget _quizTab(bool hindi, Color accent) {
    final c = widget.controller;
    final questions = c.questionsForChapter(widget.chapter);

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
        LiquidGlassCard(
          radius: 16,
          goldHighlight: true,
          padding: const EdgeInsets.all(14),
          child: Text(
            c.tr(
              'त्वरित अभ्यास: उत्तर पर टैप करके तुरंत व्याख्या देखें। टाइमर व ग्रेड वाले टेस्ट के लिए नीचे "चैप्टर टेस्ट" दबाएँ।',
              'Instant Practice: tap an option to check immediately with explanation. Tap "Chapter Quiz" below for a timed graded exam.',
            ),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...questions.asMap().entries.map((entry) {
          final q = entry.value;
          final picked = _practiceSelected[q.id];
          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 12),
            radius: 19,
            blur: 14,
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Q${entry.key + 1}. ${q.prompt.resolve(hindi)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                if (q.type == QuestionType.mcq)
                  ...q.options.asMap().entries.map((opt) {
                    final isSelected = picked == opt.key;
                    final isAnswer = opt.key == q.correctOptionIndex;
                    Color borderColor = Colors.white.withOpacity(.12);
                    Color bg = Colors.white.withOpacity(.04);
                    if (picked != null) {
                      if (isAnswer) {
                        borderColor = AppColors.success;
                        bg = AppColors.success.withOpacity(.16);
                      } else if (isSelected) {
                        borderColor = AppColors.danger;
                        bg = AppColors.danger.withOpacity(.16);
                      }
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: SpringPressable(
                        pressedScale: 0.985,
                        onTap: () =>
                            setState(() => _practiceSelected[q.id] = opt.key),
                        child: AnimatedContainer(
                          duration: AppMotion.fast,
                          width: double.infinity,
                          constraints: const BoxConstraints(minHeight: 46),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: borderColor),
                          ),
                          child: Text(
                            opt.value.resolve(hindi),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  })
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${c.tr('उत्तर', 'Answer')}: ${q.formattedCorrectAnswer(hindi)}',
                      style: const TextStyle(
                        color: AppColors.goldShimmer,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                if (picked != null || q.type == QuestionType.fillBlank) ...[
                  const SizedBox(height: 6),
                  Text(
                    q.explanation.resolve(hindi),
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    final c = widget.controller;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
        ),
        title: Text(c.tr('नया नोट जोड़ें', 'Add Teacher Note')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: c.tr('शीर्षक', 'Title')),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: bodyCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: c.tr('विवरण', 'Note content'),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('रद्द करें', 'Cancel')),
          ),
          FilledButton(
            onPressed: () {
              if (titleCtrl.text.trim().isNotEmpty &&
                  bodyCtrl.text.trim().isNotEmpty) {
                c.addCustomNote(
                  courseId: widget.course.id,
                  chapterId: widget.chapter.id,
                  title: titleCtrl.text,
                  body: bodyCtrl.text,
                );
              }
              Navigator.pop(ctx);
            },
            child: Text(c.tr('सेव करें', 'Save')),
          ),
        ],
      ),
    );
  }
}
