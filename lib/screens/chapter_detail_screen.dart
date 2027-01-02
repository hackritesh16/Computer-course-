import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import '../widgets/styled_lesson_text.dart';
import 'exam_session_screen.dart';

class ChapterDetailScreen extends StatefulWidget {
  final Course course;
  final Chapter chapter;
  final AppController controller;
  final String? highlightTopicKey;

  const ChapterDetailScreen({
    super.key,
    required this.course,
    required this.chapter,
    required this.controller,
    this.highlightTopicKey,
  });

  @override
  State<ChapterDetailScreen> createState() => _ChapterDetailScreenState();
}

class _ChapterDetailScreenState extends State<ChapterDetailScreen> {
  final Map<String, int> _practiceSelected = {};
  final Map<String, bool> _blankRevealed = {};
  String _quizFilter = 'all';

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
    final hasLab = chapter.practicals.isNotEmpty ||
        chapter.projects.isNotEmpty ||
        chapter.practicalQuestions.isNotEmpty;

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
                  ? c.tr('प्रोजेक्ट/लैब', 'Projects')
                  : c.tr('प्रैक्टिकल', 'Practical'),
            ),
          Tab(text: c.tr('प्रश्न-उत्तर', 'Q&A')),
          Tab(text: c.tr('टेस्ट (${c.questionsForChapter(chapter).length})', 'Quiz (${c.questionsForChapter(chapter).length})')),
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
                    fontSize: 12,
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
                    child: RepaintBoundary(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          color: const Color(0xFF14110D).withValues(alpha: .76),
                          border: Border.all(
                            color: AppColors.goldLight.withValues(alpha: .28),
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
                                        ? AppColors.success.withValues(alpha: .20)
                                        : Colors.white.withValues(alpha: .08),
                                    border: Border.all(
                                      color: done
                                          ? AppColors.success.withValues(alpha: .6)
                                          : AppColors.goldLight.withValues(alpha: .32),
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
                                label: c.tr('चैप्टर टेस्ट', 'Chapter Test'),
                                onPressed: () {
                                  final pool = c.questionsForChapter(chapter);
                                  final selected = ExamEngine.selectQuestions(
                                    pool: pool,
                                    maxCount: pool.length > 25 ? 25 : pool.length,
                                  );
                                  Navigator.push(
                                    context,
                                    liquidRoute(
                                      ExamSessionScreen(
                                        controller: c,
                                        courseId: widget.course.id,
                                        chapterId: chapter.id,
                                        title:
                                            'Ch ${chapter.number}: ${chapter.title.resolve(hindi, style: widget.controller.learningStyle)}',
                                        questions: selected,
                                        timeLimitMinutes: 20,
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
          ),
        );
      },
    );
  }

  Widget _notesTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;
    final customNotes = c.notesForChapter(chapter.id);

    final sequenceLabels = [
      c.tr('परिचय', 'Intro'),
      c.tr('सिद्धांत', 'Concepts'),
      c.tr('विषय', 'Topics'),
      c.tr('उदाहरण', 'Examples'),
      c.tr('प्रैक्टिकल', 'Practical'),
      c.tr('सारांश', 'Summary'),
      c.tr('प्रश्न', 'Q&A'),
      c.tr('टेस्ट', 'Test'),
    ];
    final fs = c.fontScale;

    final itemBuilders = <Widget Function()>[
      () => LiquidGlassCard(
          radius: 22,
          goldHighlight: true,
          borderColor: accent.withValues(alpha: .36),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                chapter.title.resolve(hindi, style: widget.controller.learningStyle),
                style: AppText.displayMedium.copyWith(fontSize: 20.5),
              ),
              const SizedBox(height: 6),
              StyledLessonText(
                chapter.summary.resolve(hindi, style: widget.controller.learningStyle),
                style: AppText.bodyMuted.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 12.5 * fs,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SpringPressable(
                      pressedScale: 0.96,
                      onTap: () => c.setLearningStyle(LearningStyle.simple),
                      child: AnimatedContainer(
                        duration: AppMotion.fast,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: c.isSimpleStyle
                              ? const LinearGradient(colors: [AppColors.goldShimmer, AppColors.gold])
                              : null,
                          color: c.isSimpleStyle ? null : Colors.white.withValues(alpha: .06),
                          border: Border.all(
                            color: c.isSimpleStyle ? AppColors.goldShimmer : Colors.white.withValues(alpha: .14),
                          ),
                        ),
                        child: Text(
                          c.tr('आसान भाषा', 'Simple Mode'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: c.isSimpleStyle ? Colors.black : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SpringPressable(
                      pressedScale: 0.96,
                      onTap: () => c.setLearningStyle(LearningStyle.textbook),
                      child: AnimatedContainer(
                        duration: AppMotion.fast,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: !c.isSimpleStyle
                              ? const LinearGradient(colors: [AppColors.goldShimmer, AppColors.gold])
                              : null,
                          color: !c.isSimpleStyle ? null : Colors.white.withValues(alpha: .06),
                          border: Border.all(
                            color: !c.isSimpleStyle ? AppColors.goldShimmer : Colors.white.withValues(alpha: .14),
                          ),
                        ),
                        child: Text(
                          c.tr('किताबी भाषा', 'Textbook Mode'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: !c.isSimpleStyle ? Colors.black : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _fontStepButton(
                    label: 'A−',
                    onTap: () => c.setFontScale(c.fontScale - 0.1),
                    enabled: c.fontScale > AppController.minFontScale + 0.01,
                  ),
                  const SizedBox(width: 4),
                  _fontStepButton(
                    label: 'A+',
                    onTap: () => c.setFontScale(c.fontScale + 0.1),
                    enabled: c.fontScale < AppController.maxFontScale - 0.01,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 7,
                runSpacing: 6,
                children: [
                  LiquidPillBadge(
                    label: '${chapter.durationMinutes} min',
                    icon: Icons.schedule_rounded,
                    color: accent,
                  ),
                  LiquidPillBadge(
                    label: '${chapter.notes.length} ${c.tr('सबटॉपिक', 'Topics')}',
                    icon: Icons.menu_book_rounded,
                    color: AppColors.goldLight,
                  ),
                  LiquidPillBadge(
                    label: '${chapter.questions.length} Qs',
                    icon: Icons.quiz_rounded,
                    color: AppColors.info,
                  ),
                  LiquidPillBadge(
                    label: c.tr('ऑफलाइन', 'Offline'),
                    icon: Icons.offline_pin_rounded,
                    color: AppColors.success,
                  ),
                ],
              ),
            ],
          ),
        ),
      () => const SizedBox(height: 12),
      () => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: sequenceLabels.asMap().entries.map((entry) {
              return Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .06),
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(
                        color: accent.withValues(alpha: .28),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      '${entry.key + 1}. ${entry.value}',
                      style: TextStyle(
                        color: accent,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (entry.key < sequenceLabels.length - 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Icon(
                        Icons.chevron_right_rounded,
                        size: 14,
                        color: AppColors.muted.withValues(alpha: .6),
                      ),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      () => const SizedBox(height: 14),
      if (chapter.introduction != null)
        () => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: LiquidGlassCard(
            radius: 20,
            borderColor: accent.withValues(alpha: .30),
            padding: const EdgeInsets.all(17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_stories_rounded, color: accent, size: 19),
                    const SizedBox(width: 8),
                    Text(
                      c.tr('अध्याय परिचय', 'Chapter Introduction'),
                      style: AppText.titleMedium.copyWith(color: accent),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                StyledLessonText(
                  chapter.introduction!.resolve(hindi, style: widget.controller.learningStyle),
                  style: AppText.body.copyWith(
                    height: 1.62,
                    fontSize: 13.5 * fs,
                  ),
                ),
              ],
            ),
          ),
        ),
      () => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          c.tr(
            'विस्तृत विषय (${chapter.notes.length})',
            'Detailed Topics (${chapter.notes.length})',
          ),
          style: AppText.titleLarge,
        ),
      ),
      ...chapter.notes.asMap().entries.map((entry) => () {
          final idx = entry.key;
          final note = entry.value;
          final topicKey = note.id ?? '${chapter.id}_t${idx + 1}';
          final topicSaved = c.isTopicBookmarked(topicKey);
          final highlighted = widget.highlightTopicKey == topicKey;

          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 13),
            radius: 20,
            blur: 14,
            goldHighlight: highlighted,
            borderColor: highlighted
                ? AppColors.goldShimmer.withValues(alpha: .72)
                : topicSaved
                    ? AppColors.goldShimmer.withValues(alpha: .42)
                    : Colors.white.withValues(alpha: .13),
            borderWidth: highlighted ? 1.5 : 0.9,
            padding: const EdgeInsets.all(17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: .18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${chapter.number}.${idx + 1}',
                        style: AppText.numeric.copyWith(
                          color: accent,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StyledLessonText(
                            note.heading.resolve(hindi, style: widget.controller.learningStyle),
                            style: AppText.titleMedium.copyWith(
                              color: AppColors.textPrimary,
                              fontSize: 15 * fs,
                            ),
                          ),
                          if (note.tag != null) ...[
                            const SizedBox(height: 4),
                            LiquidPillBadge(
                              label: note.tag!.resolve(hindi, style: widget.controller.learningStyle),
                              color: accent,
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      constraints: const BoxConstraints(
                        minWidth: 38,
                        minHeight: 38,
                      ),
                      padding: EdgeInsets.zero,
                      tooltip: c.tr('टॉपिक बुकमार्क करें', 'Bookmark topic'),
                      icon: Icon(
                        topicSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: topicSaved
                            ? AppColors.goldShimmer
                            : AppColors.muted,
                        size: 20,
                      ),
                      onPressed: () => c.toggleTopicBookmark(topicKey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                StyledLessonText(
                  note.content.resolve(hindi, style: widget.controller.learningStyle),
                  style: AppText.body.copyWith(
                    height: 1.62,
                    fontSize: 13.5 * fs,
                  ),
                ),
                if (note.codeSnippet != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .70),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.goldLight.withValues(alpha: .24),
                      ),
                    ),
                    child: SelectableText(
                      note.codeSnippet!,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.8 * fs,
                        color: AppColors.goldShimmer,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
                if (note.steps.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    c.tr('चरण-दर-चरण प्रक्रिया:', 'Step-by-Step:'),
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ...note.steps.asMap().entries.map(
                        (se) => Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${se.key + 1}.  ',
                                style: AppText.numeric.copyWith(
                                  color: accent,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12.5 * fs,
                                ),
                              ),
                              Expanded(
                                child: StyledLessonText(
                                  se.value.resolve(hindi, style: widget.controller.learningStyle),
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 12.8 * fs,
                                    height: 1.48,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                ],
                if (note.keyPoints.isNotEmpty) ...[
                  const SizedBox(height: 11),
                  ...note.keyPoints.map(
                    (kp) => Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.arrow_right_rounded,
                            size: 18,
                            color: accent,
                          ),
                          Expanded(
                            child: StyledLessonText(
                              kp.resolve(hindi, style: widget.controller.learningStyle),
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12.6 * fs,
                                height: 1.48,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (note.example != null) ...[
                  const SizedBox(height: 11),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: .10),
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: AppColors.info.withValues(alpha: .28),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.tr('व्यावहारिक उदाहरण', 'Real-World Example'),
                          style: const TextStyle(
                            color: AppColors.info,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        StyledLessonText(
                          note.example!.resolve(hindi, style: widget.controller.learningStyle),
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.4 * fs,
                            height: 1.48,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (note.advantages.isNotEmpty ||
                    note.disadvantages.isNotEmpty) ...[
                  const SizedBox(height: 11),
                  if (note.advantages.isNotEmpty)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: .10),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.success.withValues(alpha: .26),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.tr('लाभ (Advantages)', 'Advantages'),
                            style: const TextStyle(
                              color: AppColors.success,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ...note.advantages.map(
                            (a) => Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: StyledLessonText(
                                '• ${a.resolve(hindi, style: widget.controller.learningStyle)}',
                                style: TextStyle(
                                  fontSize: 12.2 * fs,
                                  height: 1.42,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (note.disadvantages.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: AppColors.danger.withValues(alpha: .10),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.danger.withValues(alpha: .26),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.tr('हानियाँ / सीमाएँ (Limitations)', 'Limitations'),
                            style: const TextStyle(
                              color: AppColors.danger,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ...note.disadvantages.map(
                            (d) => Padding(
                              padding: const EdgeInsets.only(bottom: 3),
                              child: StyledLessonText(
                                '• ${d.resolve(hindi, style: widget.controller.learningStyle)}',
                                style: TextStyle(
                                  fontSize: 12.2 * fs,
                                  height: 1.42,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                if (note.table != null) ...[
                  const SizedBox(height: 12),
                  _buildTableCard(note.table!, hindi, accent),
                ],
                if (note.diagram != null) ...[
                  const SizedBox(height: 12),
                  _buildDiagramCard(note.diagram!, hindi, accent),
                ],
              ],
            ),
          );
        }),

      if (chapter.comparisonTables.isNotEmpty) ...[
        () => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 10),
          child: Text(
            c.tr('तुलनात्मक तालिकाएँ', 'Comparison Tables'),
            style: AppText.titleLarge,
          ),
        ),
        ...chapter.comparisonTables.map(
          (t) => () => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildTableCard(t, hindi, accent),
          ),
        ),
      ],

      if (chapter.diagrams.isNotEmpty) ...[
        () => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 10),
          child: Text(
            c.tr('दृश्य आरेख (Diagrams)', 'Visual Diagrams'),
            style: AppText.titleLarge,
          ),
        ),
        ...chapter.diagrams.map(
          (d) => () => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildDiagramCard(d, hindi, accent),
          ),
        ),
      ],

      if (chapter.terminology.isNotEmpty) ...[
        () => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 10),
          child: Text(
            c.tr('मुख्य परिभाषाएँ व शब्दावली', 'Key Definitions & Glossary'),
            style: AppText.titleLarge,
          ),
        ),
        () => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: LiquidGlassCard(
            radius: 20,
            borderColor: accent.withValues(alpha: .24),
            padding: const EdgeInsets.all(15),
            child: Column(
              children: chapter.terminology.asMap().entries.map((entry) {
                final item = entry.value;
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: entry.key < chapter.terminology.length - 1 ? 10 : 0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StyledLessonText(
                        item.term.resolve(hindi, style: widget.controller.learningStyle),
                        style: TextStyle(
                          color: accent,
                          fontSize: 13 * fs,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      StyledLessonText(
                        item.definition.resolve(hindi, style: widget.controller.learningStyle),
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5 * fs,
                          height: 1.45,
                        ),
                      ),
                      if (entry.key < chapter.terminology.length - 1) ...[
                        const SizedBox(height: 9),
                        Divider(height: 1, color: Colors.white.withValues(alpha: .08)),
                      ],
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],

      if (chapter.shortcuts.isNotEmpty)
        () => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: LiquidGlassCard(
            radius: 18,
            borderColor: AppColors.goldLight.withValues(alpha: .28),
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.tr('महत्वपूर्ण शॉर्टकट्स / त्वरित तथ्य', 'Key Shortcuts & Quick Facts'),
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
                            color: AppColors.gold.withValues(alpha: .14),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(
                              color: AppColors.goldLight.withValues(alpha: .30),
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
        ),

      if (chapter.summaryPoints.isNotEmpty)
        () => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: LiquidGlassCard(
            radius: 20,
            goldHighlight: true,
            borderColor: AppColors.goldShimmer.withValues(alpha: .36),
            padding: const EdgeInsets.all(17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.stars_rounded,
                      color: AppColors.goldShimmer,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      c.tr('अध्याय सारांश व मुख्य बिंदु', 'Chapter Summary & Key Takeaways'),
                      style: AppText.titleMedium.copyWith(
                        color: AppColors.goldShimmer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...chapter.summaryPoints.asMap().entries.map(
                      (se) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${se.key + 1}.  ',
                              style: AppText.numeric.copyWith(
                                color: AppColors.goldLight,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Expanded(
                              child: StyledLessonText(
                                se.value.resolve(hindi, style: widget.controller.learningStyle),
                                style: TextStyle(
                                  fontSize: 12.8 * fs,
                                  height: 1.48,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),

      if (customNotes.isNotEmpty || c.teacherMode) ...[
        () => Row(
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
          (n) => () => LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 10),
            radius: 16,
            borderColor: AppColors.goldLight.withValues(alpha: .3),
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
                Text(n.body, style: AppText.body.copyWith(fontSize: 13.5 * fs)),
              ],
            ),
          ),
        ),
      ],
    ];

    return ListView.builder(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
      itemCount: itemBuilders.length,
      itemBuilder: (_, index) => itemBuilders[index](),
    );
  }

  Widget _fontStepButton({
    required String label,
    required VoidCallback onTap,
    required bool enabled,
  }) {
    return SpringPressable(
      pressedScale: 0.92,
      onTap: enabled ? onTap : () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white.withValues(alpha: enabled ? .08 : .03),
          border: Border.all(
            color: Colors.white.withValues(alpha: enabled ? .20 : .08),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            color: enabled ? AppColors.goldLight : AppColors.muted,
          ),
        ),
      ),
    );
  }

  Widget _buildTableCard(NoteTable table, bool hindi, Color accent) {
    return LiquidGlassCard(
      radius: 16,
      blur: 10,
      borderColor: accent.withValues(alpha: .28),
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.table_chart_rounded, color: accent, size: 16),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  table.title.resolve(hindi, style: widget.controller.learningStyle),
                  style: TextStyle(
                    color: accent,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: DataTable(
              headingRowHeight: 38,
              dataRowMinHeight: 36,
              dataRowMaxHeight: 72,
              horizontalMargin: 10,
              columnSpacing: 16,
              headingRowColor: WidgetStateProperty.all(
                accent.withValues(alpha: .14),
              ),
              border: TableBorder.all(
                color: Colors.white.withValues(alpha: .10),
                borderRadius: BorderRadius.circular(10),
              ),
              columns: table.headers
                  .map(
                    (h) => DataColumn(
                      label: Text(
                        h.resolve(hindi, style: widget.controller.learningStyle),
                        style: const TextStyle(
                          color: AppColors.goldShimmer,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              rows: table.rows
                  .map(
                    (row) => DataRow(
                      cells: row
                          .map(
                            (cell) => DataCell(
                              ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 180),
                                child: StyledLessonText(
                                  cell.resolve(hindi, style: widget.controller.learningStyle),
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 11.5,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiagramCard(NoteDiagram diagram, bool hindi, Color accent) {
    return LiquidGlassCard(
      radius: 16,
      blur: 10,
      borderColor: AppColors.goldLight.withValues(alpha: .28),
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_tree_rounded, color: accent, size: 16),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  diagram.title.resolve(hindi, style: widget.controller.learningStyle),
                  style: TextStyle(
                    color: accent,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: .72),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: .12)),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(
                diagram.ascii,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11.2,
                  color: AppColors.goldShimmer,
                  height: 1.35,
                ),
              ),
            ),
          ),
          const SizedBox(height: 7),
          StyledLessonText(
            diagram.caption.resolve(hindi, style: widget.controller.learningStyle),
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11.2,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _labTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
      children: [
        ...chapter.practicals.map((p) {
          final done = c.isPracticalCompleted(p.id);
          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 14),
            radius: 22,
            borderColor: accent.withValues(alpha: .32),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.build_circle_rounded, color: accent, size: 22),
                    const SizedBox(width: 9),
                    Expanded(
                      child: StyledLessonText(
                        p.title.resolve(hindi, style: widget.controller.learningStyle),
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
                    LiquidPillBadge(label: p.toolName, color: accent),
                    LiquidPillBadge(
                      label: p.duration,
                      color: AppColors.goldLight,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                StyledLessonText(
                  p.objective.resolve(hindi, style: widget.controller.learningStyle),
                  style: AppText.bodyMuted.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 12.5 * c.fontScale,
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
                              child: StyledLessonText(
                                e.value.resolve(hindi, style: widget.controller.learningStyle),
                                style: TextStyle(
                                  fontSize: 13 * c.fontScale,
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
                    color: AppColors.success.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: AppColors.success.withValues(alpha: .3),
                    ),
                  ),
                  child: StyledLessonText(
                    '${c.tr('अपेक्षित परिणाम', 'Expected Output')}: ${p.expectedOutput.resolve(hindi, style: widget.controller.learningStyle)}',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 12 * c.fontScale,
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
            borderColor: accent.withValues(alpha: .32),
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
                        pr.title.resolve(hindi, style: widget.controller.learningStyle),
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
                StyledLessonText(
                  pr.summary.resolve(hindi, style: widget.controller.learningStyle),
                  style: AppText.bodyMuted.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 12.5 * c.fontScale,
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
                    child: StyledLessonText(
                      '• ${d.resolve(hindi, style: widget.controller.learningStyle)}',
                      style: TextStyle(fontSize: 12.5 * c.fontScale, height: 1.4),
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
                        child: StyledLessonText(
                          '${e.key + 1}. ${e.value.resolve(hindi, style: widget.controller.learningStyle)}',
                          style: TextStyle(
                            fontSize: 12.5 * c.fontScale,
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
        if (chapter.practicalQuestions.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            c.tr(
              'प्रैक्टिकल आधारित प्रश्न (${chapter.practicalQuestions.length})',
              'Practical-Based Questions (${chapter.practicalQuestions.length})',
            ),
            style: AppText.titleMedium,
          ),
          const SizedBox(height: 10),
          ...chapter.practicalQuestions.asMap().entries.map(
                (entry) => LiquidGlassCard(
                  margin: const EdgeInsets.only(bottom: 10),
                  radius: 17,
                  blur: 12,
                  borderColor: AppColors.info.withValues(alpha: .28),
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 15),
                      childrenPadding: const EdgeInsets.fromLTRB(15, 0, 15, 14),
                      title: Text(
                        'P${entry.key + 1}. ${entry.value.question.resolve(hindi, style: widget.controller.learningStyle)}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(
                        '${entry.value.marks} ${c.tr('अंक', 'Marks')}',
                        style: const TextStyle(
                          color: AppColors.info,
                          fontSize: 11,
                        ),
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: StyledLessonText(
                            entry.value.answer.resolve(hindi, style: widget.controller.learningStyle),
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.8 * c.fontScale,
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
      ],
    );
  }

  Widget _qaTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
      children: [
        Text(
          c.tr(
            'लघु उत्तरीय प्रश्न (${chapter.shortQuestions.length})',
            'Short Answer Questions (${chapter.shortQuestions.length})',
          ),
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
                      'Q${entry.key + 1}. ${entry.value.question.resolve(hindi, style: widget.controller.learningStyle)}',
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
                        child: StyledLessonText(
                          entry.value.answer.resolve(hindi, style: widget.controller.learningStyle),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13 * c.fontScale,
                            height: 1.52,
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
          c.tr(
            'दीर्घ उत्तरीय प्रश्न (${chapter.longQuestions.length})',
            'Long Answer Questions (${chapter.longQuestions.length})',
          ),
          style: AppText.titleMedium,
        ),
        const SizedBox(height: 10),
        ...chapter.longQuestions.asMap().entries.map(
              (entry) => LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 10),
                radius: 17,
                blur: 12,
                borderColor: AppColors.goldLight.withValues(alpha: .28),
                child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 15),
                    childrenPadding: const EdgeInsets.fromLTRB(15, 0, 15, 14),
                    title: Text(
                      'L${entry.key + 1}. ${entry.value.question.resolve(hindi, style: widget.controller.learningStyle)}',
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
                        child: StyledLessonText(
                          entry.value.outlineAnswer.resolve(hindi, style: widget.controller.learningStyle),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13 * c.fontScale,
                            height: 1.55,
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
    final allQuestions = c.questionsForChapter(widget.chapter);
    final mcqCount =
        allQuestions.where((q) => q.type == QuestionType.mcq).length;
    final blankCount =
        allQuestions.where((q) => q.type == QuestionType.fillBlank).length;
    final tfCount =
        allQuestions.where((q) => q.type == QuestionType.trueFalse).length;
    final wrongCount =
        allQuestions.where((q) => c.isWrongQuestion(q.id)).length;

    final filtered = allQuestions.where((q) {
      if (_quizFilter == 'mcq') return q.type == QuestionType.mcq;
      if (_quizFilter == 'blank') return q.type == QuestionType.fillBlank;
      if (_quizFilter == 'tf') return q.type == QuestionType.trueFalse;
      if (_quizFilter == 'wrong') return c.isWrongQuestion(q.id);
      return true;
    }).toList();

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 114),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _quizFilterPill('all', '${c.tr('सभी', 'All')} (${allQuestions.length})'),
              _quizFilterPill('mcq', 'MCQ ($mcqCount)'),
              _quizFilterPill('blank', '${c.tr('रिक्त स्थान', 'Blanks')} ($blankCount)'),
              _quizFilterPill('tf', '${c.tr('सही/गलत', 'T/F')} ($tfCount)'),
              if (wrongCount > 0)
                _quizFilterPill('wrong', '${c.tr('दोहराएँ', 'Revise')} ($wrongCount)'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          LiquidGlassCard(
            radius: 18,
            padding: const EdgeInsets.all(24),
            child: Text(
              c.tr('इस श्रेणी में अभी कोई प्रश्न नहीं है।', 'No questions in this filter yet.'),
              textAlign: TextAlign.center,
              style: AppText.bodyMuted,
            ),
          )
        else
          ...filtered.asMap().entries.map((entry) {
            final q = entry.value;
            final picked = _practiceSelected[q.id];
            final blankShown = _blankRevealed[q.id] ?? false;
            final typeLabel = q.type == QuestionType.mcq
                ? 'MCQ'
                : q.type == QuestionType.trueFalse
                    ? c.tr('सही / गलत', 'True / False')
                    : c.tr('रिक्त स्थान', 'Fill Blank');

            return LiquidGlassCard(
              margin: const EdgeInsets.only(bottom: 12),
              radius: 19,
              blur: 14,
              borderColor: c.isWrongQuestion(q.id)
                  ? AppColors.danger.withValues(alpha: .36)
                  : Colors.white.withValues(alpha: .14),
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      LiquidPillBadge(label: typeLabel, color: accent),
                      if (c.isWrongQuestion(q.id))
                        LiquidPillBadge(
                          label: c.tr('रिवीज़न', 'Review'),
                          color: AppColors.danger,
                        ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  StyledLessonText(
                    'Q${entry.key + 1}. ${q.prompt.resolve(hindi, style: widget.controller.learningStyle)}',
                    style: TextStyle(
                      fontSize: 13.8 * c.fontScale,
                      fontWeight: FontWeight.w700,
                      height: 1.42,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (q.isChoiceQuestion)
                    ...q.options.asMap().entries.map((opt) {
                      final isSelected = picked == opt.key;
                      final isAnswer = opt.key == q.correctOptionIndex;
                      Color borderColor = Colors.white.withValues(alpha: .12);
                      Color bg = Colors.white.withValues(alpha: .04);
                      if (picked != null) {
                        if (isAnswer) {
                          borderColor = AppColors.success;
                          bg = AppColors.success.withValues(alpha: .16);
                        } else if (isSelected) {
                          borderColor = AppColors.danger;
                          bg = AppColors.danger.withValues(alpha: .16);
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
                            child: StyledLessonText(
                              opt.value.resolve(hindi, style: widget.controller.learningStyle),
                              style: TextStyle(
                                fontSize: 13 * c.fontScale,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    })
                  else ...[
                    OutlinedButton.icon(
                      onPressed: () => setState(
                        () => _blankRevealed[q.id] = !blankShown,
                      ),
                      icon: Icon(
                        blankShown
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        size: 17,
                      ),
                      label: Text(
                        blankShown
                            ? c.tr('उत्तर छिपाएँ', 'Hide Answer')
                            : c.tr('सही उत्तर देखें', 'Show Answer'),
                      ),
                    ),
                    if (blankShown) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: .12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${c.tr('उत्तर', 'Answer')}: ${q.formattedCorrectAnswer(hindi, style: widget.controller.learningStyle)}',
                          style: const TextStyle(
                            color: AppColors.goldShimmer,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                  if (picked != null || blankShown) ...[
                    const SizedBox(height: 6),
                    StyledLessonText(
                      q.explanation.resolve(hindi, style: widget.controller.learningStyle),
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12 * c.fontScale,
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

  Widget _quizFilterPill(String id, String label) {
    final active = _quizFilter == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SpringPressable(
        pressedScale: 0.94,
        onTap: () => setState(() => _quizFilter = id),
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.iosCurve,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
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
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (_) => _AddNoteDialog(
        controller: c,
        onSave: (title, body) => c.addCustomNote(
          courseId: widget.course.id,
          chapterId: widget.chapter.id,
          title: title,
          body: body,
        ),
      ),
    );
  }
}

class _AddNoteDialog extends StatefulWidget {
  final AppController controller;
  final void Function(String title, String body) onSave;

  const _AddNoteDialog({required this.controller, required this.onSave});

  @override
  State<_AddNoteDialog> createState() => _AddNoteDialogState();
}

class _AddNoteDialogState extends State<_AddNoteDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _bodyCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController();
    _bodyCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bodyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AlertDialog(
      backgroundColor: const Color(0xF0151310),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
      ),
      title: Text(c.tr('नया नोट जोड़ें', 'Add Teacher Note')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleCtrl,
            decoration: InputDecoration(labelText: c.tr('शीर्षक', 'Title')),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _bodyCtrl,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: c.tr('विवरण', 'Note content'),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(c.tr('रद्द करें', 'Cancel')),
        ),
        FilledButton(
          onPressed: () {
            if (_titleCtrl.text.trim().isNotEmpty &&
                _bodyCtrl.text.trim().isNotEmpty) {
              widget.onSave(_titleCtrl.text, _bodyCtrl.text);
            }
            Navigator.pop(context);
          },
          child: Text(c.tr('सेव करें', 'Save')),
        ),
      ],
    );
  }
}
